package base.api.feature.workspace.service;

import base.api.feature.auth.repository.IUserRepository;
import base.api.feature.booking.repository.IBookingRepository;
import base.api.feature.operations.repository.MaintenanceGroupRepository;
import base.api.feature.resource.service.BuildingService;
import base.api.feature.resource.dto.BuildingRequests;
import base.api.feature.resource.repository.*;
import base.api.feature.organizer.repository.IOrganizerProfileRepository;
import base.api.shared.entity.organizer.OrganizerProfileModel;
import base.api.shared.entity.resource.BuildingFloorModel;
import base.api.shared.enums.OrganizerProfileStatus;
import base.api.feature.workspace.dto.WorkspaceHolidayScheduleDto;
import base.api.feature.workspace.dto.request.AddWorkspaceMediaDto;
import base.api.feature.workspace.dto.request.AssignAmenityItemDto;
import base.api.feature.workspace.dto.request.AssignWorkspaceAmenitiesDto;
import base.api.feature.workspace.dto.request.CreateWorkspaceDto;
import base.api.feature.workspace.dto.request.SyncWorkspaceMediaDto;
import base.api.feature.workspace.dto.request.UpdateWorkspaceDto;
import base.api.feature.workspace.dto.response.WorkspaceDetailDto;
import base.api.feature.workspace.dto.response.WorkspaceOperatingHourDto;
import base.api.feature.workspace.repository.IWorkspaceOperatingHourRepository;
import base.api.feature.workspace.repository.IWorkspaceRepository;
import base.api.feature.workspace.repository.IAmenityRepository;
import base.api.feature.workspace.repository.IMediaRepository;
import base.api.feature.workspace.repository.IWorkspaceAmenityRepository;
import base.api.feature.workspace.service.impl.WorkspaceAmenityServiceImpl;
import base.api.feature.workspace.service.impl.WorkspaceMediaServiceImpl;
import base.api.feature.workspace.service.impl.WorkspaceServiceImpl;
import base.api.shared.entity.RoleModel;
import base.api.shared.entity.UserModel;
import base.api.shared.entity.workspace.WorkspaceModel;
import base.api.shared.entity.workspace.AmenityModel;
import base.api.shared.entity.workspace.WorkspaceOperatingHourModel;
import base.api.shared.enums.UserStatus;
import base.api.shared.exception.ConflictException;
import base.api.shared.security.CurrentUserProvider;
import jakarta.persistence.EntityManager;
import java.time.LocalDate;
import java.time.Clock;
import java.time.LocalTime;
import java.math.BigDecimal;
import java.util.List;
import java.util.Set;
import java.util.UUID;
import java.util.stream.IntStream;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.jdbc.AutoConfigureTestDatabase;
import org.springframework.boot.test.autoconfigure.orm.jpa.DataJpaTest;
import org.springframework.test.context.ActiveProfiles;
import org.springframework.test.util.ReflectionTestUtils;
import org.springframework.transaction.PlatformTransactionManager;
import org.springframework.transaction.annotation.Propagation;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.transaction.support.TransactionTemplate;
import static org.assertj.core.api.Assertions.*;
import static org.mockito.Mockito.mock;

