package base.api.feature.personalization;

import base.api.feature.auth.repository.IUserRepository;
import base.api.feature.operations.repository.MaintenanceGroupRepository;
import base.api.feature.personalization.dto.response.FavoriteToggleResponseDto;
import base.api.feature.personalization.dto.response.FavoriteWorkspaceDto;
import base.api.feature.personalization.repository.IFavoriteWorkspaceRepository;
import base.api.feature.personalization.service.impl.FavoriteWorkspaceServiceImpl;
import base.api.shared.dto.PageRequestDTO;
import base.api.shared.entity.RoleModel;
import base.api.shared.entity.UserModel;
import base.api.shared.entity.personalization.FavoriteWorkspaceModel;
import base.api.shared.entity.workspace.MaintenanceGroupModel;
import base.api.shared.entity.workspace.WorkspaceModel;
import base.api.shared.enums.BookingConfirmationMode;
import base.api.shared.enums.UserStatus;
import base.api.shared.enums.WorkspaceCategory;
import base.api.shared.enums.WorkspaceStatus;
import base.api.shared.exception.NotFoundException;
import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import org.hibernate.SessionFactory;
import org.hibernate.stat.Statistics;
import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.jdbc.AutoConfigureTestDatabase;
import org.springframework.boot.test.autoconfigure.orm.jpa.DataJpaTest;
import org.springframework.context.annotation.Import;
import org.springframework.data.domain.Page;
import org.springframework.test.context.ActiveProfiles;
import org.springframework.transaction.PlatformTransactionManager;
import org.springframework.transaction.annotation.Propagation;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.transaction.support.TransactionTemplate;

import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.Callable;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;
import java.util.concurrent.TimeUnit;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;

@DataJpaTest(
        properties = {
                "spring.datasource.url=jdbc:h2:mem:favorites_db_test;MODE=MySQL;DB_CLOSE_DELAY=-1;LOCK_TIMEOUT=5000",
                "spring.datasource.driver-class-name=org.h2.Driver",
                "spring.datasource.username=sa",
                "spring.datasource.password=",
                "spring.jpa.hibernate.ddl-auto=create-drop",
                "spring.jpa.database-platform=org.hibernate.dialect.H2Dialect",
                "spring.jpa.properties.hibernate.generate_statistics=true",
                "spring.jpa.show-sql=false",
                "spring.sql.init.mode=never",
                "spring.flyway.enabled=false"
        },
        showSql = false)
@ActiveProfiles("test")
@AutoConfigureTestDatabase(replace = AutoConfigureTestDatabase.Replace.NONE)
@Import(FavoriteWorkspaceServiceImpl.class)
@Transactional(propagation = Propagation.NOT_SUPPORTED)
class FavoriteWorkspaceDatabaseIntegrationTest {

    @Autowired private EntityManager em;
    @Autowired private EntityManagerFactory emf;
    @Autowired private PlatformTransactionManager txManager;
    @Autowired private FavoriteWorkspaceServiceImpl service;
    @Autowired private IFavoriteWorkspaceRepository favoriteRepository;
    @Autowired private IUserRepository userRepository;
    @Autowired private MaintenanceGroupRepository maintenanceRepository;

    private TransactionTemplate tx;
    private Long customerId;
    private Long organizerId;
    private Long activeWsId;
    private Long inactiveWsId;
    private Long maintenanceWsId;

