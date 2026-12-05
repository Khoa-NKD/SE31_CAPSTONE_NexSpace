package base.api.feature.resource;

import static org.assertj.core.api.Assertions.*;

import base.api.feature.resource.dto.BuildingRequests.Building;
import base.api.feature.resource.dto.FloorManagement;
import base.api.feature.resource.dto.ResourceRequests.*;
import base.api.feature.resource.repository.IBookableResourceRepository;
import base.api.feature.resource.service.OrganizerResourceService;
import base.api.feature.resource.service.PublicFloorMapService;
import base.api.feature.resource.service.ResourceCanvas;
import base.api.shared.entity.*;
import base.api.shared.entity.booking.BookingModel;
import base.api.shared.entity.organizer.OrganizerProfileModel;
import base.api.shared.entity.resource.*;
import base.api.shared.entity.workspace.WorkspaceModel;
import base.api.shared.enums.*;
import base.api.shared.exception.*;

import jakarta.persistence.EntityManager;

import org.junit.jupiter.api.*;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.EnumSource;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.jdbc.AutoConfigureTestDatabase;
import org.springframework.boot.test.autoconfigure.orm.jpa.DataJpaTest;
import org.springframework.boot.test.context.TestConfiguration;
import org.springframework.context.annotation.*;
import org.springframework.test.context.ActiveProfiles;

import java.math.BigDecimal;
import java.time.*;
import java.util.List;

/** Explicit in-memory H2 configuration: never imports Local or starts seeds/mail. */
@DataJpaTest(
        properties = {
            "spring.datasource.url=jdbc:h2:mem:resource_management;MODE=MySQL;DB_CLOSE_DELAY=-1",
            "spring.datasource.driver-class-name=org.h2.Driver",
            "spring.datasource.username=sa",
            "spring.datasource.password=",
            "spring.jpa.hibernate.ddl-auto=create-drop",
            "spring.jpa.database-platform=org.hibernate.dialect.H2Dialect",
            "spring.jpa.show-sql=false",
            "spring.sql.init.mode=never",
            "spring.flyway.enabled=false"
        },
        showSql = false)
@ActiveProfiles("test")
@AutoConfigureTestDatabase(replace = AutoConfigureTestDatabase.Replace.NONE)
@Import({
    OrganizerResourceService.class,
    base.api.feature.resource.service.BuildingService.class,
    base.api.feature.resource.repository.ResourceUsageRepository.class,
    base.api.feature.resource.service.PublicFloorMapService.class,
    OrganizerResourceDatabaseTest.TestClock.class
})
class OrganizerResourceDatabaseTest {

    @Test
    void buildingAddressMustBeUniqueWithinOrganizerCatalog() {
        String address = "42 Trần Phú, Đà Nẵng";
        buildings.createBuilding(owner.getId(), new Building("West Tower", address, null));
        var otherBuildingId = buildings.createBuilding(owner.getId(), new Building("East Tower", "44 Trần Phú, Đà Nẵng", null));
        var east = buildings.catalog(owner.getId()).stream()
                .filter(building -> building.id().equals(otherBuildingId))
                .findFirst().orElseThrow();
        buildings.createBuilding(other.getId(), new Building("Other Organizer Tower", address, null));

        assertThatThrownBy(() -> buildings.createBuilding(owner.getId(),
                new Building("New Tower", "42  TRẦN PHÚ , ĐÀ NẴNG", null)))
                .isInstanceOf(ConflictException.class).hasMessage("A building with this address already exists");
        assertThatThrownBy(() -> buildings.updateBuilding(owner.getId(), east.id(),
                new Building(east.name(), address, east.revision())))
                .isInstanceOf(ConflictException.class).hasMessage("A building with this address already exists");
    }

    @Test
    void allocationInheritsBuildingLocationAndRemovingLastDraftAllocationClearsIt() {
        workspace.setStatus(WorkspaceStatus.DRAFT); em.flush();
        var area = allocation(1);
        var revision = service.floorLayout(owner.getId(), workspace.getId(), floor.getId()).floor().revision();
        var linked = buildings.attach(owner.getId(), workspace.getId(), floor.getId(),
                new base.api.feature.resource.dto.BuildingRequests.Allocation(area.buildingFloorId(), area.x(), area.y(), area.width(), area.height(), area.name(), revision));
        em.flush();
        assertThat(workspace.getAddress()).isEqualTo("Test address");
        assertThat(workspace.getCity()).isEqualTo("Đà Nẵng");
        assertThat(workspace.getDistrict()).isEqualTo("Ngũ Hành Sơn");
        assertThat(workspace.getLatitude()).isEqualByComparingTo("16.05");
        var neighbor = new WorkspaceModel();
        neighbor.setOrganizer(owner);
        neighbor.setName("East wing workspace");
        neighbor.setStatus(WorkspaceStatus.DRAFT);
        em.persist(neighbor);
        em.flush();
        buildings.attach(owner.getId(), neighbor.getId(), null, allocation(2));
        var source = buildings.catalog(owner.getId()).get(0);
        buildings.updateBuilding(owner.getId(), source.id(), new base.api.feature.resource.dto.BuildingRequests.Building(
                source.name(), "Updated building address", source.revision(),
                new BigDecimal("10.78"), new BigDecimal("106.70"), null, "Hồ Chí Minh", "Bến Thành"));
        em.flush();
        em.refresh(workspace);
        em.refresh(neighbor);
        assertThat(List.of(workspace, neighbor)).allSatisfy(updated -> {
            assertThat(updated.getAddress()).isEqualTo("Updated building address");
            assertThat(updated.getCity()).isEqualTo("Hồ Chí Minh");
            assertThat(updated.getDistrict()).isEqualTo("Bến Thành");
            assertThat(updated.getLatitude()).isEqualByComparingTo("10.78");
            assertThat(updated.getLongitude()).isEqualByComparingTo("106.70");
        });
        service.deleteFloor(owner.getId(), workspace.getId(), linked.id(), linked.revision());
        assertThat(workspace.getAddress()).isNull();
        assertThat(workspace.getLatitude()).isNull();
        assertThat(neighbor.getAddress()).isEqualTo("Updated building address");
    }

    @Test
    void unusedResourceTypeCanBeDeletedAndDisappearsFromOptions() {
        service.deleteType(owner.getId(), workspace.getId(), type.getId(), base.api.feature.resource.dto.ResourceResponses.revision(type));
        assertThat(em.find(ResourceTypeModel.class, type.getId())).isNull();
        assertThat(service.options(owner.getId(), workspace.getId()).types()).isEmpty();
    }

    @Test
    void typeDeletionRejectsOtherOwnersAndTypesOutsideTheWorkspace() {
        String revision = base.api.feature.resource.dto.ResourceResponses.revision(type);
        assertThatThrownBy(() -> service.deleteType(other.getId(), workspace.getId(), type.getId(), revision))
                .isInstanceOf(NotFoundException.class);
        var another = new WorkspaceModel(); another.setOrganizer(other); another.setName("Other workspace");
        another.setStatus(WorkspaceStatus.DRAFT); em.persist(another); em.flush();
        assertThatThrownBy(() -> service.deleteType(other.getId(), another.getId(), type.getId(), revision))
                .isInstanceOf(NotFoundException.class);
        assertThat(em.find(ResourceTypeModel.class, type.getId())).isNotNull();
    }

    @Test
    void typeDeletionRejectsStaleRevisions() {
        assertThatThrownBy(() -> service.deleteType(owner.getId(), workspace.getId(), type.getId(), "stale"))
                .isInstanceOf(ConflictException.class).hasMessageContaining("changed");
        assertThat(em.find(ResourceTypeModel.class, type.getId())).isNotNull();
    }

    @ParameterizedTest
    @EnumSource(BookableResourceStatus.class)
    void everyResourceStatusBlocksDeletingItsType(BookableResourceStatus status) {
        var seat = service.create(owner.getId(), workspace.getId(), input("TYPE-IN-USE", null));
        em.find(BookableResourceModel.class, seat.id()).setStatus(status); em.flush();
        assertThatThrownBy(() -> service.deleteType(owner.getId(), workspace.getId(), type.getId(),
                base.api.feature.resource.dto.ResourceResponses.revision(type)))
                .isInstanceOf(ConflictException.class).hasMessageContaining("still used by");
        assertThat(em.find(ResourceTypeModel.class, type.getId())).isNotNull();
        assertThat(em.find(BookableResourceModel.class, seat.id())).isNotNull();
    }

    @Test
    void inactivePricingRulesStillBlockTypeDeletion() {
        var rule = new base.api.shared.entity.pricing.PricingRuleModel();
        rule.setWorkspace(workspace); rule.setResourceType(type); rule.setName("Retained price rule");
        rule.setModifierType(PricingModifierType.CUSTOM); rule.setActive(false); em.persist(rule); em.flush();
        assertThatThrownBy(() -> service.deleteType(owner.getId(), workspace.getId(), type.getId(),
                base.api.feature.resource.dto.ResourceResponses.revision(type)))
                .isInstanceOf(ConflictException.class).hasMessageContaining("pricing or discount rules");
        assertThat(em.find(base.api.shared.entity.pricing.PricingRuleModel.class, rule.getId())).isNotNull();
    }

    @Test
    void draftDiscountRulesStillBlockTypeDeletion() {
        var rule = new base.api.shared.entity.pricing.DiscountRuleModel();
        rule.setWorkspace(workspace); rule.setResourceType(type); rule.setCreatedBy(owner); rule.setName("Draft discount");
        rule.setDiscountType(DiscountType.PERCENT); rule.setDiscountValue(BigDecimal.ONE);
        rule.setStartAt(LocalDateTime.of(2026, 11, 11, 0, 0)); rule.setEndAt(rule.getStartAt().plusDays(1));
        em.persist(rule); em.flush();
        assertThatThrownBy(() -> service.deleteType(owner.getId(), workspace.getId(), type.getId(),
                base.api.feature.resource.dto.ResourceResponses.revision(type)))
                .isInstanceOf(ConflictException.class).hasMessageContaining("pricing or discount rules");
        assertThat(em.find(base.api.shared.entity.pricing.DiscountRuleModel.class, rule.getId())).isNotNull();
    }

    @Test
    void activationRequiresABuildingAllocation() {
        assertThatThrownBy(() -> buildings.syncWorkspaceLocation(workspace, true)).isInstanceOf(BadRequestException.class);
    }

    @Test
    void incompleteBuildingCannotBeLinked() {
        var id = buildings.createBuilding(owner.getId(), new base.api.feature.resource.dto.BuildingRequests.Building("Old building", "Old address", null));
        var physicalId = buildings.createPhysicalFloor(owner.getId(), id,
                new base.api.feature.resource.dto.BuildingRequests.PhysicalFloor("Floor 2", 2, new BigDecimal("1200"), new BigDecimal("800"), null));
        assertThatThrownBy(() -> buildings.attach(owner.getId(), workspace.getId(), null,
                new base.api.feature.resource.dto.BuildingRequests.Allocation(physicalId, BigDecimal.ZERO, BigDecimal.ZERO, new BigDecimal("1200"), new BigDecimal("800"), "Area", null)))
                .isInstanceOf(BadRequestException.class).hasMessageContaining("Complete the building address");
    }

    @Test
    void creatingBuildingCanCreateItsNumberedEmptyFloors() {
        var id = buildings.createBuilding(owner.getId(), new base.api.feature.resource.dto.BuildingRequests.Building(
                "Multi-floor building", "82 Nguyen Van Thoai", null, null, null, 3));
        em.flush(); em.clear();
        var saved = buildings.catalog(owner.getId()).stream().filter(b -> b.id().equals(id)).findFirst().orElseThrow();
        assertThat(saved.floors()).extracting(base.api.feature.resource.dto.BuildingResponses.PhysicalFloor::floorNumber)
                .containsExactly(1, 2, 3);
        assertThat(saved.floors()).allSatisfy(floor -> {
            assertThat(floor.occupants()).isEmpty();
            assertThat(floor.width()).isEqualByComparingTo("1200");
            assertThat(floor.height()).isEqualByComparingTo("900");
            assertThat(floor.realWidthM()).isEqualByComparingTo("20");
            assertThat(floor.realLengthM()).isEqualByComparingTo("15");
            assertThat(floor.geometryVersion()).isEqualTo(2);
        });
    }

    @Test
    void anEmptyLegacyFloorCanBeMeasuredBeforeLinkingAndStaleUpdatesAreRejected() {
        var buildingId = buildings.createBuilding(owner.getId(), new base.api.feature.resource.dto.BuildingRequests.Building(
                "Measure first", "Measure first address", null, new BigDecimal("16.05"), new BigDecimal("108.24"), null, "Da Nang", "Ward"));
        var physicalId = buildings.createPhysicalFloor(owner.getId(), buildingId,
                new base.api.feature.resource.dto.BuildingRequests.PhysicalFloor("Floor 2", 2, new BigDecimal("1200"), new BigDecimal("800"), null));
        var before = buildings.catalog(owner.getId()).stream().filter(b -> b.id().equals(buildingId)).findFirst().orElseThrow().floors().get(0);
        var update = new base.api.feature.resource.dto.BuildingRequests.PhysicalFloor("Floor 2", 2,
                new BigDecimal("1800"), new BigDecimal("900"), before.revision(), new BigDecimal("30"), new BigDecimal("15"));
        buildings.updatePhysicalFloor(owner.getId(), physicalId, update);
        em.flush(); em.clear();
        var saved = buildings.catalog(owner.getId()).stream().filter(b -> b.id().equals(buildingId)).findFirst().orElseThrow().floors().get(0);
        assertThat(saved.geometryVersion()).isEqualTo(2);
        assertThat(saved.realWidthM()).isEqualByComparingTo("30");
        assertThat(saved.realLengthM()).isEqualByComparingTo("15");
        assertThat(saved.width()).isEqualByComparingTo("1800");
        assertThat(saved.height()).isEqualByComparingTo("900");
        assertThatThrownBy(() -> buildings.updatePhysicalFloor(owner.getId(), physicalId, update)).isInstanceOf(ConflictException.class);
    }

