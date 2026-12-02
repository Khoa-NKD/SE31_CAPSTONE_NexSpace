import { createFileRoute } from '@tanstack/react-router';
import { z } from 'zod';
import { zodValidator } from '@tanstack/zod-adapter';
import { MyFavoritesPage } from '@/features/favorite-workspaces';

const myFavoritesSearchSchema = z.object({
  page: z.coerce.number().int().min(1).optional(),
  limit: z.coerce.number().int().min(1).max(100).optional()
});

export const Route = createFileRoute('/workspaces/my-favorites')({
  validateSearch: zodValidator(myFavoritesSearchSchema),
  component: MyFavoritesRoute,
  head: () => ({
    meta: [{ title: 'Workspace yêu thích của tôi — NexSpace' }]
  })
});

function MyFavoritesRoute() {
  return <MyFavoritesPage />;
}