    @BeforeEach
    void setUp() {
        tx = new TransactionTemplate(txManager);
        tx.executeWithoutResult(status -> {
            favoriteRepository.deleteAllInBatch();
            maintenanceRepository.deleteAllInBatch();
            em.createQuery("DELETE FROM WorkspaceModel").executeUpdate();
            em.createQuery("DELETE FROM UserModel").executeUpdate();
            em.createQuery("DELETE FROM RoleModel").executeUpdate();

            RoleModel userRole = new RoleModel("USER", "Customer");
            RoleModel orgRole = new RoleModel("ORGANIZER", "Organizer");
            em.persist(userRole);
            em.persist(orgRole);

            UserModel customer = new UserModel();
            customer.setUserName("fav_customer");
            customer.setEmail("fav_customer@test.local");
            customer.setPassword("hashed");
            customer.setStatus(UserStatus.ACTIVE);
            customer.setRoleEntity(userRole);
            em.persist(customer);

            UserModel organizer = new UserModel();
            organizer.setUserName("fav_organizer");
            organizer.setEmail("fav_organizer@test.local");
            organizer.setPassword("hashed");
            organizer.setStatus(UserStatus.ACTIVE);
            organizer.setRoleEntity(orgRole);
            em.persist(organizer);

            WorkspaceModel active = buildWorkspace(organizer, "Active Space", WorkspaceStatus.ACTIVE);
            WorkspaceModel inactive = buildWorkspace(organizer, "Inactive Space", WorkspaceStatus.INACTIVE);
            WorkspaceModel underMaint = buildWorkspace(organizer, "Maintenance Space", WorkspaceStatus.ACTIVE);
            em.persist(active);
            em.persist(inactive);
            em.persist(underMaint);

            MaintenanceGroupModel maint = new MaintenanceGroupModel();
            maint.setWorkspace(underMaint);
            maint.setWholeWorkspace(true);
            maint.setCancelled(false);
            maint.setReason("Bảo trì hệ thống điện");
            maint.setMemberKeys("ALL");
            maint.setStartTime(LocalDateTime.now().minusHours(1));
            maint.setEndTime(LocalDateTime.now().plusHours(2));
            em.persist(maint);

            em.flush();
            customerId = customer.getId();
            organizerId = organizer.getId();
            activeWsId = active.getId();
            inactiveWsId = inactive.getId();
            maintenanceWsId = underMaint.getId();
        });
    }

    @AfterEach
    void cleanUp() {
        tx.executeWithoutResult(status -> {
            favoriteRepository.deleteAllInBatch();
            maintenanceRepository.deleteAllInBatch();
            em.createQuery("DELETE FROM WorkspaceModel").executeUpdate();
            em.createQuery("DELETE FROM UserModel").executeUpdate();
            em.createQuery("DELETE FROM RoleModel").executeUpdate();
        });
    }

    private WorkspaceModel buildWorkspace(UserModel organizer, String name, WorkspaceStatus status) {
        WorkspaceModel ws = new WorkspaceModel();
        ws.setOrganizer(organizer);
        ws.setName(name);
        ws.setCategory(WorkspaceCategory.COWORKING_HUB);
        ws.setCity("Hồ Chí Minh");
        ws.setDistrict("Quận 1");
        ws.setAddress("123 Lê Lợi");
        ws.setBookingConfirmationMode(BookingConfirmationMode.INSTANT);
        ws.setStatus(status);
        return ws;
    }

    @Test
    @DisplayName("TC-DB-01: Lặp lại addFavorite giữ nguyên createdAt và groupName")
    void repeatedAddPreservesMetadata() {
        FavoriteToggleResponseDto first = service.addFavorite(customerId, activeWsId);
        assertThat(first.getIsFavorited()).isTrue();

        tx.executeWithoutResult(status -> {
            FavoriteWorkspaceModel row = favoriteRepository.findByCustomerIdAndWorkspaceId(customerId, activeWsId).orElseThrow();
            row.setGroupName("CustomGroup");
            favoriteRepository.saveAndFlush(row);
        });

        FavoriteToggleResponseDto second = service.addFavorite(customerId, activeWsId);
        assertThat(second.getIsFavorited()).isTrue();
        assertThat(second.getFavoritedAt()).isEqualTo(first.getFavoritedAt());

        FavoriteWorkspaceModel reloaded = favoriteRepository.findByCustomerIdAndWorkspaceId(customerId, activeWsId).orElseThrow();
        assertThat(reloaded.getGroupName()).isEqualTo("CustomGroup");
    }