/** Real commit boundaries on isolated H2; never starts local services or connects to the deployed database. */
@DataJpaTest(properties = {
        "spring.datasource.url=jdbc:h2:mem:workspace_hours_version;MODE=MySQL;DB_CLOSE_DELAY=-1",
        "spring.datasource.driver-class-name=org.h2.Driver",
        "spring.datasource.username=sa",
        "spring.datasource.password=",
        "spring.jpa.hibernate.ddl-auto=create-drop",
        "spring.jpa.database-platform=org.hibernate.dialect.H2Dialect",
        "spring.jpa.properties.hibernate.type.preferred_boolean_jdbc_type=TINYINT",
        "spring.jpa.show-sql=false",
        "spring.sql.init.mode=never",
        "spring.flyway.enabled=false"
}, showSql = false)
@ActiveProfiles("test")
@AutoConfigureTestDatabase(replace = AutoConfigureTestDatabase.Replace.NONE)
@Transactional(propagation = Propagation.NOT_SUPPORTED)
class WorkspaceHoursVersionDatabaseTest {
    @Autowired EntityManager em;
    @Autowired PlatformTransactionManager transactionManager;
    @Autowired IWorkspaceRepository workspaces;
    @Autowired IWorkspaceOperatingHourRepository hours;
    @Autowired IUserRepository users;
    @Autowired IBuildingRepository buildings;
    @Autowired IBuildingFloorRepository floors;
    @Autowired IFloorPlanRepository layouts;
    @Autowired IBookableResourceRepository resources;
    @Autowired IOrganizerProfileRepository profiles;
    @Autowired MaintenanceGroupRepository maintenance;
    @Autowired IAmenityRepository amenityCatalog;
    @Autowired IWorkspaceAmenityRepository workspaceAmenities;
    @Autowired IMediaRepository workspaceMedia;
    private TransactionTemplate tx;
    private WorkspaceServiceImpl service;
    private Long ownerId;
    private Long workspaceId;
    private Integer initialVersion;

    @BeforeEach void setup() {
        tx = new TransactionTemplate(transactionManager);
        var holidayService = new WorkspaceHolidayService(hours, mock(MaintenanceGroupRepository.class));
        ReflectionTestUtils.setField(holidayService, "em", em);
        service = new WorkspaceServiceImpl(workspaces, users, hours, mock(IBookingRepository.class), mock(BuildingService.class));
        ReflectionTestUtils.setField(service, "holidays", holidayService);
        tx.executeWithoutResult(status -> {
            var roles = em.createQuery("from RoleModel r where r.name='ORGANIZER'", RoleModel.class).getResultList();
            var role = roles.isEmpty() ? new RoleModel("ORGANIZER", "Isolated test role") : roles.get(0);
            if (role.getId() == null) em.persist(role);
            String unique = UUID.randomUUID().toString();
            var owner = new UserModel();
            owner.setUserName("hours-" + unique);
            owner.setEmail(unique + "@example.test");
            owner.setPassword("isolated-test-value");
            owner.setRoleEntity(role);
            owner.setStatus(UserStatus.ACTIVE);
            owner.setVerified(true);
            em.persist(owner);
            var workspace = new WorkspaceModel();
            workspace.setOrganizer(owner);
            workspace.setName("Operating hours test workspace");
            em.persist(workspace);
            em.flush();
            ownerId = owner.getId();
            workspaceId = workspace.getId();
            for (int day = 1; day <= 7; day++) {
                var row = new WorkspaceOperatingHourModel();
                row.setId(new WorkspaceOperatingHourModel.Key(workspaceId, day));
                row.setWorkspace(workspace);
                row.setOpenTime(LocalTime.of(8, 0));
                row.setCloseTime(LocalTime.of(20, 0));
                row.setClosed(day == 7);
                em.persist(row);
            }
            em.flush();
            initialVersion = workspace.getVersion();
        });
    }

    private List<WorkspaceOperatingHourDto> schedule(int openingHour) {
        return IntStream.rangeClosed(1, 7).mapToObj(day -> WorkspaceOperatingHourDto.builder()
                .dayOfWeek(day).openTime(LocalTime.of(openingHour, 0)).closeTime(LocalTime.of(20, 0))
                .isClosed(day == 7).is24Hours(false).closesNextDay(false).build()).toList();
    }

    private WorkspaceDetailDto save(UpdateWorkspaceDto request) {
        return tx.execute(status -> service.updateWorkspace(ownerId, workspaceId, request));
    }

    private Integer storedVersion() {
        return tx.execute(status -> em.find(WorkspaceModel.class, workspaceId).getVersion());
    }

    private BuildingService buildingService() {
        return new BuildingService(buildings, floors, layouts, resources, workspaces, users,
                profiles, em, mock(ResourceUsageRepository.class), Clock.systemUTC());
    }