    @Test
    void linkingAnUnmeasuredFloorRequiresRealDimensionsInsteadOfGuessingFromPixels() {
        var buildingId = buildings.createBuilding(owner.getId(), new base.api.feature.resource.dto.BuildingRequests.Building(
                "Unmeasured floor", "Unmeasured address", null, new BigDecimal("16.05"), new BigDecimal("108.24"), null, "Da Nang", "Ward"));
        var physicalId = buildings.createPhysicalFloor(owner.getId(), buildingId,
                new base.api.feature.resource.dto.BuildingRequests.PhysicalFloor("Floor 2", 2, new BigDecimal("1200"), new BigDecimal("800"), null));
        assertThatThrownBy(() -> buildings.attach(owner.getId(), workspace.getId(), null,
                new base.api.feature.resource.dto.BuildingRequests.Allocation(physicalId, BigDecimal.ZERO, BigDecimal.ZERO,
                        new BigDecimal("600"), new BigDecimal("800"), "Workspace area", null)))
                .isInstanceOf(ConflictException.class).hasMessageContaining("real dimensions");
    }

    @Test
    void buildingCoordinatesPersistAndLegacyAddressEditsInvalidateOldPins() {
        var id = buildings.createBuilding(owner.getId(), new base.api.feature.resource.dto.BuildingRequests.Building(
                "Innovation Hub", "82 Nguyen Van Thoai", null, new BigDecimal("16.05440000"), new BigDecimal("108.20220000")));
        em.clear();
        var saved = buildings.catalog(owner.getId()).stream().filter(b -> b.id().equals(id)).findFirst().orElseThrow();
        assertThat(saved.latitude()).isEqualByComparingTo("16.0544");
        assertThat(saved.longitude()).isEqualByComparingTo("108.2022");
        assertThat(saved.floors()).isEmpty();
        buildings.updateBuilding(owner.getId(), id, new base.api.feature.resource.dto.BuildingRequests.Building(
                "Renamed Hub", saved.address(), saved.revision()));
        em.flush(); em.clear();
        saved = buildings.catalog(owner.getId()).stream().filter(b -> b.id().equals(id)).findFirst().orElseThrow();
        assertThat(saved.latitude()).isEqualByComparingTo("16.0544");
        buildings.updateBuilding(owner.getId(), id, new base.api.feature.resource.dto.BuildingRequests.Building(
                saved.name(), "A different street", saved.revision()));
        em.flush(); em.clear();
        saved = buildings.catalog(owner.getId()).stream().filter(b -> b.id().equals(id)).findFirst().orElseThrow();
        assertThat(saved.latitude()).isNull();
        assertThat(saved.longitude()).isNull();
        assertThat(buildings.catalog(other.getId())).noneMatch(b -> b.id().equals(id));
    }

    @Test
    void savingAnActiveDeskDuringWorkspaceMaintenanceDoesNotReactivateBooking() {
        var desk = service.create(owner.getId(), workspace.getId(), input("MAINTENANCE-DESK", null));
        desk = statusAfterPublishingFixture(owner.getId(), desk.id(), new Status(BookableResourceStatus.ACTIVE, desk.revision()));
        workspace.setStatus(WorkspaceStatus.MAINTENANCE);
        em.flush();

        var moved = new Input(floor.getId(), type.getId(), desk.code(), "Updated desk",
                desk.zoneName(), desk.noiseLevel(), null, null, desk.description(),
                desk.posX(), desk.posY(), desk.width(), desk.height(), desk.rotation(), desk.revision());
        var layout = service.floorLayout(owner.getId(), workspace.getId(), floor.getId());
        service.saveBatch(owner.getId(), workspace.getId(), floor.getId(),
                new Batch(layout.floor().revision(), List.of(new BatchItem("desk", desk.id(), null, moved)), null));

        var saved = service.detail(owner.getId(), desk.id());
        assertThat(saved.name()).isEqualTo("Updated desk");
        assertThat(saved.status()).isEqualTo(BookableResourceStatus.ACTIVE);
        assertThatThrownBy(() -> service.status(owner.getId(), saved.id(),
                new Status(BookableResourceStatus.ACTIVE, saved.revision())))
                .isInstanceOf(ConflictException.class)
                .hasMessageContaining("Activation requires an ACTIVE workspace");
    }

    @ParameterizedTest
    @EnumSource(value = BookingStatus.class, names = {
            "PENDING_PAYMENT", "PENDING_APPROVAL", "CONFIRMED", "CHECKED_IN"})
    void maintenanceStillProtectsReservedDesksWhileAllowingOtherDeskMoves(BookingStatus status) {
        var reserved = service.create(owner.getId(), workspace.getId(), input("RESERVED", null));
        var spare = service.create(owner.getId(), workspace.getId(),
                new Input(floor.getId(), type.getId(), "SPARE", "Spare desk", null, null, null, null, null,
                        new BigDecimal("200"), new BigDecimal("20"), new BigDecimal("40"),
                        new BigDecimal("40"), BigDecimal.ZERO, null));
        var now = LocalDateTime.ofInstant(Instant.parse("2026-11-06T00:00:00Z"), ZoneOffset.UTC);
        periodBooking(em.find(BookableResourceModel.class, reserved.id()), status,
                now.plusHours(1), now.plusHours(2), now.plusMinutes(10));
        workspace.setStatus(WorkspaceStatus.MAINTENANCE);
        em.flush();

        var spareMove = new Input(floor.getId(), type.getId(), spare.code(), spare.name(),
                null, null, null, null, null, new BigDecimal("300"), spare.posY(),
                spare.width(), spare.height(), spare.rotation(), spare.revision());
        var layout = service.floorLayout(owner.getId(), workspace.getId(), floor.getId());
        service.saveBatch(owner.getId(), workspace.getId(), floor.getId(), new Batch(
                layout.floor().revision(), List.of(new BatchItem("spare", spare.id(), null, spareMove)), null));
        assertThat(service.detail(owner.getId(), spare.id()).posX()).isEqualByComparingTo("300");

        var reservedMove = new Input(floor.getId(), type.getId(), reserved.code(), reserved.name(),
                reserved.zoneName(), reserved.noiseLevel(), null, null, reserved.description(),
                new BigDecimal("100"), reserved.posY(), reserved.width(), reserved.height(),
                reserved.rotation(), reserved.revision());
        assertThatThrownBy(() -> service.update(owner.getId(), reserved.id(), reservedMove))
                .isInstanceOf(ConflictException.class).hasMessageContaining("live bookings");
        assertThatThrownBy(() -> service.delete(owner.getId(), reserved.id(), reserved.revision()))
                .isInstanceOf(ConflictException.class).hasMessageContaining("booking history");
        assertThat(service.detail(owner.getId(), reserved.id()).posX()).isEqualByComparingTo(reserved.posX());
    }

    @ParameterizedTest
    @EnumSource(value = BookingStatus.class, names = {
            "PENDING_PAYMENT", "PENDING_APPROVAL", "CONFIRMED", "CHECKED_IN"})
    void reservedRoomsProtectTheirSeatsAndFurnishingsDuringMaintenance(BookingStatus status) {
        var room = room();
        var seat = service.create(owner.getId(), workspace.getId(), deskIn(room.id(), "ROOM-SEAT", null));
        var furniture = tableDecoration("Table", "180");
        var layout = service.floorLayout(owner.getId(), workspace.getId(), floor.getId());
        service.saveDecorations(owner.getId(), workspace.getId(), floor.getId(),
                new base.api.feature.resource.dto.FloorDecorations.Save(layout.floor().revision(),
                        layout.width(), layout.height(), List.of(furniture)));
        var now = LocalDateTime.ofInstant(Instant.parse("2026-11-06T00:00:00Z"), ZoneOffset.UTC);
        periodBooking(em.find(BookableResourceModel.class, room.id()), status,
                now.plusHours(1), now.plusHours(2), now.plusMinutes(10));
        workspace.setStatus(WorkspaceStatus.MAINTENANCE);
        em.flush();

        var moved = new Input(floor.getId(), type.getId(), seat.code(), seat.name(), null, null, null, null, null,
                new BigDecimal("130"), seat.posY(), seat.width(), seat.height(), seat.rotation(), seat.revision(), room.id());
        assertThatThrownBy(() -> service.update(owner.getId(), seat.id(), moved))
                .isInstanceOf(ConflictException.class).hasMessageContaining("live bookings");
        assertThatThrownBy(() -> service.delete(owner.getId(), seat.id(), seat.revision()))
                .isInstanceOf(ConflictException.class).hasMessageContaining("live bookings");
        var current = service.floorLayout(owner.getId(), workspace.getId(), floor.getId());
        for (var proposed : List.of(List.<base.api.feature.resource.dto.FloorDecorations.Item>of(),
                List.of(tableDecoration("Moved table", "190")))) {
            assertThatThrownBy(() -> service.saveDecorations(owner.getId(), workspace.getId(), floor.getId(),
                    new base.api.feature.resource.dto.FloorDecorations.Save(current.floor().revision(),
                            current.width(), current.height(), proposed)))
                    .isInstanceOf(ConflictException.class).hasMessageContaining("furnishings");
        }
        service.saveDecorations(owner.getId(), workspace.getId(), floor.getId(),
                new base.api.feature.resource.dto.FloorDecorations.Save(current.floor().revision(),
                        current.width(), current.height(), current.decorations()));
    }

    @Test
    void publicDeskPositionChangesOnlyAfterRepublishingTheFloor() {
        var desk = service.create(owner.getId(), workspace.getId(), input("PUBLISHED-DESK", null));
        desk = statusAfterPublishingFixture(owner.getId(), desk.id(),
                new Status(BookableResourceStatus.ACTIVE, desk.revision()));
        var initial = publicMaps.maps(workspace.getId()).get(0).resources().get(0).posX();
        var layout = service.floorLayout(owner.getId(), workspace.getId(), floor.getId());
        var move = new Input(floor.getId(), type.getId(), desk.code(), desk.name(),
                desk.zoneName(), desk.noiseLevel(), null, null, desk.description(),
                new BigDecimal("100"), desk.posY(), desk.width(), desk.height(), desk.rotation(), desk.revision());
        service.saveBatch(owner.getId(), workspace.getId(), floor.getId(),
                new Batch(layout.floor().revision(), List.of(new BatchItem("desk", desk.id(), null, move)), null));
        assertThat(publicMaps.maps(workspace.getId()).get(0).resources().get(0).posX())
                .isEqualByComparingTo(initial);
        var draft = service.floorLayout(owner.getId(), workspace.getId(), floor.getId());
        publishFloorFixture(owner.getId(), workspace.getId(), floor.getId(),
                new PublishFloor(draft.floor().revision(), draft.width(), draft.height(), true,
                        draft.resources().stream().map(item -> new ResourceRevision(item.id(), item.revision())).toList()));
        assertThat(publicMaps.maps(workspace.getId()).get(0).resources().get(0).posX())
                .isEqualByComparingTo("100");
    }

    @Test
    void resourceBatchCanUpdateDeskBeforeItsParentRoom() {
        var parent = room();
        var child = service.create(owner.getId(), workspace.getId(), deskIn(parent.id(), "BATCH-CHAIR", null));
        parent = service.detail(owner.getId(), parent.id());
        var parentInput = roomPosition(parent, "100", "100", "0");
        var childInput = deskIn(parent.id(), "BATCH-CHAIR", child.revision());
        var layout = service.floorLayout(owner.getId(), workspace.getId(), floor.getId());
        var result = service.saveBatch(owner.getId(), workspace.getId(), floor.getId(),
                new Batch(layout.floor().revision(), java.util.List.of(
                        new BatchItem("child", child.id(), null, childInput),
                        new BatchItem("parent", parent.id(), null, parentInput)), null));
        assertThat(result).hasSize(2);
        assertThat(service.detail(owner.getId(), child.id()).parentRoomId()).isEqualTo(parent.id());
        assertThat(resources.count()).isEqualTo(2);
    }