    @Test
    @DisplayName("TC-DB-02: 10 luồng đồng thời addFavorite cùng workspace chỉ tạo đúng 1 bản ghi, không lỗi")
    void concurrentAddsCreateSingleRecordWithoutRollbackError() throws Exception {
        int threads = 10;
        ExecutorService pool = Executors.newFixedThreadPool(threads);
        CountDownLatch ready = new CountDownLatch(threads);
        CountDownLatch go = new CountDownLatch(1);
        List<Callable<FavoriteToggleResponseDto>> tasks = new ArrayList<>();

        for (int i = 0; i < threads; i++) {
            tasks.add(() -> {
                ready.countDown();
                go.await(5, TimeUnit.SECONDS);
                return service.addFavorite(customerId, activeWsId);
            });
        }

        List<Future<FavoriteToggleResponseDto>> futures = new ArrayList<>();
        for (Callable<FavoriteToggleResponseDto> task : tasks) {
            futures.add(pool.submit(task));
        }
        assertThat(ready.await(5, TimeUnit.SECONDS)).isTrue();
        go.countDown();

        for (Future<FavoriteToggleResponseDto> f : futures) {
            FavoriteToggleResponseDto res = f.get(10, TimeUnit.SECONDS);
            assertThat(res.getIsFavorited()).isTrue();
        }
        pool.shutdownNow();

        assertThat(favoriteRepository.findByCustomerId(customerId, PageRequestDTO.DEFAULT_PAGE_SIZE > 0
                ? org.springframework.data.domain.PageRequest.of(0, 10)
                : org.springframework.data.domain.Pageable.unpaged()).getTotalElements()).isEqualTo(1L);
    }

    @Test
    @DisplayName("TC-DB-03: 10 luồng xen kẽ addFavorite và removeFavorite đồng thời không deadlock")
    void concurrentMixedAddAndRemoveDoNotDeadlock() throws Exception {
        int threads = 10;
        ExecutorService pool = Executors.newFixedThreadPool(threads);
        CountDownLatch ready = new CountDownLatch(threads);
        CountDownLatch go = new CountDownLatch(1);
        List<Future<FavoriteToggleResponseDto>> futures = new ArrayList<>();

        for (int i = 0; i < threads; i++) {
            final boolean isAdd = (i % 2 == 0);
            futures.add(pool.submit(() -> {
                ready.countDown();
                go.await(5, TimeUnit.SECONDS);
                return isAdd
                        ? service.addFavorite(customerId, activeWsId)
                        : service.removeFavorite(customerId, activeWsId);
            }));
        }

        assertThat(ready.await(5, TimeUnit.SECONDS)).isTrue();
        go.countDown();

        for (Future<FavoriteToggleResponseDto> f : futures) {
            FavoriteToggleResponseDto res = f.get(10, TimeUnit.SECONDS);
            assertThat(res.getWorkspaceId()).isEqualTo(activeWsId);
        }
        pool.shutdownNow();

        boolean existsInDb = favoriteRepository.existsByCustomerIdAndWorkspaceId(customerId, activeWsId);
        List<Long> visibleIds = service.getMyFavoriteWorkspaceIds(customerId);
        assertThat(visibleIds.contains(activeWsId)).isEqualTo(existsInDb);
    }

