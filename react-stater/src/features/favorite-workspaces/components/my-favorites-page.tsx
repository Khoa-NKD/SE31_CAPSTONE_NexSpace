import React, { useState } from 'react';
import { Link } from '@tanstack/react-router';
import {
  AlertCircle,
  ArrowRight,
  Building2,
  ChevronLeft,
  ChevronRight,
  Clock,
  Heart,
  MapPin,
  SlidersHorizontal,
  Star,
  Zap
} from '@/components/ui/hugeicons';
import { Spinner as Loader2 } from '@/components/ui/spinner';
import { WorkspaceHeader } from '@/features/workspaces/components/workspace-header';
import { Footer } from '@/features/landing/components/footer';
import { Button } from '@/components/ui/button';
import { Badge } from '@/components/ui/badge';
import { LoadingPlaceholder } from '@/components/ui/loading-placeholder';
import { useLanguage } from '@/features/landing/context/language-context';
import { useCurrency } from '@/features/landing/context/currency-context';
import { useCustomerFavoriteIdentity, useMyFavoritesQuery } from '../api/queries';
import { computeCorrectedPageAfterRemoval } from '../store/favorite-state';
import { FavoriteHeartButton } from './favorite-heart-button';
import type { FavoriteWorkspaceItem } from '../api/types';

const PAGE_SIZE = 9;
const FALLBACK_IMAGE =
  'https://images.unsplash.com/photo-1497366216548-37526070297c?auto=format&fit=crop&w=600&q=80';

function formatCategoryLabel(category: string | undefined, isVi: boolean): string {
  const normalized = (category || '').toUpperCase();
  if (normalized.includes('COWORKING')) {
    return isVi ? 'Không gian Coworking' : 'Coworking Hub';
  }
  if (normalized.includes('BUSINESS')) {
    return isVi ? 'Phòng chờ Doanh nhân' : 'Business Lounge';
  }
  if (normalized.includes('CREATIVE')) {
    return isVi ? 'Studio Sáng tạo' : 'Creative Studio';
  }
  if (normalized.includes('SERVICED')) {
    return isVi ? 'Văn phòng Dịch vụ' : 'Serviced Office';
  }
  return isVi ? 'Không gian Linh hoạt' : 'Flexible Workspace';
}

interface FavoriteWorkspaceCardProps {
  item: FavoriteWorkspaceItem;
  isVi: boolean;
  formatPrice: (amount: number) => string;
  onRemoved?: () => void;
}

