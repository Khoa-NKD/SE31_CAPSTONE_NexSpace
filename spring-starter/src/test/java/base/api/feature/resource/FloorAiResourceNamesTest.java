package base.api.feature.resource;

import static org.assertj.core.api.Assertions.*;
import base.api.feature.resource.service.FloorAiResourceNames;
import base.api.shared.enums.ResourceCategory;
import java.util.List;
import org.junit.jupiter.api.Test;

class FloorAiResourceNamesTest {
    @Test void categoriesHaveIndependentReadableSequences() {
        var names = new FloorAiResourceNames.Allocator(List.of());
        assertThat(names.next(ResourceCategory.DESK)).isEqualTo(new FloorAiResourceNames.Identity("SEAT-001", "Ghế 001"));
        assertThat(names.next(ResourceCategory.ROOM)).isEqualTo(new FloorAiResourceNames.Identity("ROOM-001", "Phòng 001"));
        assertThat(names.next(ResourceCategory.DESK).code()).isEqualTo("SEAT-002");
    }

    @Test void reservesCaseInsensitiveCodesAndExistingDisplayNamesWithoutChangingThem() {
        var existing = List.of(new FloorAiResourceNames.Existing("seat-009", "Manual seat"),
                new FloorAiResourceNames.Existing("CUSTOM", "Ghế 010"),
                new FloorAiResourceNames.Existing("ROOM-099", "Archived room"));
        var names = new FloorAiResourceNames.Allocator(existing);
        assertThat(names.next(ResourceCategory.DESK).code()).isEqualTo("SEAT-011");
        assertThat(names.next(ResourceCategory.ROOM).code()).isEqualTo("ROOM-100");
        assertThat(existing.get(0).name()).isEqualTo("Manual seat");
    }

    @Test void numberingContinuesAfterThreeDigitsAndNeverUsesCopyOrProviderMarkers() {
        var names = new FloorAiResourceNames.Allocator(List.of(new FloorAiResourceNames.Existing("SEAT-999", "AI seat (copy 2)")));
        var generated = names.next(ResourceCategory.DESK);
        assertThat(generated.code()).isEqualTo("SEAT-1000");
        assertThat(generated.name()).isEqualTo("Ghế 1000");
    }
}