    @Test
    void resourceBatchResolvesNewRoomLinksAndDoesNotCloneAvailability() {
        var source = room();
        var roomInput = new Input(floor.getId(), source.resourceTypeId(), "ROOM-COPY", "Copied room",
                null, null, null, null, null, new BigDecimal("400"), new BigDecimal("100"),
                new BigDecimal("240"), new BigDecimal("180"), BigDecimal.ZERO, null);
        var deskInput = new Input(floor.getId(), type.getId(), "CHAIR-COPY", "Copied chair",
                null, null, null, null, null, new BigDecimal("420"), new BigDecimal("120"),
                new BigDecimal("40"), new BigDecimal("40"), BigDecimal.ZERO, null);
        String revision = service.floorLayout(owner.getId(), workspace.getId(), floor.getId()).floor().revision();
        var result = service.saveBatch(owner.getId(), workspace.getId(), floor.getId(),
                new Batch(revision, java.util.List.of(
                        new BatchItem("desk", null, "room", deskInput),
                        new BatchItem("room", null, null, roomInput)), null));
        var copiedRoom = result.stream().filter(v -> v.clientId().equals("room")).findFirst().orElseThrow().resource();
        var copiedDesk = result.stream().filter(v -> v.clientId().equals("desk")).findFirst().orElseThrow().resource();
        assertThat(copiedRoom.id()).isNotEqualTo(source.id());
        assertThat(copiedDesk.parentRoomId()).isEqualTo(copiedRoom.id());
        assertThat(copiedDesk.workspaceId()).isEqualTo(workspace.getId());
        assertThat(copiedDesk.status()).isEqualTo(BookableResourceStatus.DRAFT);
        assertThat(copiedRoom.status()).isEqualTo(BookableResourceStatus.DRAFT);
        assertThatThrownBy(() -> service.saveBatch(owner.getId(), workspace.getId(), floor.getId(),
                new Batch(revision, java.util.List.of(new BatchItem("again", null, null, roomInput)), null)))
                .isInstanceOf(ConflictException.class);
    }

    /** Retained fixtures use a measured uniform 50 px/m scale; new production floors use 60 px/m. */
    private void ensureMeasuredFixture(FloorPlanModel candidate) {
        if (candidate.getBuildingFloor() == null) {
            var allocation = allocation(candidate.getFloorNumber());
            candidate.setBuildingFloor(em.find(BuildingFloorModel.class, allocation.buildingFloorId()));
            candidate.setUsageX(allocation.x()); candidate.setUsageY(allocation.y());
            candidate.setUsageWidth(allocation.width()); candidate.setUsageHeight(allocation.height());
        }
        var physical = candidate.getBuildingFloor();
        if (physical.getRealWidthM() == null) {
            physical.setRealWidthM(physical.getCanvasWidth().divide(new BigDecimal("50")));
            physical.setRealLengthM(physical.getCanvasHeight().divide(new BigDecimal("50")));
        }
        em.flush();
    }

    private base.api.feature.resource.dto.ResourceResponses.FloorLayout publishFloorFixture(
            Long actor, Long workspaceId, Long floorId, PublishFloor request) {
        if (!actor.equals(owner.getId())) return service.publishFloor(actor, workspaceId, floorId, request);
        var candidate = em.find(FloorPlanModel.class, floorId);
        boolean fresh = java.util.Objects.equals(request.expectedRevision(), base.api.feature.resource.dto.ResourceResponses.revision(candidate));
        ensureMeasuredFixture(candidate);
        var checked = new PublishFloor(fresh ? base.api.feature.resource.dto.ResourceResponses.revision(candidate) : request.expectedRevision(),
                request.width(), request.height(), request.resourcesConfirmed(), request.resources());
        return service.publishFloor(actor, workspaceId, floorId, checked);
    }

    /** Activation scenarios now publish valid resource placements explicitly before changing status. */
    private base.api.feature.resource.dto.ResourceResponses.Detail statusAfterPublishingFixture(Long actor, Long id, Status request) {
        var resource = em.find(BookableResourceModel.class, id);
        if (actor.equals(owner.getId()) && request.status() == BookableResourceStatus.ACTIVE
                && resource.getFloorPlan().getStatus() == FloorPlanStatus.PUBLISHED
                && java.util.Objects.equals(request.expectedRevision(), base.api.feature.resource.dto.ResourceResponses.revision(resource))) {
            var scene = service.floorLayout(actor, resource.getFloorPlan().getWorkspace().getId(), resource.getFloorPlan().getId());
            publishFloorFixture(actor, workspace.getId(), scene.floor().id(), new PublishFloor(scene.floor().revision(),
                    scene.width(), scene.height(), true, scene.resources().stream().map(r -> new ResourceRevision(r.id(), r.revision())).toList()));
        }
        return service.status(actor, id, request);
    }

    @ParameterizedTest
    @EnumSource(value = FloorPlanStatus.class, names = {"DRAFT", "PUBLISHED"})
    void canvasBatchChecksFinalFurniturePositionsWhenOptionalDeskFieldsAreBlank(FloorPlanStatus status) {
        floor.setStatus(status);
        ensureMeasuredFixture(floor);
        var desk = service.create(owner.getId(), workspace.getId(), new Input(
                floor.getId(), type.getId(), "CANVAS-DESK", "Canvas desk", null, null, null, null,
                null, new BigDecimal("20"), new BigDecimal("100"), new BigDecimal("40"),
                new BigDecimal("40"), BigDecimal.ZERO, null));
        var bounds = ResourceCanvas.read(floor);
        var oldTable = tableDecoration("Table", "200");
        var movedTable = tableDecoration("Table", "400");
        if (status == FloorPlanStatus.DRAFT) {
            floor.setLayoutJson(ResourceCanvas.writeDecorations(floor, bounds, List.of(oldTable), false));
        }
        floor.setDraftLayoutJson(ResourceCanvas.writeDecorations(floor, bounds, List.of(oldTable)));
        em.flush();
        var layout = service.floorLayout(owner.getId(), workspace.getId(), floor.getId());
        var movedDesk = new Input(floor.getId(), type.getId(), desk.code(), desk.name(), "", null,
                null, null, "", new BigDecimal("200"), new BigDecimal("100"),
                desk.width(), desk.height(), BigDecimal.ZERO, desk.revision());

        service.saveBatch(owner.getId(), workspace.getId(), floor.getId(), new Batch(
                layout.floor().revision(), List.of(new BatchItem("desk", desk.id(), null, movedDesk)),
                List.of(movedTable)));

        var saved = service.floorLayout(owner.getId(), workspace.getId(), floor.getId());
        assertThat(saved.resources().get(0).posX()).isEqualByComparingTo("200");
        assertThat(saved.decorations().get(0).posX()).isEqualByComparingTo("400");
        assertThat(service.detail(owner.getId(), desk.id()).description()).isNull();
    }

    @Test
    void resourceBatchRejectsMissingLinksAndOtherOwnersBeforeWriting() {
        ensureMeasuredFixture(floor);
        String revision = service.floorLayout(owner.getId(), workspace.getId(), floor.getId()).floor().revision();
        var request = new Batch(revision, java.util.List.of(new BatchItem("desk", null, "missing", input("NEW", null))), null);
        assertThatThrownBy(() -> service.saveBatch(owner.getId(), workspace.getId(), floor.getId(), request))
                .isInstanceOf(BadRequestException.class);
        assertThat(resources.count()).isZero();
        assertThatThrownBy(() -> service.saveBatch(other.getId(), workspace.getId(), floor.getId(), request))
                .isInstanceOf(NotFoundException.class);
        assertThat(resources.count()).isZero();
    }

    @Test
    void batchCreatesSeparateEmptyLayoutsAndRejectsDuplicatePhysicalFloors() {
        var a = allocation(2); var b = allocation(3);
        var created = buildings.attachBatch(owner.getId(), workspace.getId(),
            new base.api.feature.resource.dto.BuildingRequests.BatchAllocation(java.util.List.of(b, a)));
        assertThat(created).extracting(base.api.feature.resource.dto.ResourceResponses.FloorOption::floorNumber).containsExactly(2, 3);
        assertThat(created).allMatch(f -> f.status() == FloorPlanStatus.DRAFT && f.location() != null);
        assertThat(resources.count()).isZero();
        assertThatThrownBy(() -> buildings.attachBatch(owner.getId(), workspace.getId(),
            new base.api.feature.resource.dto.BuildingRequests.BatchAllocation(java.util.List.of(a, a))))
            .isInstanceOf(BadRequestException.class);
    }

    @Test
    void batchRollsBackEarlierAllocationsWhenALaterFloorFails() {
        var a = allocation(2); var b = allocation(3);
        var invalid = new base.api.feature.resource.dto.BuildingRequests.Allocation(b.buildingFloorId(), new BigDecimal("99999"), b.y(), b.width(), b.height(), "Invalid area", null);
        Long ownerId = owner.getId(), otherId = other.getId(), workspaceId = workspace.getId(), roleId = owner.getRoleEntity().getId();
        org.springframework.test.context.transaction.TestTransaction.flagForCommit();
        org.springframework.test.context.transaction.TestTransaction.end();
        try {
            assertThatThrownBy(() -> buildings.attachBatch(ownerId, workspaceId,
                new base.api.feature.resource.dto.BuildingRequests.BatchAllocation(java.util.List.of(a, invalid))))
                .isInstanceOf(BadRequestException.class);
            org.springframework.test.context.transaction.TestTransaction.start();
            assertThat(em.createQuery("select count(f) from FloorPlanModel f where f.workspace.id=:id", Long.class).setParameter("id", workspaceId).getSingleResult()).isEqualTo(1L);
            assertThat(buildings.catalog(ownerId).stream().flatMap(v -> v.floors().stream()).flatMap(v -> v.occupants().stream())).isEmpty();
        } finally {
            if (org.springframework.test.context.transaction.TestTransaction.isActive()) {
                org.springframework.test.context.transaction.TestTransaction.flagForRollback();
                org.springframework.test.context.transaction.TestTransaction.end();
            }
            new org.springframework.transaction.support.TransactionTemplate(transactionManager).executeWithoutResult(status -> {
                em.createQuery("delete from FloorPlanModel f where f.workspace.id=:id").setParameter("id", workspaceId).executeUpdate();
                em.createQuery("delete from ResourceTypeModel t where t.workspace.id=:id").setParameter("id", workspaceId).executeUpdate();
                em.createQuery("delete from WorkspaceModel w where w.id=:id").setParameter("id", workspaceId).executeUpdate();
                em.createQuery("delete from BuildingFloorModel f where f.building.organizer.id=:id").setParameter("id", ownerId).executeUpdate();
                em.createQuery("delete from BuildingModel b where b.organizer.id=:id").setParameter("id", ownerId).executeUpdate();
                em.createQuery("delete from OrganizerProfileModel p where p.organizer.id in :ids").setParameter("ids", java.util.List.of(ownerId, otherId)).executeUpdate();
                em.createQuery("delete from UserModel u where u.id in :ids").setParameter("ids", java.util.List.of(ownerId, otherId)).executeUpdate();
                em.createQuery("delete from RoleModel r where r.id=:id").setParameter("id", roleId).executeUpdate();
            });
        }
        org.springframework.test.context.transaction.TestTransaction.start();
    }

    @Test
    void sharedPhysicalFloorKeepsWorkspaceResourcesAndBookingHistorySeparate() {
        var chair = service.create(owner.getId(), workspace.getId(), input("SHARED-SEAT", null));
        liveBookingFor(chair.id());
        // Recreate the historical unlinked-layout state before testing explicit mapping.
        floor.setBuildingFloor(null); floor.setUsageX(null); floor.setUsageY(null);
        floor.setUsageWidth(null); floor.setUsageHeight(null); em.flush();
        var area = allocation(1);
        var mapped = buildings.attach(owner.getId(), workspace.getId(), floor.getId(),
            new base.api.feature.resource.dto.BuildingRequests.Allocation(area.buildingFloorId(), area.x(), area.y(), area.width(), area.height(),
                "Retained layout", service.floorLayout(owner.getId(), workspace.getId(), floor.getId()).floor().revision()));
        var secondWorkspace = new WorkspaceModel(); secondWorkspace.setOrganizer(owner); secondWorkspace.setName("Second workspace");
        secondWorkspace.setStatus(WorkspaceStatus.DRAFT); em.persist(secondWorkspace); em.flush();
        // Simulate two allocations created before new links were restricted to whole floors.
        var physical = floor.getBuildingFloor();
        physical.setCanvasWidth(new BigDecimal("2400"));
        physical.setRealWidthM(new BigDecimal("48"));
        var second = new FloorPlanModel();
        second.setWorkspace(secondWorkspace);
        second.setBuildingFloor(physical);
        second.setName("East wing");
        second.setFloorNumber(1);
        second.setStatus(FloorPlanStatus.DRAFT);
        second.setUsageX(new BigDecimal("1200"));
        second.setUsageY(BigDecimal.ZERO);
        second.setUsageWidth(area.width());
        second.setUsageHeight(area.height());
        second.setDraftLayoutJson(ResourceCanvas.write(area.width(), area.height()));
        em.persist(second);
        em.flush();
        assertThat(mapped.location().buildingFloorId()).isEqualTo(second.getBuildingFloor().getId());
        assertThat(mapped.id()).isNotEqualTo(second.getId());
        assertThat(service.floorLayout(owner.getId(), secondWorkspace.getId(), second.getId()).resources()).isEmpty();
        assertThat(service.detail(owner.getId(), chair.id()).workspaceId()).isEqualTo(workspace.getId());
        assertThat(service.detail(owner.getId(), chair.id()).floorPlanId()).isEqualTo(floor.getId());
        assertThat(em.createQuery("select count(b) from BookingModel b where b.resource.id=:id", Long.class).setParameter("id", chair.id()).getSingleResult()).isEqualTo(1L);
        assertThat(buildings.catalog(owner.getId()).get(0).floors().get(0).occupants()).hasSize(2);
        assertThatThrownBy(() -> buildings.deletePhysicalFloor(owner.getId(), area.buildingFloorId(),
            buildings.catalog(owner.getId()).get(0).floors().get(0).revision())).isInstanceOf(ConflictException.class);
    }