function FavoriteWorkspaceCard({ item, isVi, formatPrice, onRemoved }: FavoriteWorkspaceCardProps) {
  const [imageError, setImageError] = useState(false);
  const workspaceId = String(item.workspaceId);
  const locationSummary =
    item.district && item.city
      ? `${item.district}, ${item.city}`
      : item.city || item.district || item.address || 'Việt Nam';
  const imageSrc = imageError || !item.coverImageUrl ? FALLBACK_IMAGE : item.coverImageUrl;
  const isInstant = String(item.bookingConfirmationMode || '').toUpperCase() === 'INSTANT';
  const hasRating = typeof item.rating === 'number' && item.rating > 0 && item.reviewsCount > 0;

  return (
    <article className='group relative flex h-full flex-col overflow-hidden rounded-2xl border border-border/60 bg-card transition-all duration-200 hover:-translate-y-0.5 hover:border-primary/40 hover:shadow-md'>
      {/* Cover Image */}
      <div className='relative aspect-[16/10] w-full overflow-hidden bg-muted'>
        <img
          src={imageSrc}
          alt={item.name}
          loading='lazy'
          onError={() => setImageError(true)}
          className='h-full w-full object-cover transition-transform duration-500 group-hover:scale-105'
        />

        {/* Top Left Badges */}
        <div className='pointer-events-none absolute left-3 top-3 z-10 flex flex-wrap items-center gap-1.5 max-w-[calc(100%-64px)]'>
          <Badge className='h-6 px-2 text-[11px] font-semibold bg-slate-900/75 text-white border border-white/15 backdrop-blur-md rounded-lg'>
            <Building2 className='h-3 w-3 mr-1' />
            <span className='truncate'>{formatCategoryLabel(item.category, isVi)}</span>
          </Badge>
          {isInstant && (
            <Badge className='h-6 px-2 text-[11px] font-semibold bg-emerald-600/90 text-white border-none backdrop-blur-md rounded-lg'>
              <Zap className='h-3 w-3 mr-1 fill-current' />
              <span>{isVi ? 'Đặt ngay' : 'Instant'}</span>
            </Badge>
          )}
        </div>

        {/* Top Right Rating Badge */}
        <div className='pointer-events-none absolute right-3 top-3 z-10'>
          {hasRating ? (
            <span className='inline-flex items-center gap-1 rounded-lg border border-border/80 bg-background/95 px-2 py-0.5 text-xs font-bold text-foreground shadow-2xs backdrop-blur-md'>
              <Star className='h-3 w-3 fill-amber-400 text-amber-400' />
              <span>{item.rating?.toFixed(1)}</span>
              <span className='font-normal text-muted-foreground'>({item.reviewsCount})</span>
            </span>
          ) : (
            <span className='inline-flex items-center gap-1 rounded-full border border-border/80 bg-background/90 px-2 py-0.5 text-[10px] font-semibold text-primary backdrop-blur-md'>
              <Star className='h-2.5 w-2.5 fill-amber-400 text-amber-400' />
              <span>{isVi ? 'Mới' : 'New'}</span>
            </span>
          )}
        </div>

        {/* Independent Heart Button (valid HTML5, never nested inside Link) */}
        <div className='absolute bottom-2.5 right-2.5 z-20'>
          <FavoriteHeartButton workspaceId={workspaceId} size='md' onRemoved={onRemoved} />
        </div>
      </div>

      {/* Card Body with Stretched Link */}
      <div className='flex flex-1 flex-col justify-between p-4'>
        <div>
          <span className='text-[11px] font-bold uppercase tracking-wider text-primary'>
            {locationSummary}
          </span>
          <h3 className='mt-1 text-sm sm:text-[15px] font-bold leading-snug text-foreground transition-colors group-hover:text-primary line-clamp-1'>
            <Link
              to='/workspaces/$workspaceId'
              params={{ workspaceId }}
              className='after:absolute after:inset-0 after:z-10 focus-visible:outline-none'
            >
              {item.name}
            </Link>
          </h3>
          {item.address && (
            <div className='mt-1 flex items-center gap-1 text-xs text-muted-foreground'>
              <MapPin className='h-3 w-3 shrink-0 text-muted-foreground/70' />
              <span className='truncate'>{item.address}</span>
            </div>
          )}
        </div>

        <div className='mt-4 flex items-center justify-between border-t border-border/60 pt-3'>
          <div className='flex items-baseline gap-1'>
            {typeof item.pricePerHour === 'number' && item.pricePerHour > 0 ? (
              <>
                <span className='text-[11px] text-muted-foreground'>
                  {isVi ? 'Từ' : 'From'}
                </span>
                <span className='text-sm sm:text-base font-bold text-foreground'>
                  {formatPrice(item.pricePerHour)}
                </span>
                <span className='text-[11px] text-muted-foreground'>
                  {isVi ? '/giờ' : '/hr'}
                </span>
              </>
            ) : (
              <span className='text-xs font-semibold text-primary'>
                {isVi ? 'Xem bảng giá chi tiết' : 'View pricing'}
              </span>
            )}
          </div>

          <span className='inline-flex items-center gap-1 text-xs font-semibold text-primary transition-transform group-hover:translate-x-0.5'>
            <span>{isVi ? 'Xem & Đặt chỗ' : 'View & Book'}</span>
            <ArrowRight className='h-3.5 w-3.5' />
          </span>
        </div>
      </div>
    </article>
  );
}

export function MyFavoritesPage() {
  const { userId } = useCustomerFavoriteIdentity();
  return <MyFavoritesPageContent key={userId ?? 'guest'} />;
}

