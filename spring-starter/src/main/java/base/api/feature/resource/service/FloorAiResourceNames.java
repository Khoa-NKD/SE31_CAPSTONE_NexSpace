package base.api.feature.resource.service;

import base.api.feature.resource.dto.FloorDesign;
import base.api.feature.resource.dto.ResourceResponses;
import base.api.shared.enums.ResourceCategory;
import base.api.shared.exception.BadRequestException;
import java.math.BigInteger;
import java.text.Normalizer;
import java.util.*;
import java.util.regex.Pattern;

/** Human-readable identities for new assistant-created resources; database IDs never change. */
public final class FloorAiResourceNames {
    private FloorAiResourceNames() {}
    public record Existing(String code, String name) {}
    public record Identity(String code, String name) {}
    private static final Pattern CODE = Pattern.compile("^(SEAT|ROOM)-(\\d+)$", Pattern.CASE_INSENSITIVE);
    private static String comparable(String value) {
        return Normalizer.normalize(value == null ? "" : value, Normalizer.Form.NFC).strip().toUpperCase(Locale.ROOT);
    }

    /** Reserve all floor codes, including archived resources, before allocating a whole batch. */
    public static final class Allocator {
        private final Set<String> codes = new HashSet<>();
        private final Set<String> names = new HashSet<>();
        private final Map<String, BigInteger> counters = new HashMap<>();

        public Allocator(Collection<Existing> existing) {
            for (var item : existing) {
                codes.add(comparable(item.code()));
                names.add(comparable(item.name()));
                var match = CODE.matcher(comparable(item.code()));
                if (match.matches()) counters.merge(match.group(1), new BigInteger(match.group(2)), BigInteger::max);
            }
        }

        public Identity next(ResourceCategory category) {
            String prefix = category == ResourceCategory.ROOM ? "ROOM" : "SEAT";
            String label = category == ResourceCategory.ROOM ? "Phòng" : "Ghế";
            var number = counters.getOrDefault(prefix, BigInteger.ZERO);
            while (true) {
                number = number.add(BigInteger.ONE);
                String digits = number.toString();
                if (digits.length() < 3) digits = "0".repeat(3 - digits.length()) + digits;
                String code = prefix + "-" + digits;
                if (code.length() > 50) throw new BadRequestException("The generated resource code exceeds the supported length");
                String name = label + " " + digits;
                if (codes.contains(code) || names.contains(comparable(name))) continue;
                codes.add(code);
                names.add(comparable(name));
                counters.put(prefix, number);
                return new Identity(code, name);
            }
        }
    }

    /** Preserve existing resources and remap new-room links together with their temporary keys. */
    public static FloorDesign.Design normalize(FloorDesign.Design plan, ResourceResponses.Options options,
            Collection<Existing> existing) {
        if (plan.question() != null && !plan.question().isBlank()) return plan;
        var categories = new HashMap<Long, ResourceCategory>();
        options.types().forEach(type -> categories.put(type.id(), type.category()));
        plan.newTypes().forEach(type -> categories.put(type.tempId(), type.category()));
        var allocator = new Allocator(existing);
        var identities = new LinkedHashMap<String, Identity>();
        for (var change : plan.resources()) {
            if (change.id() == null && categories.containsKey(change.resourceTypeId()))
                identities.put(change.key(), allocator.next(categories.get(change.resourceTypeId())));
        }
        var changes = plan.resources().stream().map(change -> {
            var identity = identities.get(change.key());
            var parent = identities.get(change.parentKey());
            return new FloorDesign.ResourceChange(identity == null ? change.key() : "n_" + identity.code(),
                    change.id(), change.resourceTypeId(), identity == null ? change.name() : identity.name(),
                    parent == null ? change.parentKey() : "n_" + parent.code(), change.capacity(),
                    change.posX(), change.posY(), change.width(), change.height(), change.rotation(), change.usageKind());
        }).toList();
        return new FloorDesign.Design(plan.message(), plan.question(), changes, plan.removeResourceIds(),
                plan.decorations(), plan.templates(), plan.newTypes());
    }
}