    @Test
    void allocationRejectsOverlappingAreasForeignBuildingsAndWrongCanvasSize() {
        var a = allocation(1);
        var before = service.floorLayout(owner.getId(), workspace.getId(), floor.getId()).floor().revision();
        assertThatThrownBy(() -> buildings.attach(other.getId(), workspace.getId(), floor.getId(),
            new base.api.feature.resource.dto.BuildingRequests.Allocation(a.buildingFloorId(), a.x(), a.y(), a.width(), a.height(), "Area", before)))
            .isInstanceOf(NotFoundException.class);
        assertThatThrownBy(() -> buildings.attach(owner.getId(), workspace.getId(), floor.getId(),
            new base.api.feature.resource.dto.BuildingRequests.Allocation(a.buildingFloorId(), a.x(), a.y(), new BigDecimal("800"), a.height(), "Area", before)))
            .isInstanceOf(BadRequestException.class).hasMessageContaining("full physical floor");
        buildings.attach(owner.getId(), workspace.getId(), floor.getId(),
            new base.api.feature.resource.dto.BuildingRequests.Allocation(a.buildingFloorId(), a.x(), a.y(), a.width(), a.height(), "Area", before));
        var w = new WorkspaceModel(); w.setOrganizer(owner); w.setName("Neighbor"); w.setStatus(WorkspaceStatus.DRAFT); em.persist(w); em.flush();
        assertThatThrownBy(() -> buildings.attach(owner.getId(), w.getId(), null, a)).isInstanceOf(ConflictException.class);
        assertThatThrownBy(() -> buildings.attach(owner.getId(), w.getId(), null,
            new base.api.feature.resource.dto.BuildingRequests.Allocation(a.buildingFloorId(), new BigDecimal("2399"), a.y(), a.width(), a.height(), "Outside", null)))
            .isInstanceOf(BadRequestException.class);
    }

    @Test
    void physicalFloorNumbersBelongToBuildingsAndLinkedDimensionsCannotDrift() {
        var a = allocation(1);
        var b = buildings.catalog(owner.getId()).get(0);
        assertThatThrownBy(() -> buildings.createPhysicalFloor(owner.getId(), b.id(),
            new base.api.feature.resource.dto.BuildingRequests.PhysicalFloor("Duplicate", 1, new BigDecimal("1200"), new BigDecimal("800"), null)))
            .isInstanceOf(ConflictException.class);
        var otherBuilding = buildings.createBuilding(owner.getId(), new base.api.feature.resource.dto.BuildingRequests.Building("Another building", "Different address", null));
        assertThat(buildings.createPhysicalFloor(owner.getId(), otherBuilding,
            new base.api.feature.resource.dto.BuildingRequests.PhysicalFloor("Floor 1", 1, new BigDecimal("1200"), new BigDecimal("800"), null))).isPositive();
        buildings.attach(owner.getId(), workspace.getId(), floor.getId(),
            new base.api.feature.resource.dto.BuildingRequests.Allocation(a.buildingFloorId(), a.x(), a.y(), a.width(), a.height(), "Area",
                service.floorLayout(owner.getId(), workspace.getId(), floor.getId()).floor().revision()));
        assertThatThrownBy(() -> ResourceCanvas.writeDecorations(floor, new ResourceCanvas.Bounds(new BigDecimal("1300"), new BigDecimal("800")), java.util.List.of()))
            .isInstanceOf(ConflictException.class);
        assertThatThrownBy(() -> buildings.updatePhysicalFloor(owner.getId(), a.buildingFloorId(),
            new base.api.feature.resource.dto.BuildingRequests.PhysicalFloor("Floor 1", 2, new BigDecimal("2400"), new BigDecimal("800"),
                buildings.catalog(owner.getId()).get(0).floors().get(0).revision())))
            .isInstanceOf(ConflictException.class);
    }

    @Test
    void publishedFloorRenamePreservesGeometryAndRejectsStaleOrForeignUpdates() {
        var resource = service.create(owner.getId(), workspace.getId(), input("RENAME-SEAT", null));
        var original = floor.getLayoutJson();
        var revision =
                service.floorLayout(owner.getId(), workspace.getId(), floor.getId())
                        .floor()
                        .revision();
        var renamed =
                service.renameFloor(
                        owner.getId(),
                        workspace.getId(),
                        floor.getId(),
                        new FloorManagement.Rename("Renamed floor", revision));
        assertThat(renamed.status()).isEqualTo(FloorPlanStatus.PUBLISHED);
        assertThat(renamed.floorNumber()).isEqualTo(1);
        assertThat(floor.getLayoutJson()).isEqualTo(original);
        assertThat(service.detail(owner.getId(), resource.id()).posX()).isEqualByComparingTo("10");
        assertThatThrownBy(
                        () ->
                                service.renameFloor(
                                        other.getId(),
                                        workspace.getId(),
                                        floor.getId(),
                                        new FloorManagement.Rename("Foreign", renamed.revision())))
                .isInstanceOf(NotFoundException.class);
        assertThatThrownBy(
                        () ->
                                service.renameFloor(
                                        owner.getId(),
                                        workspace.getId(),
                                        floor.getId(),
                                        new FloorManagement.Rename("Stale", "old")))
                .isInstanceOf(ConflictException.class);
    }

    @Test
    void copyingFloorRemapsRoomLinksAndFurnitureWithoutCopyingBookingsOrBlocks() {
        var room = room();
        var desk =
                service.create(
                        owner.getId(), workspace.getId(), deskIn(room.id(), "COPY-SEAT", null));
        var table = tableDecoration("Table", "180");
        floor.setDraftLayoutJson(
                ResourceCanvas.writeDecorations(
                        floor, ResourceCanvas.read(floor), java.util.List.of(table)));
        liveBookingFor(desk.id());
        calendarBlock(
                em.find(BookableResourceModel.class, desk.id()), ResourceBlockType.MAINTENANCE);
        em.flush();
        var source = service.floorLayout(owner.getId(), workspace.getId(), floor.getId());
        var copied =
                service.copyFloor(
                        owner.getId(),
                        workspace.getId(),
                        floor.getId(),
                        new FloorManagement.Copy("Copy", 2, source.floor().revision(), allocation(2)));
        assertThat(copied.status()).isEqualTo(FloorPlanStatus.DRAFT);
        var clone = service.floorLayout(owner.getId(), workspace.getId(), copied.id());
        assertThat(clone.resources())
                .hasSize(2)
                .allMatch(item -> item.status() == BookableResourceStatus.DRAFT);
        var newRoom =
                clone.resources().stream()
                        .filter(item -> item.category() == ResourceCategory.ROOM)
                        .findFirst()
                        .orElseThrow();
        var newDesk =
                clone.resources().stream()
                        .filter(item -> item.category() == ResourceCategory.DESK)
                        .findFirst()
                        .orElseThrow();
        assertThat(newRoom.id()).isNotEqualTo(room.id());
        assertThat(newDesk.parentRoomId()).isEqualTo(newRoom.id());
        assertThat(newDesk.id()).isNotEqualTo(desk.id());
        assertThat(newDesk.posX()).isEqualByComparingTo(desk.posX());
        assertThat(clone.decorations().get(0).id()).isNotEqualTo(table.id());
        assertThat(clone.decorations().get(0).width()).isEqualByComparingTo(table.width());
        assertThat(
                        em.createQuery(
                                        "select count(b) from BookingModel b where"
                                            + " b.resource.floorPlan.id=:floor",
                                        Long.class)
                                .setParameter("floor", copied.id())
                                .getSingleResult())
                .isZero();
        assertThat(
                        em.createQuery(
                                        "select count(b) from ResourceBlockedSlotModel b where"
                                            + " b.resource.floorPlan.id=:floor",
                                        Long.class)
                                .setParameter("floor", copied.id())
                                .getSingleResult())
                .isZero();
        assertThat(floor.getStatus()).isEqualTo(FloorPlanStatus.PUBLISHED);
        assertThatThrownBy(
                        () ->
                                service.copyFloor(
                                        owner.getId(),
                                        workspace.getId(),
                                        floor.getId(),
                                        new FloorManagement.Copy(
                                                "Duplicate", 2, source.floor().revision(), allocation(2))))
                .isInstanceOf(ConflictException.class);
    }

    @Test
    void floorDeletionRequiresOwnershipRevisionAndAnEntirelyEmptyFloor() {
        var blank = service.createFloor(owner.getId(), workspace.getId(), new Floor("Empty", 2, allocation(2)));
        assertThatThrownBy(
                        () ->
                                service.deleteFloor(
                                        other.getId(),
                                        workspace.getId(),
                                        blank.id(),
                                        blank.revision()))
                .isInstanceOf(NotFoundException.class);
        assertThatThrownBy(
                        () ->
                                service.deleteFloor(
                                        owner.getId(), workspace.getId(), blank.id(), "stale"))
                .isInstanceOf(ConflictException.class);
        assertThatThrownBy(() -> service.deleteFloor(owner.getId(), workspace.getId(), blank.id(), blank.revision()))
                .isInstanceOf(ConflictException.class).hasMessageContaining("Pause this workspace");
        workspace.setStatus(WorkspaceStatus.PENDING); em.flush();
        service.deleteFloor(owner.getId(), workspace.getId(), blank.id(), blank.revision());
        assertThat(em.find(FloorPlanModel.class, blank.id())).isNull();
        var resource = service.create(owner.getId(), workspace.getId(), input("RETAINED", null));
        em.find(BookableResourceModel.class, resource.id())
                .setStatus(BookableResourceStatus.ARCHIVED);
        em.flush();
        var revision =
                service.floorLayout(owner.getId(), workspace.getId(), floor.getId())
                        .floor()
                        .revision();
        assertThatThrownBy(
                        () ->
                                service.deleteFloor(
                                        owner.getId(), workspace.getId(), floor.getId(), revision))
                .isInstanceOf(ConflictException.class)
                .hasMessageContaining("resources");
    }

    @Test
    void deletionPreservesPublishedAndDraftFurnitureAndUnknownLayoutMetadata() {
        assertThat(
                        ResourceCanvas.simpleLayout(
                                ResourceCanvas.write(new BigDecimal("1200"), new BigDecimal("800")),
                                true))
                .isTrue();
        assertThat(ResourceCanvas.simpleLayout("{\"schema\":\"other-editor\",\"walls\":[1]}", true))
                .isFalse();
        floor.setDraftLayoutJson(
                ResourceCanvas.writeDecorations(
                        floor,
                        ResourceCanvas.read(floor),
                        java.util.List.of(tableDecoration("Table", "180"))));
        em.flush();
        var revision =
                service.floorLayout(owner.getId(), workspace.getId(), floor.getId())
                        .floor()
                        .revision();
        assertThatThrownBy(
                        () ->
                                service.deleteFloor(
                                        owner.getId(), workspace.getId(), floor.getId(), revision))
                .isInstanceOf(ConflictException.class)
                .hasMessageContaining("layout data");
    }

    BookingModel periodBooking(
            BookableResourceModel resource,
            BookingStatus status,
            LocalDateTime start,
            LocalDateTime end,
            LocalDateTime expiry) {
        var booking = new BookingModel();
        booking.setBookingCode("PERIOD-" + java.util.UUID.randomUUID().toString().substring(0, 12));
        booking.setResource(resource);
        booking.setWorkspace(workspace);
        booking.setCustomer(other);
        booking.setStatus(status);
        booking.setStartTime(start);
        booking.setEndTime(end);
        booking.setHoldExpiresAt(expiry);
        booking.setPriceType(PriceType.HOURLY);
        booking.setBaseAmount(new BigDecimal("50000"));
        booking.setFinalPrice(new BigDecimal("50000"));
        em.persist(booking);
        return booking;
    }

    void calendarBlock(BookableResourceModel resource, ResourceBlockType blockType) {
        var block = new ResourceBlockedSlotModel();
        block.setResource(resource);
        block.setCreatedBy(owner);
        block.setStartTime(LocalDateTime.of(2026, 11, 7, 1, 0));
        block.setEndTime(block.getStartTime().plusHours(1));
        block.setBlockType(blockType);
        block.setReason("Maintenance wording does not determine classification");
        em.persist(block);
    }