function MyFavoritesPageContent() {
  const { language } = useLanguage();
  const isVi = language === 'vi';
  const { formatPrice } = useCurrency();
  const [page, setPage] = useState(1);

  const { isAuthenticated, isCustomerRole } = useCustomerFavoriteIdentity();
  const {
    data,
    isLoading,
    isFetching,
    isError,
    refetch
  } = useMyFavoritesQuery({ page, size: PAGE_SIZE, sortBy: 'createdAt', sortDir: 'desc' });

  const items = data?.content ?? data?.listObjects ?? [];
  const totalRecords = data?.totalRecords ?? data?.totalElements ?? items.length;
  const totalPages = data?.totalPages ?? Math.max(1, Math.ceil(totalRecords / PAGE_SIZE));
  const correctedEmptyPage =
    !isLoading && !isError && Boolean(data) && items.length === 0 && page > 1
      ? computeCorrectedPageAfterRemoval({
          currentPage: page,
          currentItemsCount: items.length,
          totalPages
        })
      : page;

  return (
    <div className='bg-background text-foreground flex min-h-screen flex-col antialiased selection:bg-primary/20 relative'>
      {/* Subtle Architectural Dot Background */}
      <div
        className='pointer-events-none fixed inset-0 z-0 opacity-40 dark:opacity-20'
        style={{
          backgroundImage: 'radial-gradient(var(--border) 1px, transparent 1px)',
          backgroundSize: '24px 24px'
        }}
      />

      <WorkspaceHeader />

      <main className='relative z-10 mx-auto w-full max-w-[1200px] flex-1 px-4 py-8 sm:px-6 lg:px-8'>
        {/* Breadcrumb Hierarchy */}
        <div className='flex items-center gap-1.5 text-xs text-muted-foreground mb-6'>
          <Link to='/' className='hover:text-foreground transition-colors'>
            {isVi ? 'Trang chủ' : 'Home'}
          </Link>
          <ChevronRight className='h-3.5 w-3.5' />
          <Link to='/workspaces' className='hover:text-foreground transition-colors'>
            Workspaces
          </Link>
          <ChevronRight className='h-3.5 w-3.5' />
          <span className='font-medium text-foreground'>
            {isVi ? 'Workspace yêu thích' : 'Favorite Workspaces'}
          </span>
        </div>

        {/* Page Title & Controls */}
        <div className='flex flex-col md:flex-row md:items-center justify-between gap-4 mb-8 border-b border-border/80 pb-6'>
          <div>
            <div className='flex items-center gap-3 mb-1.5'>
              <div className='flex h-10 w-10 items-center justify-center rounded-xl bg-rose-500/10 text-rose-600 dark:text-rose-400'>
                <Heart className='h-5 w-5 fill-current' />
              </div>
              <h1 className='text-2xl sm:text-3xl font-bold tracking-tight'>
                {isVi ? 'Workspace yêu thích của tôi' : 'My Favorite Workspaces'}
              </h1>
            </div>
            <p className='text-muted-foreground text-xs sm:text-sm max-w-2xl'>
              {isVi
                ? 'Danh sách các không gian làm việc cụ thể bạn đã thả tim lưu lại. (Khác với Sở thích không gian dùng để gợi ý tự động theo tiêu chí).'
                : 'Specific workspaces you saved with a heart icon. (Separate from Space Preferences used for personalized search scoring).'}
            </p>
          </div>

          <div className='flex flex-wrap items-center gap-2.5'>
            {isAuthenticated && isCustomerRole && (
              <Button
                variant='outline'
                size='sm'
                onClick={() => void refetch()}
                disabled={isFetching}
                className='gap-2 text-xs font-semibold h-9 rounded-lg border-border cursor-pointer'
              >
                {isFetching ? <Loader2 className='h-3.5 w-3.5' /> : <Clock className='h-3.5 w-3.5' />}
                <span>{isVi ? 'Làm mới' : 'Refresh'}</span>
              </Button>
            )}
            {isAuthenticated && isCustomerRole && (
              <Button
                asChild
                variant='outline'
                size='sm'
                className='gap-1.5 text-xs font-semibold h-9 rounded-lg border-primary/40 text-primary hover:bg-primary/10'
              >
                <Link to='/dashboard/preferences'>
                  <SlidersHorizontal className='h-3.5 w-3.5' />
                  <span>{isVi ? 'Sở thích không gian' : 'Space Preferences'}</span>
                </Link>
              </Button>
            )}
            <Button asChild size='sm' className='gap-1.5 text-xs font-semibold h-9 rounded-lg shadow-sm'>
              <Link to='/workspaces'>
                <span>{isVi ? 'Khám phá thêm' : 'Explore Spaces'}</span>
                <ArrowRight className='h-3.5 w-3.5' />
              </Link>
            </Button>
          </div>
        </div>

        {/* Unauthenticated State */}
        {!isAuthenticated ? (
          <div className='bg-card border-border/80 rounded-2xl border p-12 text-center shadow-xs max-w-lg mx-auto my-12'>
            <div className='mx-auto flex h-14 w-14 items-center justify-center rounded-full bg-rose-500/10 text-rose-500 mb-4'>
              <Heart className='h-7 w-7' />
            </div>
            <h2 className='text-lg font-bold mb-1'>
              {isVi ? 'Đăng nhập để xem Workspace yêu thích' : 'Sign in to view your favorites'}
            </h2>
            <p className='text-xs text-muted-foreground mb-6 leading-relaxed'>
              {isVi
                ? 'Danh sách yêu thích được đồng bộ theo tài khoản để bạn xem lại mọi lúc trên mọi thiết bị.'
                : 'Your saved workspaces are synced to your account across devices.'}
            </p>
            <Button asChild className='h-10 text-xs font-semibold rounded-xl'>
              <Link to='/auth/sign-in' search={{ redirect: '/workspaces/my-favorites' }}>
                {isVi ? 'Đăng nhập ngay' : 'Sign In Now'}
              </Link>
            </Button>
          </div>
        ) : !isCustomerRole ? (
          /* Wrong Role State */
          <div className='bg-card border-border/80 rounded-2xl border p-12 text-center shadow-xs max-w-lg mx-auto my-12'>
            <div className='mx-auto flex h-14 w-14 items-center justify-center rounded-full bg-muted text-muted-foreground mb-4'>
              <AlertCircle className='h-7 w-7' />
            </div>
            <h2 className='text-lg font-bold mb-1'>
              {isVi ? 'Chỉ áp dụng cho tài khoản Khách hàng' : 'Customer account only'}
            </h2>
            <p className='text-xs text-muted-foreground mb-6 leading-relaxed'>
              {isVi
                ? 'Tính năng lưu danh sách không gian yêu thích chỉ khả dụng với vai trò Khách hàng (Customer).'
                : 'Saving favorite workspaces is available exclusively for Customer accounts.'}
            </p>
            <Button asChild variant='outline' className='h-10 text-xs font-semibold rounded-xl'>
              <Link to='/workspaces'>
                {isVi ? 'Xem danh sách không gian' : 'Browse Workspaces'}
              </Link>
            </Button>
          </div>
        ) : isLoading ? (
          /* Loading Skeleton Grid */
          <div className='grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-5'>
            {Array.from({ length: 6 }).map((_, idx) => (
              <LoadingPlaceholder
                key={idx}
                className='h-[300px] w-full rounded-2xl border border-border/60 bg-card'
              >
                <div className='h-full w-full' />
              </LoadingPlaceholder>
            ))}
          </div>
        ) : isError ? (
          /* Error State */
          <div className='bg-card border-destructive/30 rounded-2xl border p-12 text-center shadow-xs max-w-lg mx-auto my-12'>
            <div className='mx-auto flex h-14 w-14 items-center justify-center rounded-full bg-destructive/10 text-destructive mb-4'>
              <AlertCircle className='h-7 w-7' />
            </div>
            <h2 className='text-lg font-bold mb-1'>
              {isVi ? 'Không thể tải danh sách yêu thích' : 'Unable to load favorite workspaces'}
            </h2>
            <p className='text-xs text-muted-foreground mb-6 leading-relaxed'>
              {isVi
                ? 'Đã có sự cố kết nối khi tải dữ liệu. Bạn vui lòng thử lại.'
                : 'A connection issue occurred while loading your favorites. Please try again.'}
            </p>
            <Button
              type='button'
              variant='outline'
              onClick={() => void refetch()}
              className='h-10 text-xs font-semibold rounded-xl cursor-pointer'
            >
              {isVi ? 'Thử lại' : 'Try Again'}
            </Button>
          </div>
        ) : items.length === 0 && correctedEmptyPage < page ? (
          /* Empty Page Correction Notice */
          <div className='bg-card border-border/80 rounded-2xl border p-12 text-center shadow-xs max-w-lg mx-auto my-12'>
            <div className='mx-auto flex h-14 w-14 items-center justify-center rounded-full bg-muted text-muted-foreground mb-4'>
              <Heart className='h-7 w-7' />
            </div>
            <h2 className='text-lg font-bold mb-1'>
              {isVi ? 'Trang này hiện không còn mục nào' : 'No items left on this page'}
            </h2>
            <p className='text-xs text-muted-foreground mb-6 leading-relaxed'>
              {isVi
                ? 'Bạn đã bỏ lưu tất cả không gian ở trang này. Nhấn để quay lại trang có dữ liệu gần nhất.'
                : 'All items on this page were removed. Return to the previous available page.'}
            </p>
            <Button
              type='button'
              onClick={() => setPage(correctedEmptyPage)}
              className='h-10 text-xs font-semibold rounded-xl cursor-pointer'
            >
              {isVi ? `Về trang ${correctedEmptyPage}` : `Go to page ${correctedEmptyPage}`}
            </Button>
          </div>
        ) : items.length === 0 ? (
          /* Empty State */
          <div className='bg-card border-border/80 rounded-2xl border p-12 text-center shadow-xs max-w-lg mx-auto my-12'>
            <div className='mx-auto flex h-14 w-14 items-center justify-center rounded-full bg-muted text-muted-foreground mb-4'>
              <Heart className='h-7 w-7' />
            </div>
            <h2 className='text-lg font-bold mb-1'>
              {isVi ? 'Bạn chưa lưu workspace yêu thích nào' : 'No favorite workspaces yet'}
            </h2>
            <p className='text-xs text-muted-foreground mb-6 leading-relaxed'>
              {isVi
                ? 'Nhấn biểu tượng trái tim trên bất kỳ không gian nào bạn thích để lưu lại và so sánh nhanh khi đặt chỗ.'
                : 'Tap the heart icon on any workspace card or detail page to save it here for quick booking.'}
            </p>
            <Button asChild className='h-10 text-xs font-semibold rounded-xl'>
              <Link to='/workspaces'>
                {isVi ? 'Khám phá không gian ngay' : 'Explore Workspaces'}
              </Link>
            </Button>
          </div>
        ) : (
          /* Ready Grid + Pagination */
          <>
            <div className='mb-4 flex items-center justify-between text-xs text-muted-foreground'>
              <span>
                {isVi
                  ? `Đang hiển thị ${items.length} trên ${totalRecords} không gian đã lưu`
                  : `Showing ${items.length} of ${totalRecords} saved workspaces`}
              </span>
            </div>

            <div className='grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-5'>
              {items.map((item) => (
                <FavoriteWorkspaceCard
                  key={item.workspaceId}
                  item={item}
                  isVi={isVi}
                  formatPrice={formatPrice}
                  onRemoved={() => {
                    if (items.length <= 1 && page > 1) {
                      setPage((prev) => Math.max(1, prev - 1));
                    }
                  }}
                />
              ))}
            </div>

            {totalPages > 1 && (
              <div className='mt-8 pt-4 border-t border-border/60 flex items-center justify-between text-xs text-muted-foreground'>
                <span>
                  {isVi ? `Trang ${page} / ${totalPages}` : `Page ${page} of ${totalPages}`}
                </span>
                <div className='flex items-center gap-2'>
                  <Button
                    type='button'
                    variant='outline'
                    size='sm'
                    disabled={page <= 1 || isFetching}
                    onClick={() => setPage((p) => Math.max(1, p - 1))}
                    className='h-8 px-3 text-xs font-semibold rounded-lg cursor-pointer'
                  >
                    <ChevronLeft className='h-3.5 w-3.5 mr-1' />
                    <span>{isVi ? 'Trước' : 'Previous'}</span>
                  </Button>
                  <Button
                    type='button'
                    variant='outline'
                    size='sm'
                    disabled={page >= totalPages || isFetching}
                    onClick={() => setPage((p) => Math.min(totalPages, p + 1))}
                    className='h-8 px-3 text-xs font-semibold rounded-lg cursor-pointer'
                  >
                    <span>{isVi ? 'Sau' : 'Next'}</span>
                    <ChevronRight className='h-3.5 w-3.5 ml-1' />
                  </Button>
                </div>
              </div>
            )}
          </>
        )}
      </main>

      <Footer />
    </div>
  );
}
