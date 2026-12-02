package base.api.feature.personalization.repository;

import base.api.shared.entity.personalization.FavoriteWorkspaceModel;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

@Repository
public interface IFavoriteWorkspaceRepository extends JpaRepository<FavoriteWorkspaceModel, FavoriteWorkspaceModel.Key> {
    Page<FavoriteWorkspaceModel> findByCustomerId(Long customerId, Pageable pageable);
    Optional<FavoriteWorkspaceModel> findByCustomerIdAndWorkspaceId(Long customerId, Long workspaceId);
    boolean existsByCustomerIdAndWorkspaceId(Long customerId, Long workspaceId);

    @Query("""
            SELECT f.id.workspaceId
            FROM FavoriteWorkspaceModel f
            JOIN f.workspace w
            WHERE f.id.customerId = :customerId
              AND w.status = base.api.shared.enums.WorkspaceStatus.ACTIVE
              AND NOT EXISTS (
                  SELECT g.id FROM MaintenanceGroupModel g
                  WHERE g.workspace.id = w.id
                    AND g.cancelled = false
                    AND g.wholeWorkspace = true
                    AND g.startTime <= :now
                    AND g.endTime > :now
              )
            ORDER BY f.createdAt DESC, f.id.workspaceId DESC
            """)
    List<Long> findVisibleFavoriteWorkspaceIds(
            @Param("customerId") Long customerId,
            @Param("now") LocalDateTime now);

    @Query(value = """
            SELECT f
            FROM FavoriteWorkspaceModel f
            JOIN FETCH f.workspace w
            WHERE f.id.customerId = :customerId
              AND w.status = base.api.shared.enums.WorkspaceStatus.ACTIVE
              AND NOT EXISTS (
                  SELECT g.id FROM MaintenanceGroupModel g
                  WHERE g.workspace.id = w.id
                    AND g.cancelled = false
                    AND g.wholeWorkspace = true
                    AND g.startTime <= :now
                    AND g.endTime > :now
              )
            """,
            countQuery = """
            SELECT COUNT(f)
            FROM FavoriteWorkspaceModel f
            JOIN f.workspace w
            WHERE f.id.customerId = :customerId
              AND w.status = base.api.shared.enums.WorkspaceStatus.ACTIVE
              AND NOT EXISTS (
                  SELECT g.id FROM MaintenanceGroupModel g
                  WHERE g.workspace.id = w.id
                    AND g.cancelled = false
                    AND g.wholeWorkspace = true
                    AND g.startTime <= :now
                    AND g.endTime > :now
              )
            """)
    Page<FavoriteWorkspaceModel> findVisibleFavoritesPage(
            @Param("customerId") Long customerId,
            @Param("now") LocalDateTime now,
            Pageable pageable);

    @Modifying
    @Query("""
            DELETE FROM FavoriteWorkspaceModel f
            WHERE f.id.customerId = :customerId
              AND f.id.workspaceId = :workspaceId
            """)
    int deleteByCustomerIdAndWorkspaceId(
            @Param("customerId") Long customerId,
            @Param("workspaceId") Long workspaceId);
}