    @Test
    void availabilityUsesUtcHalfOpenIntervalsExpiringHoldsAndTypedMaintenance() {
        var start = LocalDateTime.of(2026, 11, 7, 1, 0);
        var end = start.plusHours(1);
        var rows = new java.util.ArrayList<BookableResourceModel>();
        for (int i = 0; i < 7; i++) {
            var row = new BookableResourceModel();
            row.setFloorPlan(floor);
            row.setResourceType(type);
            row.setLabel("STATE-" + i);
            row.setPosX(BigDecimal.valueOf(10 + i * 80));
            row.setPosY(new BigDecimal("20"));
            row.setWidth(new BigDecimal("40"));
            row.setHeight(new BigDecimal("40"));
            row.setStatus(BookableResourceStatus.ACTIVE);
            em.persist(row);
            rows.add(row);
        }
        periodBooking(rows.get(0), BookingStatus.CONFIRMED, start, end, null);
        periodBooking(
                rows.get(1),
                BookingStatus.PENDING_PAYMENT,
                start,
                end,
                LocalDateTime.of(2026, 11, 6, 0, 10));
        periodBooking(
                rows.get(2),
                BookingStatus.PENDING_PAYMENT,
                start,
                end,
                LocalDateTime.of(2026, 11, 5, 23, 59));
        periodBooking(rows.get(2), BookingStatus.CONFIRMED, start.minusHours(1), start, null);
        calendarBlock(rows.get(3), ResourceBlockType.MAINTENANCE);
        rows.get(4).setStatus(BookableResourceStatus.DISABLED);
        calendarBlock(rows.get(5), ResourceBlockType.BLOCKED);
        periodBooking(rows.get(6), BookingStatus.CANCELLED, start, end, null);
        em.flush();
        var snapshot =
                service.availability(
                        owner.getId(),
                        workspace.getId(),
                        floor.getId(),
                        OffsetDateTime.parse("2026-11-07T08:00:00+07:00"),
                        OffsetDateTime.parse("2026-11-07T09:00:00+07:00"));
        assertThat(snapshot.from().getHour()).isEqualTo(1);
        assertThat(snapshot.resources())
                .extracting(item -> item.state())
                .containsExactly(
                        FloorManagement.AvailabilityState.BOOKED,
                        FloorManagement.AvailabilityState.LOCKED,
                        FloorManagement.AvailabilityState.AVAILABLE,
                        FloorManagement.AvailabilityState.MAINTENANCE,
                        FloorManagement.AvailabilityState.DISABLED,
                        FloorManagement.AvailabilityState.LOCKED,
                        FloorManagement.AvailabilityState.AVAILABLE);
        assertThat(
                        em.find(
                                        BookingModel.class,
                                        em.createQuery(
                                                        "select b.id from BookingModel b where"
                                                            + " b.resource.id=:id",
                                                        Long.class)
                                                .setParameter("id", rows.get(1).getId())
                                                .getSingleResult())
                                .getStatus())
                .isEqualTo(BookingStatus.PENDING_PAYMENT);
        assertThatThrownBy(
                        () ->
                                service.availability(
                                        other.getId(),
                                        workspace.getId(),
                                        floor.getId(),
                                        snapshot.from(),
                                        snapshot.to()))
                .isInstanceOf(NotFoundException.class);
        assertThatThrownBy(
                        () ->
                                service.availability(
                                        owner.getId(),
                                        workspace.getId(),
                                        floor.getId(),
                                        snapshot.to(),
                                        snapshot.from()))
                .isInstanceOf(BadRequestException.class);
    }

    @Test
    void roomAndDeskCalendarSignalsPropagateWithoutChangingOperationalStatuses() {
        var room = room();
        var desk =
                service.create(
                        owner.getId(), workspace.getId(), deskIn(room.id(), "TIME-DESK", null));
        var start = LocalDateTime.of(2026, 11, 7, 1, 0);
        var end = start.plusHours(1);
        var booking =
                periodBooking(
                        em.find(BookableResourceModel.class, room.id()),
                        BookingStatus.CONFIRMED,
                        start,
                        end,
                        null);
        em.flush();
        var from = start.atOffset(ZoneOffset.UTC);
        var to = end.atOffset(ZoneOffset.UTC);
        assertThat(
                        service.availability(
                                        owner.getId(), workspace.getId(), floor.getId(), from, to)
                                .resources())
                .allMatch(item -> item.state() == FloorManagement.AvailabilityState.BOOKED);
        booking.setStatus(BookingStatus.CANCELLED);
        calendarBlock(
                em.find(BookableResourceModel.class, desk.id()), ResourceBlockType.MAINTENANCE);
        em.flush();
        assertThat(
                        service.availability(
                                        owner.getId(), workspace.getId(), floor.getId(), from, to)
                                .resources())
                .extracting(FloorManagement.AvailabilityItem::id, FloorManagement.AvailabilityItem::state)
                .containsExactlyInAnyOrder(
                        tuple(room.id(), FloorManagement.AvailabilityState.DISABLED),
                        tuple(desk.id(), FloorManagement.AvailabilityState.MAINTENANCE));
        assertThat(service.detail(owner.getId(), desk.id()).status())
                .isEqualTo(BookableResourceStatus.DRAFT);
    }

    @Test
    void activeMaintenanceRejectsManualActivationWithoutChangingBaseStatus() {
        var room = room();
        var slot = new ResourceBlockedSlotModel();
        slot.setResource(em.find(BookableResourceModel.class, room.id()));
        slot.setCreatedBy(owner);
        slot.setBlockType(ResourceBlockType.MAINTENANCE);
        slot.setStartTime(LocalDateTime.now().minusHours(1));
        slot.setEndTime(LocalDateTime.now().plusHours(1));
        em.persist(slot);
        em.flush();
        assertThatThrownBy(() -> service.status(owner.getId(), room.id(),
                new Status(BookableResourceStatus.ACTIVE, room.revision())))
                .isInstanceOf(ConflictException.class).hasMessageContaining("Đang bảo trì");
        assertThat(service.detail(owner.getId(), room.id()).status()).isEqualTo(BookableResourceStatus.DRAFT);
    }

    @TestConfiguration
    static class TestClock {
        @Bean
        base.api.feature.resource.service.ResourceTypePhotos resourceTypePhotos() {
            return org.mockito.Mockito.mock(base.api.feature.resource.service.ResourceTypePhotos.class);
        }

        @Bean
        Clock organizerApplicationClock() {
            return Clock.fixed(Instant.parse("2026-11-06T00:00:00Z"), ZoneOffset.UTC);
        }
    }

    @Autowired EntityManager em;
    @Autowired OrganizerResourceService service;
    @Autowired base.api.feature.resource.service.BuildingService buildings;
    @Autowired IBookableResourceRepository resources;
    @Autowired base.api.feature.resource.service.PublicFloorMapService publicMaps;
    @Autowired org.springframework.transaction.PlatformTransactionManager transactionManager;
    UserModel owner, other;
    WorkspaceModel workspace;
    FloorPlanModel floor;
    ResourceTypeModel type;

    @BeforeEach
    void seedOnlyInMemory() {
        String databaseUrl =
                em.unwrap(org.hibernate.Session.class)
                        .doReturningWork(connection -> connection.getMetaData().getURL());
        assertThat(databaseUrl).startsWith("jdbc:h2:mem:");
        var role = new RoleModel("ORGANIZER", null);
        em.persist(role);
        owner = account("owner", role);
        other = account("other", role);
        var otherProfile = new OrganizerProfileModel();
        otherProfile.setOrganizer(other);
        otherProfile.setStatus(OrganizerProfileStatus.APPROVED);
        em.persist(otherProfile);
        var profile = new OrganizerProfileModel();
        profile.setOrganizer(owner);
        profile.setStatus(OrganizerProfileStatus.APPROVED);
        em.persist(profile);
        workspace = new WorkspaceModel();
        workspace.setOrganizer(owner);
        workspace.setName("Example workspace");
        workspace.setStatus(WorkspaceStatus.ACTIVE);
        em.persist(workspace);
        floor = new FloorPlanModel();
        floor.setWorkspace(workspace);
        floor.setName("Ground floor");
        floor.setFloorNumber(1);
        floor.setStatus(FloorPlanStatus.PUBLISHED);
        floor.setLayoutJson(
                base.api.feature.resource.service.ResourceCanvas.write(
                        new BigDecimal("1200"), new BigDecimal("800")));
        em.persist(floor);
        type = new ResourceTypeModel();
        type.setWorkspace(workspace);
        type.setName("Desk VND");
        type.setCategory(ResourceCategory.DESK);
        type.setUsageKind(base.api.shared.enums.ResourceUsageKind.WORK_SEAT);
        type.setStandardWidthM(new BigDecimal("0.8"));
        type.setStandardLengthM(new BigDecimal("0.8"));
        type.setCurrency(ResourceCurrency.VND);
        type.setPricePerHour(new BigDecimal("50000.00"));
        em.persist(type);
        em.flush();
    }


    base.api.feature.resource.dto.BuildingRequests.Allocation allocation(int number) {
        var catalog = buildings.catalog(owner.getId());
        Long buildingId = catalog.isEmpty() ? buildings.createBuilding(owner.getId(),
            new base.api.feature.resource.dto.BuildingRequests.Building("Test building", "Test address", null,
                    new BigDecimal("16.05"), new BigDecimal("108.24"), null, "Đà Nẵng", "Ngũ Hành Sơn")) : catalog.get(0).id();
        var existing = buildings.catalog(owner.getId()).get(0).floors().stream().filter(f -> f.floorNumber() == number).findFirst();
        Long physicalId = existing.isPresent() ? existing.get().id() : buildings.createPhysicalFloor(owner.getId(), buildingId,
            new base.api.feature.resource.dto.BuildingRequests.PhysicalFloor("Floor " + number, number,
                new BigDecimal("1200"), new BigDecimal("800"), null));
        var measured = em.find(base.api.shared.entity.resource.BuildingFloorModel.class, physicalId);
        measured.setRealWidthM(measured.getCanvasWidth().divide(new BigDecimal("50")));
        measured.setRealLengthM(measured.getCanvasHeight().divide(new BigDecimal("50")));
        em.flush();
        return new base.api.feature.resource.dto.BuildingRequests.Allocation(physicalId, BigDecimal.ZERO, BigDecimal.ZERO,
            measured.getCanvasWidth(), measured.getCanvasHeight(), "Floor layout", null);
    }

    UserModel account(String name, RoleModel role) {
        var user = new UserModel();
        user.setUserName(name);
        user.setEmail(name + "@example.test");
        user.setPassword("test-only");
        user.setRoleEntity(role);
        user.setVerified(true);
        em.persist(user);
        return user;
    }

    Input input(String code, String revision) {
        ensureMeasuredFixture(floor);
        return new Input(
                floor.getId(),
                type.getId(),
                code,
                "Window desk",
                "Quiet zone",
                NoiseLevel.QUIET,
                null,
                null,
                "Near the window",
                new BigDecimal("10"),
                new BigDecimal("20"),
                new BigDecimal("40"),
                new BigDecimal("40"),
                BigDecimal.ZERO,
                revision);
    }

    @ParameterizedTest
    @EnumSource(
            value = WorkspaceStatus.class,
            names = {"DRAFT", "ACTIVE", "INACTIVE"})
    void configurableWorkspacesAllowDraftPreparationButOnlyActiveCanEnable(WorkspaceStatus status) {
        workspace.setStatus(status);
        em.flush();
        var newFloor =
                service.createFloor(owner.getId(), workspace.getId(), new Floor("Test floor", 2, allocation(2)));
        var layout = service.floorLayout(owner.getId(), workspace.getId(), newFloor.id());
        var published =
                publishFloorFixture(
                        owner.getId(),
                        workspace.getId(),
                        newFloor.id(),
                        new PublishFloor(
                                layout.floor().revision(),
                                new BigDecimal("1200"),
                                new BigDecimal("800"),
                                true,
                                java.util.List.of()));
        assertThat(published.floor().status()).isEqualTo(FloorPlanStatus.PUBLISHED);
        var created = service.create(owner.getId(), workspace.getId(), input("STATE-01", null));
        assertThat(created.status()).isEqualTo(BookableResourceStatus.DRAFT);
        if (status == WorkspaceStatus.ACTIVE) {
            assertThat(
                            statusAfterPublishingFixture(
                                            owner.getId(),
                                            created.id(),
                                            new Status(
                                                    BookableResourceStatus.ACTIVE,
                                                    created.revision()))
                                    .status())
                    .isEqualTo(BookableResourceStatus.ACTIVE);
        } else {
            assertThatThrownBy(
                            () ->
                                    statusAfterPublishingFixture(
                                            owner.getId(),
                                            created.id(),
                                            new Status(
                                                    BookableResourceStatus.ACTIVE,
                                                    created.revision())))
                    .isInstanceOf(ConflictException.class);
        }
    }