    @Test
    @DisplayName("TC-BE-07 & TC-BE-08: Không cho thêm khi bảo trì; giữ bản ghi khi ẩn và cho phép bỏ tim")
    void maintenanceAndInactiveVisibilityLifecycle() {
        assertThatThrownBy(() -> service.addFavorite(customerId, maintenanceWsId))
                .isInstanceOf(NotFoundException.class);
        assertThatThrownBy(() -> service.addFavorite(customerId, inactiveWsId))
                .isInstanceOf(NotFoundException.class);

        service.addFavorite(customerId, activeWsId);
        assertThat(service.getMyFavoriteWorkspaceIds(customerId)).containsExactly(activeWsId);

        // Chuyển workspace sang INACTIVE -> ẩn khỏi danh sách nhưng vẫn giữ DB và cho phép xóa
        tx.executeWithoutResult(status -> {
            WorkspaceModel ws = em.find(WorkspaceModel.class, activeWsId);
            ws.setStatus(WorkspaceStatus.INACTIVE);
            em.merge(ws);
        });
        assertThat(service.getMyFavoriteWorkspaceIds(customerId)).isEmpty();
        assertThat(favoriteRepository.existsByCustomerIdAndWorkspaceId(customerId, activeWsId)).isTrue();

        FavoriteToggleResponseDto removed = service.removeFavorite(customerId, activeWsId);
        assertThat(removed.getIsFavorited()).isFalse();
        assertThat(favoriteRepository.existsByCustomerIdAndWorkspaceId(customerId, activeWsId)).isFalse();
    }

    @Test
    @DisplayName("TC-BE-10 & TC-BE-11: Phân trang ổn định và số lượng SQL query hằng số (zero N+1)")
    void paginationStabilityAndConstantQueryCount() {
        List<Long> extraIds = tx.execute(status -> {
            UserModel org = em.find(UserModel.class, organizerId);
            List<Long> ids = new ArrayList<>();
            for (int i = 1; i <= 20; i++) {
                WorkspaceModel ws = buildWorkspace(org, "Space " + i, WorkspaceStatus.ACTIVE);
                em.persist(ws);
                em.flush();
                FavoriteWorkspaceModel fav = new FavoriteWorkspaceModel();
                fav.setId(new FavoriteWorkspaceModel.Key(customerId, ws.getId()));
                fav.setCustomer(em.getReference(UserModel.class, customerId));
                fav.setWorkspace(ws);
                em.persist(fav);
                ids.add(ws.getId());
            }
            em.flush();
            return ids;
        });
        assertThat(extraIds).hasSize(20);

        SessionFactory sessionFactory = emf.unwrap(SessionFactory.class);
        Statistics stats = sessionFactory.getStatistics();
        stats.setStatisticsEnabled(true);
        stats.clear();

        PageRequestDTO p1 = new PageRequestDTO();
        p1.setPage(1);
        p1.setSize(10);
        Page<FavoriteWorkspaceDto> page1 = service.getMyFavorites(customerId, p1);
        long queryCount = stats.getPrepareStatementCount();

        assertThat(page1.getContent()).hasSize(10);
        assertThat(page1.getTotalElements()).isEqualTo(20L);
        assertThat(queryCount).isLessThanOrEqualTo(7L); // user lookup + page + count + 3 batch repos

        PageRequestDTO p2 = new PageRequestDTO();
        p2.setPage(2);
        p2.setSize(10);
        Page<FavoriteWorkspaceDto> page2 = service.getMyFavorites(customerId, p2);
        assertThat(page2.getContent()).hasSize(10);

        List<Long> page1Ids = page1.getContent().stream().map(FavoriteWorkspaceDto::getWorkspaceId).toList();
        List<Long> page2Ids = page2.getContent().stream().map(FavoriteWorkspaceDto::getWorkspaceId).toList();
        assertThat(page1Ids).doesNotContainAnyElementsOf(page2Ids);
    }

    @Test
    @DisplayName("TC-DB-04: Xóa user tự động xóa favorite_workspace (ON DELETE CASCADE)")
    void deletingUserCascadesFavorites() {
        service.addFavorite(customerId, activeWsId);
        assertThat(favoriteRepository.existsByCustomerIdAndWorkspaceId(customerId, activeWsId)).isTrue();

        tx.executeWithoutResult(status -> {
            em.createNativeQuery("DELETE FROM users WHERE id = :id")
                    .setParameter("id", customerId)
                    .executeUpdate();
        });

        assertThat(favoriteRepository.existsByCustomerIdAndWorkspaceId(customerId, activeWsId)).isFalse();
    }
}

