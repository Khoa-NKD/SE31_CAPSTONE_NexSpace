import { createFileRoute } from '@tanstack/react-router';
import { FeedbackFormPage } from '@/features/feedback/components/feedback-form-page';

export interface FeedbackSearch {
  t?: string;
}

export const Route = createFileRoute('/feedback')({
  validateSearch: (search: Record<string, unknown>): FeedbackSearch => ({
    t: typeof search.t === 'string' && search.t.trim() ? search.t.trim() : undefined
  }),
  component: FeedbackRoute,
  head: () => ({
    meta: [
      { title: 'Đánh giá không gian làm việc | NexSpace' },
      { name: 'referrer', content: 'no-referrer' }
    ]
  })
});

function FeedbackRoute() {
  const { t } = Route.useSearch();
  return <FeedbackFormPage initialToken={t} />;
}