    @ParameterizedTest
    @EnumSource(
            value = WorkspaceStatus.class,
            names = {"SUSPENDED", "ARCHIVED"})
    void readOnlyWorkspaceStatesRejectAllConfigurationWrites(WorkspaceStatus status) {
        var created = service.create(owner.getId(), workspace.getId(), input("LOCKED-01", null));
        var newFloor =
                service.createFloor(owner.getId(), workspace.getId(), new Floor("Test floor", 2, allocation(2)));
        var layout = service.floorLayout(owner.getId(), workspace.getId(), newFloor.id());
        var typeRequest =
                new Type(
                        "Desk configuration",
                        ResourceCategory.DESK,
                        ResourceCurrency.VND,
                        1,
                        new BigDecimal("50000"),
                        null,
                        null,
                        base.api.feature.resource.dto.ResourceResponses.revision(type));
        workspace.setStatus(status);
        em.flush();
        assertThat(service.options(owner.getId(), workspace.getId()).workspaceStatus())
                .isEqualTo(status);
        assertThat(service.detail(owner.getId(), created.id()).id()).isEqualTo(created.id());
        assertThat(
                        service.floorLayout(owner.getId(), workspace.getId(), newFloor.id())
                                .floor()
                                .id())
                .isEqualTo(newFloor.id());
        assertThatThrownBy(
                        () ->
                                service.create(
                                        owner.getId(), workspace.getId(), input("LOCKED-02", null)))
                .isInstanceOf(ConflictException.class);
        assertThatThrownBy(
                        () ->
                                service.update(
                                        owner.getId(),
                                        created.id(),
                                        input("LOCKED-01", created.revision())))
                .isInstanceOf(ConflictException.class);
        assertThatThrownBy(
                        () ->
                                statusAfterPublishingFixture(
                                        owner.getId(),
                                        created.id(),
                                        new Status(
                                                BookableResourceStatus.DISABLED,
                                                created.revision())))
                .isInstanceOf(ConflictException.class);
        assertThatThrownBy(() -> service.delete(owner.getId(), created.id(), created.revision()))
                .isInstanceOf(ConflictException.class);
        assertThatThrownBy(
                        () ->
                                service.createFloor(
                                        owner.getId(),
                                        workspace.getId(),
                                        new Floor("Blocked floor", 3)))
                .isInstanceOf(ConflictException.class);
        assertThatThrownBy(
                        () ->
                                service.updateFloor(
                                        owner.getId(),
                                        workspace.getId(),
                                        newFloor.id(),
                                        new Floor("Blocked rename", 2),
                                        newFloor.revision()))
                .isInstanceOf(ConflictException.class);
        assertThatThrownBy(() -> service.createType(owner.getId(), workspace.getId(), typeRequest))
                .isInstanceOf(ConflictException.class);
        assertThatThrownBy(
                        () ->
                                service.updateType(
                                        owner.getId(),
                                        workspace.getId(),
                                        type.getId(),
                                        typeRequest))
                .isInstanceOf(ConflictException.class);
        assertThatThrownBy(
                        () ->
                                publishFloorFixture(
                                        owner.getId(),
                                        workspace.getId(),
                                        newFloor.id(),
                                        new PublishFloor(
                                                layout.floor().revision(),
                                                new BigDecimal("800"),
                                                new BigDecimal("600"),
                                                true,
                                                java.util.List.of())))
                .isInstanceOf(ConflictException.class);
        assertThat(resources.findById(created.id())).isPresent();
        assertThat(
                        service.floorLayout(owner.getId(), workspace.getId(), newFloor.id())
                                .floor()
                                .status())
                .isEqualTo(FloorPlanStatus.DRAFT);
    }

    @Test
    void createsDraftPersistsSeparateCodeNameAndCurrencyThenEnablesAndDisables() {
        var resource = service.create(owner.getId(), workspace.getId(), input("a-01", null));
        assertThat(resource.code()).isEqualTo("A-01");
        assertThat(resource.name()).isEqualTo("Window desk");
        assertThat(resource.status()).isEqualTo(BookableResourceStatus.DRAFT);
        assertThat(resource.effectivePricePerHour()).isEqualByComparingTo("50000");
        assertThat(resource.currency()).isEqualTo(ResourceCurrency.VND);
        var active =
                statusAfterPublishingFixture(
                        owner.getId(),
                        resource.id(),
                        new Status(BookableResourceStatus.ACTIVE, resource.revision()));
        assertThat(active.status()).isEqualTo(BookableResourceStatus.ACTIVE);
        assertThatThrownBy(
                        () ->
                                statusAfterPublishingFixture(
                                        owner.getId(),
                                        resource.id(),
                                        new Status(
                                                BookableResourceStatus.DISABLED,
                                                resource.revision())))
                .isInstanceOf(ConflictException.class);
        assertThat(
                        statusAfterPublishingFixture(
                                        owner.getId(),
                                        resource.id(),
                                        new Status(
                                                BookableResourceStatus.DISABLED, active.revision()))
                                .status())
                .isEqualTo(BookableResourceStatus.DISABLED);
    }

    @Test
    void duplicateCodeOwnershipAndUnpublishedFloorsCannotBypassRules() {
        var resource = service.create(owner.getId(), workspace.getId(), input("A-02", null));
        assertThatThrownBy(
                        () -> service.create(owner.getId(), workspace.getId(), input("a-02", null)))
                .isInstanceOf(ConflictException.class);
        assertThatThrownBy(() -> service.detail(other.getId(), resource.id()))
                .isInstanceOf(NotFoundException.class);
        floor.setStatus(FloorPlanStatus.DRAFT);
        em.flush();
        assertThatThrownBy(
                        () ->
                                statusAfterPublishingFixture(
                                        owner.getId(),
                                        resource.id(),
                                        new Status(
                                                BookableResourceStatus.ACTIVE,
                                                resource.revision())))
                .isInstanceOf(ConflictException.class);
    }

    @Test
    void bookingHistoryBlocksDeletionAndLiveBookingBlocksStructuralChangesButNotDisable() {
        var resource = service.create(owner.getId(), workspace.getId(), input("A-03", null));
        var booking = new BookingModel();
        booking.setBookingCode("TEST-BOOKING");
        booking.setCustomer(other);
        booking.setResource(em.find(BookableResourceModel.class, resource.id()));
        booking.setWorkspace(workspace);
        booking.setStartTime(LocalDateTime.of(2026, 11, 7, 1, 0));
        booking.setEndTime(booking.getStartTime().plusHours(1));
        booking.setPriceType(PriceType.HOURLY);
        booking.setBaseAmount(new BigDecimal("50000"));
        booking.setFinalPrice(new BigDecimal("50000"));
        booking.setStatus(BookingStatus.CONFIRMED);
        em.persist(booking);
        em.flush();
        assertThatThrownBy(() -> service.delete(owner.getId(), resource.id(), resource.revision()))
                .isInstanceOf(ConflictException.class);
        var changed =
                new Input(
                        floor.getId(),
                        type.getId(),
                        "A-03",
                        "Window desk",
                        null,
                        null,
                        null,
                        null,
                        null,
                        new BigDecimal("11"),
                        new BigDecimal("20"),
                        null,
                        null,
                        BigDecimal.ZERO,
                        resource.revision());
        assertThatThrownBy(() -> service.update(owner.getId(), resource.id(), changed))
                .isInstanceOf(ConflictException.class);
        assertThat(
                        statusAfterPublishingFixture(
                                        owner.getId(),
                                        resource.id(),
                                        new Status(
                                                BookableResourceStatus.DISABLED,
                                                resource.revision()))
                                .status())
                .isEqualTo(BookableResourceStatus.DISABLED);
        em.refresh(booking);
        assertThat(booking.getStatus()).isEqualTo(BookingStatus.CONFIRMED);
        assertThat(booking.getFinalPrice()).isEqualByComparingTo("50000");
        booking.setStatus(BookingStatus.CANCELLED);
        em.flush();
        assertThatThrownBy(
                        () ->
                                service.delete(
                                        owner.getId(),
                                        resource.id(),
                                        service.detail(owner.getId(), resource.id()).revision()))
                .isInstanceOf(ConflictException.class);
    }

    @Test
    void unusedResourceCanBeDeletedAndDifferentWorkspaceTypeIsRejected() {
        var resource = service.create(owner.getId(), workspace.getId(), input("A-04", null));
        service.delete(owner.getId(), resource.id(), resource.revision());
        assertThat(resources.findById(resource.id())).isEmpty();
        var foreign = new WorkspaceModel();
        foreign.setOrganizer(other);
        foreign.setName("Foreign");
        em.persist(foreign);
        type.setWorkspace(foreign);
        em.flush();
        assertThatThrownBy(
                        () -> service.create(owner.getId(), workspace.getId(), input("A-05", null)))
                .isInstanceOf(BadRequestException.class);
    }

    @Test
    void setupAndCurrencyAreRealAndLegacyCurrencyIsNotGuessed() {
        var newFloor =
                service.createFloor(owner.getId(), workspace.getId(), new Floor("Upper floor", 2, allocation(2)));
        assertThat(newFloor.status()).isEqualTo(FloorPlanStatus.DRAFT);
        var usd =
                service.createType(
                        owner.getId(),
                        workspace.getId(),
                        new Type(
                                "Room USD",
                                ResourceCategory.ROOM,
                                ResourceCurrency.USD,
                                6,
                                new BigDecimal("12.50"),
                                null,
                                null,
                                null, false, ResourceUsageKind.MEETING_ROOM, new BigDecimal("5"), new BigDecimal("4")));
        assertThat(usd.currency()).isEqualTo(ResourceCurrency.USD);
        assertThatThrownBy(
                        () ->
                                service.updateType(
                                        owner.getId(),
                                        workspace.getId(),
                                        usd.id(),
                                        new Type(
                                                "Room USD",
                                                ResourceCategory.ROOM,
                                                ResourceCurrency.VND,
                                                6,
                                                new BigDecimal("12.50"),
                                                null,
                                                null,
                                                usd.revision())))
                .isInstanceOf(ConflictException.class);
        type.setCurrency(null);
        em.flush();
        assertThatThrownBy(
                        () -> service.create(owner.getId(), workspace.getId(), input("A-06", null)))
                .isInstanceOf(ConflictException.class);
    }

    @Test
    void publishingValidatesBoundsAndSnapshotsThenAllowsSeparateActivation() {
        var createdFloor =
                service.createFloor(owner.getId(), workspace.getId(), new Floor("New canvas", 3, allocation(3)));
        var placed =
                service.create(
                        owner.getId(),
                        workspace.getId(),
                        new Input(
                                createdFloor.id(),
                                type.getId(),
                                "N-01",
                                "New desk",
                                null,
                                null,
                                null,
                                null,
                                null,
                                new BigDecimal("100"),
                                new BigDecimal("10"),
                                new BigDecimal("40"),
                                new BigDecimal("40"),
                                BigDecimal.ZERO,
                                null));
        var snapshot = java.util.List.of(new ResourceRevision(placed.id(), placed.revision()));
        assertThatThrownBy(
                        () ->
                                publishFloorFixture(
                                        owner.getId(),
                                        workspace.getId(),
                                        createdFloor.id(),
                                        new PublishFloor(
                                                createdFloor.revision(),
                                                new BigDecimal("100"),
                                                new BigDecimal("100"),
                                                true,
                                                snapshot)))
                .isInstanceOf(ConflictException.class);
        assertThatThrownBy(
                        () ->
                                publishFloorFixture(
                                        owner.getId(),
                                        workspace.getId(),
                                        createdFloor.id(),
                                        new PublishFloor(
                                                createdFloor.revision(),
                                                new BigDecimal("1200"),
                                                new BigDecimal("800"),
                                                true,
                                                java.util.List.of())))
                .isInstanceOf(ConflictException.class);
        var published =
                publishFloorFixture(
                        owner.getId(),
                        workspace.getId(),
                        createdFloor.id(),
                        new PublishFloor(
                                createdFloor.revision(),
                                new BigDecimal("1200"),
                                new BigDecimal("800"),
                                true,
                                snapshot));
        assertThat(published.floor().status()).isEqualTo(FloorPlanStatus.PUBLISHED);
        assertThat(service.detail(owner.getId(), placed.id()).status())
                .isEqualTo(BookableResourceStatus.DRAFT);
        assertThat(
                        statusAfterPublishingFixture(
                                        owner.getId(),
                                        placed.id(),
                                        new Status(
                                                BookableResourceStatus.ACTIVE, placed.revision()))
                                .status())
                .isEqualTo(BookableResourceStatus.ACTIVE);
    }

    base.api.feature.resource.dto.ResourceResponses.Detail room() {
        ensureMeasuredFixture(floor);
        var roomType = new ResourceTypeModel();
        roomType.setWorkspace(workspace);
        roomType.setName("Meeting room");
        roomType.setCategory(ResourceCategory.ROOM);
        roomType.setUsageKind(base.api.shared.enums.ResourceUsageKind.MEETING_ROOM);
        roomType.setStandardWidthM(new BigDecimal("4.8"));
        roomType.setStandardLengthM(new BigDecimal("3.6"));
        roomType.setCapacity(4);
        roomType.setCurrency(ResourceCurrency.VND);
        roomType.setPricePerHour(new BigDecimal("150000"));
        em.persist(roomType);
        em.flush();
        return service.create(
                owner.getId(),
                workspace.getId(),
                new Input(
                        floor.getId(),
                        roomType.getId(),
                        "ROOM-01",
                        "Meeting room",
                        null,
                        null,
                        null,
                        null,
                        null,
                        new BigDecimal("100"),
                        new BigDecimal("100"),
                        new BigDecimal("240"),
                        new BigDecimal("180"),
                        BigDecimal.ZERO,
                        null));
    }

    Input deskIn(Long parent, String code, String revision) {
        return new Input(
                floor.getId(),
                type.getId(),
                code,
                "Room desk",
                null,
                null,
                null,
                null,
                null,
                new BigDecimal("120"),
                new BigDecimal("120"),
                new BigDecimal("40"),
                new BigDecimal("40"),
                BigDecimal.ZERO,
                revision,
                parent);
    }

    void liveBookingFor(Long resourceId) {
        var booking = new BookingModel();
        booking.setBookingCode("FAMILY-" + resourceId);
        booking.setCustomer(other);
        booking.setResource(em.find(BookableResourceModel.class, resourceId));
        booking.setWorkspace(workspace);
        booking.setStartTime(LocalDateTime.of(2026, 11, 7, 1, 0));
        booking.setEndTime(booking.getStartTime().plusHours(1));
        booking.setPriceType(PriceType.HOURLY);
        booking.setBaseAmount(new BigDecimal("50000"));
        booking.setFinalPrice(new BigDecimal("50000"));
        booking.setStatus(BookingStatus.CONFIRMED);
        em.persist(booking);
        em.flush();
    }