    private BuildingRequests.WorkspaceSite siteInput(String address, String revision) {
        return new BuildingRequests.WorkspaceSite(address, "Da Nang", "Hai Chau",
                new BigDecimal("16.05"), new BigDecimal("108.20"), revision,
                List.of(new BuildingRequests.SiteFloor(1, new BigDecimal("12"), new BigDecimal("9"),
                        BuildingFloorModel.Outline.RECTANGULAR)));
    }

    private void saveLocationAndFloors() {
        var buildingService = buildingService();
        approveOrganizer();
        tx.executeWithoutResult(status ->
                buildingService.saveWorkspaceSite(ownerId, workspaceId, siteInput("42 Test Street", null)));
    }

    private void approveOrganizer() {
        tx.executeWithoutResult(status -> {
            var profile = new OrganizerProfileModel();
            profile.setOrganizer(em.find(UserModel.class, ownerId));
            profile.setStatus(OrganizerProfileStatus.APPROVED);
            em.persist(profile);
        });
    }

    @Test void createAndReviewReturnTheVersionTheNextPageCanUse() {
        var buildingService = buildingService();
        ReflectionTestUtils.setField(service, "buildings", buildingService);
        ReflectionTestUtils.setField(service, "organizerProfiles", profiles);
        ReflectionTestUtils.setField(service, "maintenanceGroups", maintenance);
        var created = tx.execute(status -> service.createWorkspace(ownerId, CreateWorkspaceDto.builder()
                .name("New wizard workspace").operatingHours(schedule(8)).build()));
        workspaceId = created.getId();
        assertThat(created.getVersion()).isEqualTo(storedVersion());
        approveOrganizer();
        var actor = mock(CurrentUserProvider.class);
        var amenities = new WorkspaceAmenityServiceImpl(workspaces, workspaceAmenities, amenityCatalog, actor);
        var media = new WorkspaceMediaServiceImpl(workspaces, workspaceMedia, resources, actor,
                mock(IMediaStorageService.class));
        var editor = new WorkspaceEditService(workspaces, service, buildingService, amenities, media);
        var location = tx.execute(status -> editor.save(ownerId, workspaceId, new WorkspaceEditService.Input(
                UpdateWorkspaceDto.builder().expectedVersion(created.getVersion()).build(),
                siteInput("42 Test Street", null), null, null)));
        var hoursSaved = save(UpdateWorkspaceDto.builder().expectedVersion(location.getVersion())
                .entryInstructions("Use the main entrance").operatingHours(schedule(9)).build());
        var amenity = tx.execute(status -> {
            var item = new AmenityModel();
            item.setName("Wi-Fi");
            item.setCategory(base.api.shared.enums.AmenityCategory.values()[0]);
            return amenityCatalog.save(item).getId();
        });
        tx.executeWithoutResult(status -> amenities.syncWorkspaceAmenities(workspaceId, ownerId,
                AssignWorkspaceAmenitiesDto.builder().amenities(List.of(AssignAmenityItemDto.builder()
                        .amenityId(amenity).addonPricePerHour(BigDecimal.ZERO).build())).build()));
        tx.executeWithoutResult(status -> media.syncMedia(workspaceId, SyncWorkspaceMediaDto.builder()
                .items(List.of(AddWorkspaceMediaDto.builder().url("https://example.test/workspace.jpg")
                        .isCover(true).displayOrder(0).build())).build(), ownerId));
        var reviewed = save(UpdateWorkspaceDto.builder().expectedVersion(hoursSaved.getVersion())
                .name("New wizard workspace").entryInstructions("Use the main entrance")
                .operatingHours(schedule(9)).holidayCodes(Set.of()).holidaySchedules(List.of()).build());
        assertThat(reviewed.getVersion()).isEqualTo(storedVersion());
        assertThat(tx.execute(status -> amenities.getWorkspaceAmenities(workspaceId, ownerId)).stream())
                .extracting(item -> item.getAmenityId()).containsExactly(amenity);
        assertThat(tx.execute(status -> media.getWorkspaceMedia(workspaceId, ownerId)).stream())
                .extracting(item -> item.getUrl()).containsExactly("https://example.test/workspace.jpg");
    }