    @Test
    void openDesksAndRoomDesksAreExplicitAndRoomDeletionIsRestricted() {
        var room = room();
        var open = service.create(owner.getId(), workspace.getId(), input("OPEN-01", null));
        var desk =
                service.create(
                        owner.getId(), workspace.getId(), deskIn(room.id(), "SEAT-01", null));
        assertThat(open.parentRoomId()).isNull();
        assertThat(desk.parentRoomId()).isEqualTo(room.id());
        assertThat(desk.parentRoomName()).isEqualTo("Meeting room");
        assertThat(service.options(owner.getId(), workspace.getId()).rooms())
                .extracting(r -> r.id())
                .containsExactly(room.id());
        assertThatThrownBy(
                        () ->
                                service.delete(
                                        owner.getId(),
                                        room.id(),
                                        service.detail(owner.getId(), room.id()).revision()))
                .isInstanceOf(ConflictException.class);
        service.delete(owner.getId(), desk.id(), desk.revision());
        service.delete(
                owner.getId(), room.id(), service.detail(owner.getId(), room.id()).revision());
        assertThat(resources.findById(open.id())).isPresent();
    }

    @Test
    void activeRoomAllowsIndependentSeatControlAndRoomToggleStillCascades() {
        var room = room();
        var desk =
                service.create(
                        owner.getId(), workspace.getId(), deskIn(room.id(), "SEAT-01", null));
        assertThatThrownBy(
                        () ->
                                statusAfterPublishingFixture(
                                        owner.getId(),
                                        desk.id(),
                                        new Status(BookableResourceStatus.ACTIVE, desk.revision())))
                .isInstanceOf(ConflictException.class);
        var activeRoom =
                statusAfterPublishingFixture(
                        owner.getId(),
                        room.id(),
                        new Status(
                                BookableResourceStatus.ACTIVE,
                                service.detail(owner.getId(), room.id()).revision()));
        var activeDesk = service.detail(owner.getId(), desk.id());
        assertThat(activeDesk.status()).isEqualTo(BookableResourceStatus.ACTIVE);
        assertThat(publicMaps.maps(workspace.getId()).get(0).resources())
                .filteredOn(PublicFloorMapService.ObjectView::selectable)
                .extracting(PublicFloorMapService.ObjectView::id)
                .containsExactly(room.id());
        var disabledDesk = service.status(owner.getId(), desk.id(),
                new Status(BookableResourceStatus.DISABLED, activeDesk.revision()));
        assertThat(disabledDesk.status()).isEqualTo(BookableResourceStatus.DISABLED);
        assertThat(service.detail(owner.getId(), room.id()).status()).isEqualTo(BookableResourceStatus.ACTIVE);
        var enabledDesk = service.status(owner.getId(), desk.id(),
                new Status(BookableResourceStatus.ACTIVE, disabledDesk.revision()));
        assertThat(enabledDesk.status()).isEqualTo(BookableResourceStatus.ACTIVE);
        service.status(owner.getId(), room.id(), new Status(BookableResourceStatus.DISABLED,
                service.detail(owner.getId(), room.id()).revision()));
        var childOff = service.detail(owner.getId(), desk.id());
        assertThat(childOff.status()).isEqualTo(BookableResourceStatus.DISABLED);
        assertThatThrownBy(() -> service.status(owner.getId(), desk.id(),
                new Status(BookableResourceStatus.ACTIVE, childOff.revision())))
                .isInstanceOf(ConflictException.class).hasMessageContaining("Bật phòng");
        service.status(owner.getId(), room.id(), new Status(BookableResourceStatus.ACTIVE,
                service.detail(owner.getId(), room.id()).revision()));
        assertThat(service.detail(owner.getId(), desk.id()).status()).isEqualTo(BookableResourceStatus.ACTIVE);
        var offAgain = service.status(owner.getId(), desk.id(), new Status(BookableResourceStatus.DISABLED,
                service.detail(owner.getId(), desk.id()).revision()));
        service.update(owner.getId(), desk.id(), deskIn(room.id(), "SEAT-01", offAgain.revision()));
        assertThat(service.detail(owner.getId(), desk.id()).status()).isEqualTo(BookableResourceStatus.DISABLED);
    }

    @Test
    void liveDeskBookingBlocksWholeRoomActivationAndDeskRelocation() {
        var room = room();
        var desk =
                service.create(
                        owner.getId(), workspace.getId(), deskIn(room.id(), "SEAT-01", null));
        liveBookingFor(desk.id());
        assertThatThrownBy(
                        () ->
                                statusAfterPublishingFixture(
                                        owner.getId(),
                                        room.id(),
                                        new Status(
                                                BookableResourceStatus.ACTIVE,
                                                service.detail(owner.getId(), room.id())
                                                        .revision())))
                .isInstanceOf(ConflictException.class);
        assertThatThrownBy(
                        () ->
                                service.update(
                                        owner.getId(),
                                        desk.id(),
                                        deskIn(null, "SEAT-01", desk.revision())))
                .isInstanceOf(ConflictException.class);
    }

    @Test
    void liveWholeRoomBookingBlocksDeskActivationEvenAfterRoomIsDisabled() {
        var room = room();
        var desk =
                service.create(
                        owner.getId(), workspace.getId(), deskIn(room.id(), "SEAT-01", null));
        liveBookingFor(room.id());
        var disabled =
                statusAfterPublishingFixture(
                        owner.getId(),
                        room.id(),
                        new Status(
                                BookableResourceStatus.DISABLED,
                                service.detail(owner.getId(), room.id()).revision()));
        assertThat(disabled.status()).isEqualTo(BookableResourceStatus.DISABLED);
        assertThatThrownBy(
                        () ->
                                statusAfterPublishingFixture(
                                        owner.getId(),
                                        desk.id(),
                                        new Status(BookableResourceStatus.ACTIVE, desk.revision())))
                .isInstanceOf(ConflictException.class);
    }

    @Test
    void parentRoomMustBeOwnedOnTheSameFloorAndCannotBeAnotherDesk() {
        var room = room();
        var anotherFloor = new FloorPlanModel();
        anotherFloor.setWorkspace(workspace);
        anotherFloor.setName("Other floor");
        anotherFloor.setFloorNumber(2);
        em.persist(anotherFloor);
        em.find(BookableResourceModel.class, room.id()).setFloorPlan(anotherFloor);
        em.flush();
        assertThatThrownBy(
                        () ->
                                service.create(
                                        owner.getId(),
                                        workspace.getId(),
                                        deskIn(room.id(), "SEAT-01", null)))
                .isInstanceOf(BadRequestException.class);
        var foreign = new WorkspaceModel();
        foreign.setOrganizer(other);
        foreign.setName("Foreign workspace");
        em.persist(foreign);
        anotherFloor.setWorkspace(foreign);
        em.flush();
        assertThatThrownBy(
                        () ->
                                service.create(
                                        owner.getId(),
                                        workspace.getId(),
                                        deskIn(room.id(), "SEAT-02", null)))
                .isInstanceOf(NotFoundException.class);
        var open = service.create(owner.getId(), workspace.getId(), input("OPEN-01", null));
        assertThatThrownBy(
                        () ->
                                service.create(
                                        owner.getId(),
                                        workspace.getId(),
                                        deskIn(open.id(), "SEAT-03", null)))
                .isInstanceOf(BadRequestException.class);
    }

    @Test
    void desksMustFitInsideRoomAndCannotPretendToBeOpenAreaOrOverlapOtherDesks() {
        var room = room();
        assertThatThrownBy(
                        () ->
                                service.create(
                                        owner.getId(),
                                        workspace.getId(),
                                        deskIn(null, "UNLINKED", null)))
                .isInstanceOf(ConflictException.class);
        var outside = input("OUTSIDE", null);
        var withParent =
                new Input(
                        outside.floorPlanId(),
                        outside.resourceTypeId(),
                        outside.code(),
                        outside.name(),
                        outside.zoneName(),
                        outside.noiseLevel(),
                        null,
                        null,
                        null,
                        outside.posX(),
                        outside.posY(),
                        outside.width(),
                        outside.height(),
                        outside.rotation(),
                        null,
                        room.id());
        assertThatThrownBy(() -> service.create(owner.getId(), workspace.getId(), withParent))
                .isInstanceOf(ConflictException.class);
        service.create(owner.getId(), workspace.getId(), deskIn(room.id(), "SEAT-01", null));
        assertThatThrownBy(
                        () ->
                                service.create(
                                        owner.getId(),
                                        workspace.getId(),
                                        deskIn(room.id(), "SEAT-02", null)))
                .isInstanceOf(ConflictException.class)
                .hasMessageContaining("SEAT-02 overlaps SEAT-01")
                .hasMessageNotContaining("room");
    }

    @Test
    void rotatedRoomContainmentAndDeskCapacityAreChecked() {
        var room = room();
        var model = em.find(BookableResourceModel.class, room.id());
        model.setRotation(new BigDecimal("45"));
        var desk = new BookableResourceModel();
        desk.setLabel("ROTATED");
        desk.setPosX(new BigDecimal("200"));
        desk.setPosY(new BigDecimal("170"));
        desk.setWidth(new BigDecimal("40"));
        desk.setHeight(new BigDecimal("40"));
        base.api.feature.resource.service.ResourceCanvas.fitsInsideRoom(desk, model);
        desk.setPosX(new BigDecimal("100"));
        desk.setPosY(new BigDecimal("100"));
        assertThatThrownBy(
                        () ->
                                base.api.feature.resource.service.ResourceCanvas.fitsInsideRoom(
                                        desk, model))
                .isInstanceOf(ConflictException.class);
        model.setRotation(BigDecimal.ZERO);
        model.setCapacityOverride(1);
        em.flush();
        service.create(owner.getId(), workspace.getId(), deskIn(room.id(), "SEAT-01", null));
        assertThatThrownBy(
                        () ->
                                service.create(
                                        owner.getId(),
                                        workspace.getId(),
                                        deskIn(room.id(), "SEAT-02", null)))
                .isInstanceOf(ConflictException.class)
                .hasMessageContaining("capacity");
    }

    Input roomPosition(
            base.api.feature.resource.dto.ResourceResponses.Detail room,
            String x,
            String y,
            String angle) {
        return new Input(
                room.floorPlanId(),
                room.resourceTypeId(),
                room.code(),
                room.name(),
                room.zoneName(),
                room.noiseLevel(),
                room.capacityOverride(),
                room.pricePerHour(),
                room.description(),
                new BigDecimal(x),
                new BigDecimal(y),
                room.width(),
                room.height(),
                new BigDecimal(angle),
                room.revision(),
                null);
    }

    @Test
    void movingRoomMovesOnlyItsAssignedDesksAndInvalidatesOldDeskRevisions() {
        var room = room();
        var desk =
                service.create(
                        owner.getId(), workspace.getId(), deskIn(room.id(), "SEAT-01", null));
        var open = service.create(owner.getId(), workspace.getId(), input("OPEN-01", null));
        var current = service.detail(owner.getId(), room.id());
        service.update(owner.getId(), room.id(), roomPosition(current, "420", "70", "0"));
        var moved = service.detail(owner.getId(), desk.id());
        assertThat(moved.posX()).isEqualByComparingTo("440");
        assertThat(moved.posY()).isEqualByComparingTo("90");
        assertThat(moved.width()).isEqualByComparingTo("40");
        assertThat(moved.parentRoomId()).isEqualTo(room.id());
        assertThat(service.detail(owner.getId(), open.id()).posX()).isEqualByComparingTo("10");
        assertThat(moved.status()).isEqualTo(desk.status());
        assertThatThrownBy(
                        () ->
                                service.update(
                                        owner.getId(),
                                        desk.id(),
                                        deskIn(room.id(), "SEAT-01", desk.revision())))
                .isInstanceOf(ConflictException.class)
                .hasMessageContaining("changed");
    }

    @Test
    void rotatingRoomRotatesChildPositionAndAngleWithoutScalingTheDesk() {
        var room = room();
        var desk =
                service.create(
                        owner.getId(), workspace.getId(), deskIn(room.id(), "SEAT-01", null));
        service.update(
                owner.getId(),
                room.id(),
                roomPosition(service.detail(owner.getId(), room.id()), "100", "100", "90"));
        var moved = service.detail(owner.getId(), desk.id());
        assertThat(moved.posX()).isEqualByComparingTo("250");
        assertThat(moved.posY()).isEqualByComparingTo("90");
        assertThat(moved.rotation()).isEqualByComparingTo("90");
        assertThat(moved.width()).isEqualByComparingTo("40");
        assertThat(moved.height()).isEqualByComparingTo("40");
    }

    @Test
    void childEditsInvalidateTheRoomFormAndLiveChildBookingsBlockGroupMovement() {
        var room = room();
        var desk =
                service.create(
                        owner.getId(), workspace.getId(), deskIn(room.id(), "SEAT-01", null));
        var oldRoom = service.detail(owner.getId(), room.id());
        service.update(
                owner.getId(), desk.id(), deskIn(room.id(), "SEAT-RENAMED", desk.revision()));
        assertThatThrownBy(
                        () ->
                                service.update(
                                        owner.getId(),
                                        room.id(),
                                        roomPosition(oldRoom, "420", "70", "0")))
                .isInstanceOf(ConflictException.class)
                .hasMessageContaining("changed");
        liveBookingFor(desk.id());
        var current = service.detail(owner.getId(), room.id());
        assertThatThrownBy(
                        () ->
                                service.update(
                                        owner.getId(),
                                        room.id(),
                                        roomPosition(current, "420", "70", "0")))
                .isInstanceOf(ConflictException.class)
                .hasMessageContaining("bookings");
        assertThat(service.detail(owner.getId(), desk.id()).posX()).isEqualByComparingTo("120");
    }