    @Test void editorSavesLocationAndCoreFieldsUsingTheSameInitialVersion() {
        saveLocationAndFloors();
        var buildingService = buildingService();
        ReflectionTestUtils.setField(service, "buildings", buildingService);
        var editor = new WorkspaceEditService(workspaces, service, buildingService,
                mock(IWorkspaceAmenityService.class), mock(IWorkspaceMediaService.class));
        var site = tx.execute(status -> buildingService.workspaceSite(ownerId, workspaceId));
        var input = new WorkspaceEditService.Input(
                UpdateWorkspaceDto.builder().expectedVersion(storedVersion())
                        .entryInstructions("Use the side entrance").operatingHours(schedule(10)).build(),
                siteInput("44 Test Street", site.revision()), null, null);
        var saved = tx.execute(status -> editor.save(ownerId, workspaceId, input));
        assertThat(saved.getAddress()).isEqualTo("44 Test Street");
        assertThat(saved.getEntryInstructions()).isEqualTo("Use the side entrance");
        assertThat(saved.getVersion()).isEqualTo(storedVersion());
    }

    @Test void realLocationSynchronizationKeepsConsecutiveWizardSavesOnTheCommittedVersion() {
        saveLocationAndFloors();
        ReflectionTestUtils.setField(service, "buildings", new BuildingService(buildings, floors, layouts, resources,
                workspaces, users, profiles, em, mock(ResourceUsageRepository.class), Clock.systemUTC()));
        var first = save(UpdateWorkspaceDto.builder().expectedVersion(storedVersion())
                .entryInstructions("Go straight").operatingHours(schedule(9))
                .holidayCodes(Set.of()).holidaySchedules(List.of()).build());
        assertThat(first.getVersion()).as("the hours response version must already be committed")
                .isEqualTo(storedVersion());
        var second = save(UpdateWorkspaceDto.builder().expectedVersion(first.getVersion())
                .entryInstructions("Go straight").operatingHours(schedule(9))
                .holidayCodes(Set.of()).holidaySchedules(List.of()).build());
        assertThat(second.getVersion()).isEqualTo(storedVersion());
    }

    @Test void realLocationSynchronizationKeepsHolidayChangesAndResponseVersionTogether() {
        saveLocationAndFloors();
        ReflectionTestUtils.setField(service, "buildings", new BuildingService(buildings, floors, layouts, resources,
                workspaces, users, profiles, em, mock(ResourceUsageRepository.class), Clock.systemUTC()));
        var result = save(UpdateWorkspaceDto.builder().expectedVersion(storedVersion())
                .entryInstructions("Go straight").operatingHours(schedule(9))
                .holidayCodes(Set.of("NEW_YEAR")).holidaySchedules(List.of(new WorkspaceHolidayScheduleDto(
                        "NEW_YEAR", LocalDate.of(2001, 1, 1), LocalDate.of(2001, 1, 1)))).build());
        assertThat(result.getVersion()).isEqualTo(storedVersion());
        Set<String> codes = tx.execute(status -> Set.copyOf(em.find(WorkspaceModel.class, workspaceId).getHolidayCodes()));
        assertThat(codes).containsExactly("NEW_YEAR");
    }

    @Test void savingLocationAndFloorsInvalidatesThePreviouslyLoadedWorkspaceVersion() {
        saveLocationAndFloors();
        assertThat(storedVersion()).as("site saving changes the workspace address in the same session")
                .isGreaterThan(initialVersion);
        assertThatThrownBy(() -> save(UpdateWorkspaceDto.builder().expectedVersion(initialVersion)
                .entryInstructions("Continue to hours with the wizard's previous version")
                .operatingHours(schedule(8)).build()))
                .isInstanceOf(ConflictException.class)
                .hasMessage("Không gian làm việc đã được cập nhật bởi phiên khác. Vui lòng tải lại dữ liệu mới nhất.");
    }

    @Test void hoursCanBeSavedAfterReloadingTheVersionFollowingLocationAndFloorSave() {
        saveLocationAndFloors();
        Integer refreshedVersion = storedVersion();
        var result = save(UpdateWorkspaceDto.builder().expectedVersion(refreshedVersion)
                .entryInstructions("Go straight").operatingHours(schedule(8))
                .holidayCodes(Set.of()).holidaySchedules(List.of()).build());
        assertThat(result.getVersion()).isEqualTo(storedVersion());
        String instructions = tx.execute(status -> em.find(WorkspaceModel.class, workspaceId).getEntryInstructions());
        assertThat(instructions).isEqualTo("Go straight");
    }

    @Test void unchangedWeeklyHoursAndChangedInstructionsReturnTheCommittedVersion() {
        var result = save(UpdateWorkspaceDto.builder().expectedVersion(initialVersion)
                .entryInstructions("Go straight to reception").operatingHours(schedule(8))
                .holidayCodes(Set.of()).holidaySchedules(List.of()).build());
        assertThat(storedVersion()).isGreaterThan(initialVersion);
        assertThat(result.getVersion()).as("response version must equal the committed database version")
                .isEqualTo(storedVersion());
    }

    @Test void twoConsecutiveHoursStepSavesCanUseThePreviousResponseVersion() {
        var first = save(UpdateWorkspaceDto.builder().expectedVersion(initialVersion)
                .entryInstructions("First instructions").operatingHours(schedule(8))
                .holidayCodes(Set.of()).holidaySchedules(List.of()).build());
        assertThatCode(() -> save(UpdateWorkspaceDto.builder().expectedVersion(first.getVersion())
                .entryInstructions("Updated instructions").operatingHours(schedule(8))
                .holidayCodes(Set.of()).holidaySchedules(List.of()).build())).doesNotThrowAnyException();
    }

    @Test void changingWeeklyHoursReturnsTheCommittedVersion() {
        var result = save(UpdateWorkspaceDto.builder().expectedVersion(initialVersion)
                .entryInstructions("Instructions with new hours").operatingHours(schedule(9))
                .holidayCodes(Set.of()).holidaySchedules(List.of()).build());
        assertThat(result.getVersion()).isEqualTo(storedVersion());
    }

    @Test void holidayOnlyChangesReturnTheCommittedVersion() {
        var result = save(UpdateWorkspaceDto.builder().expectedVersion(initialVersion).operatingHours(schedule(8))
                .holidayCodes(Set.of("NEW_YEAR")).holidaySchedules(List.of(new WorkspaceHolidayScheduleDto(
                        "NEW_YEAR", LocalDate.of(2001, 1, 1), LocalDate.of(2001, 1, 1)))).build());
        assertThat(storedVersion()).isGreaterThan(initialVersion);
        assertThat(result.getVersion()).isEqualTo(storedVersion());
    }

    @Test void unchangedPayloadKeepsItsVersion() {
        var result = save(UpdateWorkspaceDto.builder().expectedVersion(initialVersion).operatingHours(schedule(8))
                .holidayCodes(Set.of()).holidaySchedules(List.of()).build());
        assertThat(result.getVersion()).isEqualTo(storedVersion()).isEqualTo(initialVersion);
    }

    @Test void aGenuineUpdateByAnotherSessionStillRejectsTheStaleVersion() {
        tx.executeWithoutResult(status -> em.find(WorkspaceModel.class, workspaceId).setEntryInstructions("Another session"));
        assertThat(storedVersion()).isGreaterThan(initialVersion);
        assertThatThrownBy(() -> save(UpdateWorkspaceDto.builder().expectedVersion(initialVersion)
                .entryInstructions("Must not overwrite").operatingHours(schedule(8)).build()))
                .isInstanceOf(ConflictException.class).hasMessageContaining("phiên khác");
        String storedInstructions = tx.execute(status -> em.find(WorkspaceModel.class, workspaceId).getEntryInstructions());
        assertThat(storedInstructions).isEqualTo("Another session");
    }
}