    @Test
    void failedGroupMovementRollsBackEveryRowInItsOwnTransaction() {
        var room = room();
        var desk =
                service.create(
                        owner.getId(), workspace.getId(), deskIn(room.id(), "SEAT-01", null));
        var blocker =
                service.create(
                        owner.getId(),
                        workspace.getId(),
                        new Input(
                                floor.getId(),
                                type.getId(),
                                "BLOCKER",
                                "Open-area desk",
                                null,
                                null,
                                null,
                                null,
                                null,
                                new BigDecimal("520"),
                                new BigDecimal("120"),
                                new BigDecimal("40"),
                                new BigDecimal("40"),
                                BigDecimal.ZERO,
                                null));
        var current = service.detail(owner.getId(), room.id());
        Long ownerId = owner.getId(), otherId = other.getId(), workspaceId = workspace.getId();
        Long roleId = owner.getRoleEntity().getId();
        org.springframework.test.context.transaction.TestTransaction.flagForCommit();
        org.springframework.test.context.transaction.TestTransaction.end();
        try {
            assertThatThrownBy(
                            () ->
                                    service.update(
                                            ownerId,
                                            room.id(),
                                            roomPosition(current, "500", "100", "0")))
                    .isInstanceOf(ConflictException.class)
                    .hasMessageContaining("overlaps");
            org.springframework.test.context.transaction.TestTransaction.start();
            assertThat(service.detail(ownerId, room.id()).posX()).isEqualByComparingTo("100");
            assertThat(service.detail(ownerId, desk.id()).posX()).isEqualByComparingTo("120");
            assertThat(service.detail(ownerId, desk.id()).revision()).isEqualTo(desk.revision());
        } finally {
            if (org.springframework.test.context.transaction.TestTransaction.isActive()) {
                org.springframework.test.context.transaction.TestTransaction.flagForRollback();
                org.springframework.test.context.transaction.TestTransaction.end();
            }
            new org.springframework.transaction.support.TransactionTemplate(transactionManager)
                    .executeWithoutResult(
                            status -> {
                                em.createQuery("delete from BookableResourceModel r where r.id=:id")
                                        .setParameter("id", desk.id())
                                        .executeUpdate();
                                em.createQuery(
                                                "delete from BookableResourceModel r where r.id in"
                                                        + " :ids")
                                        .setParameter(
                                                "ids", java.util.List.of(room.id(), blocker.id()))
                                        .executeUpdate();
                                em.createQuery(
                                                "delete from ResourceTypeModel t where"
                                                        + " t.workspace.id=:id")
                                        .setParameter("id", workspaceId)
                                        .executeUpdate();
                                em.createQuery(
                                                "delete from FloorPlanModel f where"
                                                        + " f.workspace.id=:id")
                                        .setParameter("id", workspaceId)
                                        .executeUpdate();
                                em.createQuery("delete from WorkspaceModel w where w.id=:id")
                                        .setParameter("id", workspaceId)
                                        .executeUpdate();
                                em.createQuery("delete from BuildingFloorModel f where f.building.organizer.id in :ids")
                                        .setParameter("ids", java.util.List.of(ownerId, otherId)).executeUpdate();
                                em.createQuery("delete from BuildingModel b where b.organizer.id in :ids")
                                        .setParameter("ids", java.util.List.of(ownerId, otherId)).executeUpdate();
                                em.createQuery(
                                                "delete from OrganizerProfileModel p where"
                                                        + " p.organizer.id in :ids")
                                        .setParameter("ids", java.util.List.of(ownerId, otherId))
                                        .executeUpdate();
                                em.createQuery("delete from UserModel u where u.id in :ids")
                                        .setParameter("ids", java.util.List.of(ownerId, otherId))
                                        .executeUpdate();
                                em.createQuery("delete from RoleModel r where r.id=:id")
                                        .setParameter("id", roleId)
                                        .executeUpdate();
                            });
        }
        org.springframework.test.context.transaction.TestTransaction.start();
    }

    base.api.feature.resource.dto.FloorDecorations.Item tableDecoration(String name, String x) {
        return new base.api.feature.resource.dto.FloorDecorations.Item(
                "table-01",
                base.api.feature.resource.dto.FloorDecorations.Kind.TABLE,
                name,
                new BigDecimal(x),
                new BigDecimal("100"),
                new BigDecimal("120"),
                new BigDecimal("60"),
                BigDecimal.ZERO,
                "#94a3b8");
    }

    @Test
    void decorationDraftIsPersistentNonBookableAndInvisibleUntilPublish() {
        long before = resources.count();
        var layout = service.floorLayout(owner.getId(), workspace.getId(), floor.getId());
        var draft =
                service.saveDecorations(
                        owner.getId(),
                        workspace.getId(),
                        floor.getId(),
                        new base.api.feature.resource.dto.FloorDecorations.Save(
                                layout.floor().revision(),
                                new BigDecimal("1200"),
                                new BigDecimal("800"),
                                java.util.List.of(tableDecoration("Shared table", "100"))));
        em.clear();
        assertThat(
                        service.floorLayout(owner.getId(), workspace.getId(), floor.getId())
                                .decorations())
                .hasSize(1);
        assertThat(draft.draftChanges()).isTrue();
        assertThat(resources.count()).isEqualTo(before);
        assertThat(publicMaps.maps(workspace.getId()).get(0).decorations()).isEmpty();
        publishFloorFixture(
                owner.getId(),
                workspace.getId(),
                floor.getId(),
                new PublishFloor(
                        draft.floor().revision(),
                        draft.width(),
                        draft.height(),
                        true,
                        java.util.List.of()));
        var published = publicMaps.maps(workspace.getId()).get(0);
        assertThat(published.decorations())
                .extracting(item -> item.label())
                .containsExactly("Shared table");
        assertThat(published.resources()).isEmpty();
        var current = service.floorLayout(owner.getId(), workspace.getId(), floor.getId());
        service.saveDecorations(
                owner.getId(),
                workspace.getId(),
                floor.getId(),
                new base.api.feature.resource.dto.FloorDecorations.Save(
                        current.floor().revision(),
                        current.width(),
                        current.height(),
                        java.util.List.of()));
        assertThat(publicMaps.maps(workspace.getId()).get(0).decorations()).hasSize(1);
        assertThat(resources.count()).isEqualTo(before);
    }

    @Test
    void decorationWritesCheckOwnershipRevisionBoundsAndWorkspaceState() {
        var layout = service.floorLayout(owner.getId(), workspace.getId(), floor.getId());
        var input =
                new base.api.feature.resource.dto.FloorDecorations.Save(
                        layout.floor().revision(),
                        new BigDecimal("1200"),
                        new BigDecimal("800"),
                        java.util.List.of(tableDecoration("Table", "100")));
        assertThatThrownBy(
                        () ->
                                service.saveDecorations(
                                        other.getId(), workspace.getId(), floor.getId(), input))
                .isInstanceOf(NotFoundException.class);
        assertThatThrownBy(
                        () ->
                                service.saveDecorations(
                                        owner.getId(),
                                        workspace.getId(),
                                        floor.getId(),
                                        new base.api.feature.resource.dto.FloorDecorations.Save(
                                                "stale",
                                                input.width(),
                                                input.height(),
                                                input.decorations())))
                .isInstanceOf(ConflictException.class);
        assertThatThrownBy(
                        () ->
                                service.saveDecorations(
                                        owner.getId(),
                                        workspace.getId(),
                                        floor.getId(),
                                        new base.api.feature.resource.dto.FloorDecorations.Save(
                                                layout.floor().revision(),
                                                input.width(),
                                                input.height(),
                                                java.util.List.of(
                                                        tableDecoration("Table", "1190")))))
                .isInstanceOf(ConflictException.class);
        workspace.setStatus(WorkspaceStatus.SUSPENDED);
        em.flush();
        assertThatThrownBy(
                        () ->
                                service.saveDecorations(
                                        owner.getId(), workspace.getId(), floor.getId(), input))
                .isInstanceOf(ConflictException.class);
        assertThatThrownBy(() -> publicMaps.maps(workspace.getId()))
                .isInstanceOf(NotFoundException.class);
    }

    @Test
    void resourceListUsesOwnedDatabaseDataAndPagination() {
        service.create(owner.getId(), workspace.getId(), input("A-07", null));
        var page =
                service.list(
                        owner.getId(),
                        workspace.getId(),
                        null,
                        ResourceCategory.DESK,
                        BookableResourceStatus.DRAFT,
                        "A-07",
                        1,
                        20);
        assertThat(page.getTotalElements()).isEqualTo(1);
        assertThat(page.getContent().get(0).floorPlanId()).isEqualTo(floor.getId());
    }

    @Test
    void decorationsRejectOverlapsButAllowContainmentAndTouchingEdges() {
        var room = room();
        service.create(owner.getId(), workspace.getId(), deskIn(room.id(), "SEAT-01", null));
        var layout = service.floorLayout(owner.getId(), workspace.getId(), floor.getId());
        assertThatThrownBy(
                        () ->
                                service.saveDecorations(
                                        owner.getId(),
                                        workspace.getId(),
                                        floor.getId(),
                                        new base.api.feature.resource.dto.FloorDecorations.Save(
                                                layout.floor().revision(),
                                                layout.width(),
                                                layout.height(),
                                                java.util.List.of(
                                                        tableDecoration(
                                                                "Overlapping seat", "120")))))
                .isInstanceOf(ConflictException.class)
                .hasMessageContaining("overlaps resource");
        var table = tableDecoration("Table", "180");
        var other =
                new base.api.feature.resource.dto.FloorDecorations.Item(
                        "plant-02",
                        base.api.feature.resource.dto.FloorDecorations.Kind.PLANT,
                        "Plant",
                        new BigDecimal("290"),
                        new BigDecimal("100"),
                        new BigDecimal("40"),
                        new BigDecimal("40"),
                        BigDecimal.ZERO,
                        "#22aa44");
        assertThatThrownBy(
                        () ->
                                ResourceCanvas.validateDecorations(
                                        java.util.List.of(table, other),
                                        new ResourceCanvas.Bounds(layout.width(), layout.height())))
                .isInstanceOf(ConflictException.class)
                .hasMessageContaining("overlap");
        var touching =
                new base.api.feature.resource.dto.FloorDecorations.Item(
                        other.id(),
                        other.kind(),
                        other.label(),
                        new BigDecimal("300"),
                        other.posY(),
                        other.width(),
                        other.height(),
                        other.rotation(),
                        other.color());
        var saved =
                service.saveDecorations(
                        owner.getId(),
                        workspace.getId(),
                        floor.getId(),
                        new base.api.feature.resource.dto.FloorDecorations.Save(
                                layout.floor().revision(),
                                layout.width(),
                                layout.height(),
                                java.util.List.of(table, touching)));
        assertThat(saved.decorations()).hasSize(2);
    }

    @Test
    void roomMovementOnlyMovesDraftFurnitureUntilRepublish() {
        var room = room();
        var desk =
                service.create(
                        owner.getId(), workspace.getId(), deskIn(room.id(), "SEAT-01", null));
        var table = tableDecoration("Table", "180");
        floor.setLayoutJson(
                ResourceCanvas.writeDecorations(
                        floor, ResourceCanvas.read(floor), java.util.List.of(table)));
        var plant =
                new base.api.feature.resource.dto.FloorDecorations.Item(
                        "plant-02",
                        base.api.feature.resource.dto.FloorDecorations.Kind.PLANT,
                        "Plant",
                        new BigDecimal("110"),
                        new BigDecimal("220"),
                        new BigDecimal("40"),
                        new BigDecimal("40"),
                        BigDecimal.ZERO,
                        "#22aa44");
        floor.setDraftLayoutJson(
                ResourceCanvas.writeDecorations(
                        floor, ResourceCanvas.read(floor), java.util.List.of(table, plant)));
        em.flush();
        service.update(
                owner.getId(),
                room.id(),
                roomPosition(service.detail(owner.getId(), room.id()), "420", "70", "0"));
        em.flush();
        em.clear();
        var stored = em.find(base.api.shared.entity.resource.FloorPlanModel.class, floor.getId());
        assertThat(ResourceCanvas.decorations(stored, false)).hasSize(1);
        assertThat(ResourceCanvas.decorations(stored, false).get(0).posX())
                .isEqualByComparingTo("180");
        assertThat(ResourceCanvas.decorations(stored, true)).hasSize(2);
        assertThat(ResourceCanvas.decorations(stored, true).get(1).posY())
                .isEqualByComparingTo("190");
        assertThat(service.detail(owner.getId(), desk.id()).posX()).isEqualByComparingTo("440");
        service.update(
                owner.getId(),
                room.id(),
                roomPosition(service.detail(owner.getId(), room.id()), "420", "70", "90"));
        em.flush();
        em.clear();
        stored = em.find(base.api.shared.entity.resource.FloorPlanModel.class, floor.getId());
        assertThat(ResourceCanvas.decorations(stored, false).get(0).rotation())
                .isEqualByComparingTo("0");
        assertThat(ResourceCanvas.decorations(stored, true)).hasSize(2);
    }
}
