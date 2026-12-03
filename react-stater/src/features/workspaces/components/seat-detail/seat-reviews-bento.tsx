
import { UiText } from '@/components/ui/ui-text';
import { useState } from 'react';
import { Star, PenLine, ThumbsUp, BadgeCheck, MessageSquare } from '@/components/ui/hugeicons';
import { usePublicWorkspaceReviewsQuery } from '../../api/queries';
import { workspaceService } from '../../api/service';

interface SeatReviewsBentoProps {
  workspaceId?: number | string;
  resourceId?: number | string;
  resourceName?: string;
  resourceCode?: string;
}

const getInitials = (name?: string) => {
  if (!name) return 'KH';
  const parts = name.trim().split(/\s+/);
  if (parts.length >= 2) {
    return (parts[0][0] + parts[parts.length - 1][0]).toUpperCase();
  }
  return name.slice(0, 2).toUpperCase();
};

const formatDate = (dateStr?: string) => {
  if (!dateStr) return 'Gần đây';
  try {
    const d = new Date(dateStr);
    return `Trải nghiệm ngày ${d.getDate()}/${d.getMonth() + 1}/${d.getFullYear()}`;
  } catch {
    return 'Gần đây';
  }
};

export function SeatReviewsBento({
  workspaceId = 1,
  resourceId,
  resourceName,
  resourceCode
}: SeatReviewsBentoProps) {
  const [activeFilter, setActiveFilter] = useState<'all' | '5star' | '4star' | 'replied'>('all');
  const [localReactions, setLocalReactions] = useState<Record<number, { count: number; reacted: boolean }>>({});

  const { data: reviewsData, isLoading } = usePublicWorkspaceReviewsQuery(workspaceId, resourceId);

  const toggleHelpful = async (reviewId: number, currentCount: number, currentlyReacted: boolean) => {
    const currentState = localReactions[reviewId] ?? { count: currentCount, reacted: currentlyReacted };
    const newReacted = !currentState.reacted;
    const newCount = newReacted ? currentState.count + 1 : Math.max(0, currentState.count - 1);

    setLocalReactions((prev) => ({
      ...prev,
      [reviewId]: { count: newCount, reacted: newReacted }
    }));

    try {
      await workspaceService.toggleHelpfulReaction(workspaceId, reviewId);
    } catch {
      // Revert if API fails
      setLocalReactions((prev) => ({
        ...prev,
        [reviewId]: currentState
      }));
    }
  };

  const reviews = reviewsData?.reviews || [];
  const averageRating = reviewsData?.averageRating ?? 0;
  const totalReviews = reviewsData?.totalReviews ?? reviews.length;

  const filteredReviews = reviews.filter((r) => {
    if (activeFilter === '5star') return r.rating >= 4.5;
    if (activeFilter === '4star') return r.rating >= 4.0 && r.rating < 4.5;
    if (activeFilter === 'replied') return Boolean(r.organizerReply);
    return true;
  });

  return (
    <div className='bg-card border-border shadow-xs space-y-6 rounded-xl border p-6'>
      {/* Header */}
      <div className='border-border/60 flex flex-col justify-between gap-4 border-b pb-5 md:flex-row md:items-center'>
        <div>
          <h2 className='text-foreground font-sans text-base font-bold tracking-tight sm:text-lg'><UiText value={"Đánh giá thực tế từ khách hàng"} /></h2>
          <p className='text-muted-foreground mt-0.5 text-xs'>
            {resourceCode || resourceName ? (<><UiText value={"Nhận xét thực tế từ khách hàng đã trải nghiệm tại "} />{resourceName || resourceCode}{"."}</>) : (<UiText value={"Trải nghiệm xác thực từ khách hàng tại không gian làm việc."} />)}
          </p>
        </div>
        <button
          type='button'
          className='border-border hover:bg-muted text-foreground flex cursor-pointer items-center gap-2 self-start rounded-lg border px-3.5 py-2 text-xs font-semibold transition-all active:scale-95 md:self-auto'
        >
          <PenLine className='h-3.5 w-3.5' />
          <span><UiText value={"Viết đánh giá"} /></span>
        </button>
      </div>

      {/* Overall Rating Summary Bento Box */}
      {totalReviews > 0 ? (
        <div className='bg-muted/30 border-border/80 grid grid-cols-1 gap-6 rounded-xl border p-5 md:grid-cols-12'>
          {/* Left Score block */}
          <div className='border-border/60 flex flex-col items-center justify-center border-b pb-4 md:col-span-4 md:border-r md:border-b-0 md:pb-0'>
            <span className='font-sans text-4xl font-bold tracking-tight text-foreground sm:text-5xl'>
              {averageRating.toFixed(1)}
            </span>
            <div className='my-2 flex items-center gap-1'>
              {[...Array(5)].map((_, i) => (
                <Star
                  key={i}
                  className={`h-4 w-4 ${
                    i < Math.round(averageRating)
                      ? 'fill-amber-500 text-amber-500'
                      : 'text-muted-foreground/30'
                  }`}
                />
              ))}
            </div>
            <span className='text-muted-foreground text-xs font-medium'><UiText value={"Dựa trên "} />{totalReviews}<UiText value={" lượt đánh giá thực tế"} /></span>
          </div>

          {/* Right summary note (public view shows only overall average and customer comments) */}
          <div className='flex flex-col justify-center gap-2 md:col-span-8'>
            <p className='text-xs leading-relaxed text-muted-foreground'>
              <UiText value={"Điểm đánh giá được tổng hợp trung bình cộng từ trải nghiệm thực tế của khách hàng sau khi hoàn tất đặt chỗ."} />
            </p>
          </div>
        </div>
      ) : (
        <div className='rounded-xl border border-dashed border-border/80 p-8 text-center'>
          <p className='text-sm font-medium text-foreground'><UiText value={"Chưa có đánh giá nào"} /></p>
          <p className='text-muted-foreground mt-1 text-xs'><UiText value={"Hãy là người đầu tiên trải nghiệm không gian này và để lại nhận xét hữu ích cho cộng đồng!"} /></p>
        </div>
      )}

      {/* Review Filters Chips (only show if there are reviews) */}
      {totalReviews > 0 && (
        <div className='flex flex-wrap gap-2'>
          <button
            type='button'
            onClick={() => setActiveFilter('all')}
            className={`cursor-pointer rounded-full px-3.5 py-1 text-xs font-semibold transition-all ${
              activeFilter === 'all'
                ? 'bg-primary text-primary-foreground shadow-xs'
                : 'bg-muted text-muted-foreground hover:bg-muted/80 hover:text-foreground'
            }`}
          ><UiText value={"Tất cả ("} />{reviews.length})
          </button>
          <button
            type='button'
            onClick={() => setActiveFilter('5star')}
            className={`cursor-pointer rounded-full px-3.5 py-1 text-xs font-semibold transition-all ${
              activeFilter === '5star'
                ? 'bg-primary text-primary-foreground shadow-xs'
                : 'bg-muted text-muted-foreground hover:bg-muted/80 hover:text-foreground'
            }`}
          ><UiText value={"4.5+ Sao ("} />{reviews.filter((r) => r.rating >= 4.5).length})
          </button>
          <button
            type='button'
            onClick={() => setActiveFilter('4star')}
            className={`cursor-pointer rounded-full px-3.5 py-1 text-xs font-semibold transition-all ${
              activeFilter === '4star'
                ? 'bg-primary text-primary-foreground shadow-xs'
                : 'bg-muted text-muted-foreground hover:bg-muted/80 hover:text-foreground'
            }`}
          ><UiText value={"4.0 – 4.4 Sao ("} />{reviews.filter((r) => r.rating >= 4.0 && r.rating < 4.5).length})
          </button>
          <button
            type='button'
            onClick={() => setActiveFilter('replied')}
            className={`cursor-pointer rounded-full px-3.5 py-1 text-xs font-semibold transition-all ${
              activeFilter === 'replied'
                ? 'bg-primary text-primary-foreground shadow-xs'
                : 'bg-muted text-muted-foreground hover:bg-muted/80 hover:text-foreground'
            }`}
          ><UiText value={"Có phản hồi ("} />{reviews.filter((r) => Boolean(r.organizerReply)).length})
          </button>
        </div>
      )}

      {/* Individual Customer Review Cards */}
      {totalReviews > 0 && (
        <div className='border-border/60 divide-border/60 flex flex-col divide-y border-t'>
          {isLoading ? (
            <div className='py-8 text-center text-xs text-muted-foreground'><UiText value={"Đang tải đánh giá từ hệ thống..."} /></div>
          ) : filteredReviews.length > 0 ? (
            filteredReviews.map((review) => {
              const reactionState = localReactions[review.id] ?? {
                count: review.helpfulCount || 0,
                reacted: review.userHasReacted || false
              };

              return (
                <article key={review.id} className='py-5'>
                  <div className='mb-2 flex flex-wrap items-start justify-between gap-2 sm:gap-4'>
                    <div className='flex items-center gap-3 min-w-0'>
                      {review.avatarUrl ? (
                        <img
                          src={review.avatarUrl}
                          alt={review.authorName}
                          className='h-10 w-10 shrink-0 rounded-full object-cover border border-border/50'
                        />
                      ) : (
                        <div className='bg-primary/10 text-primary flex h-10 w-10 shrink-0 items-center justify-center rounded-full text-xs font-bold'>
                          {getInitials(review.authorName)}
                        </div>
                      )}
                      <div className='min-w-0'>
                        <div className='flex flex-wrap items-center gap-1.5 sm:gap-2'>
                          <h4 className='text-foreground text-xs font-bold sm:text-sm'>{review.authorName}</h4>
                          <span className='inline-flex items-center gap-1 rounded-full border border-emerald-300 bg-emerald-50 px-2 py-0.5 text-[10px] font-semibold text-emerald-800 dark:border-emerald-500/30 dark:bg-emerald-500/20 dark:text-emerald-400'>
                            <BadgeCheck className='h-3 w-3' /><UiText value={"Đã xác thực đặt chỗ"} /></span>
                        </div>
                        <p className='text-muted-foreground text-xs'>
                          {review.resourceName ? `${review.resourceName} • ` : review.resourceCode ? `${review.resourceCode} • ` : ''}
                          {formatDate(review.createdAt)}
                        </p>
                      </div>
                    </div>
                    <div className='flex items-center gap-1.5 text-amber-500'>
                      <div className='flex items-center'>
                        {Array.from({ length: 5 }, (_, i) => (
                          <Star
                            key={i}
                            className={`h-3.5 w-3.5 ${
                              i < Math.round(review.rating ?? 0)
                                ? 'fill-amber-500 text-amber-500'
                                : 'text-muted-foreground/30'
                            }`}
                          />
                        ))}
                      </div>
                      <span className='text-xs font-bold text-foreground'>
                        {(review.rating ?? 0).toFixed(1)}
                      </span>
                    </div>
                  </div>

                  <p className='text-foreground mt-2 text-xs leading-relaxed sm:text-sm'>
                    {review.content}
                  </p>

                  {/* Organizer Reply Box if present */}
                  {review.organizerReply && (
                    <div className='bg-muted/40 border-border/70 mt-3 rounded-lg border p-3.5 text-xs'>
                      <div className='flex items-center gap-1.5 font-bold text-foreground'>
                        <MessageSquare className='h-3.5 w-3.5 text-primary' />
                        <span><UiText value={"Phản hồi từ Ban Quản Lý Không Gian"} /></span>
                      </div>
                      <p className='text-muted-foreground mt-1 leading-relaxed'>{review.organizerReply}</p>
                    </div>
                  )}

                  <div className='text-muted-foreground mt-3 flex items-center gap-4 text-xs'>
                    <button
                      type='button'
                      onClick={() => toggleHelpful(review.id, review.helpfulCount || 0, review.userHasReacted || false)}
                      className={`flex cursor-pointer items-center gap-1.5 transition-colors ${
                        reactionState.reacted ? 'text-primary font-bold' : 'hover:text-primary'
                      }`}
                    >
                      <ThumbsUp className={`h-3.5 w-3.5 ${reactionState.reacted ? 'fill-primary' : ''}`} />
                      <span><UiText value={"Hữu ích ("} />{reactionState.count})</span>
                    </button>
                  </div>
                </article>
              );
            })
          ) : (
            <div className='py-8 text-center text-xs text-muted-foreground'><UiText value={"Chưa có đánh giá nào phù hợp với bộ lọc đã chọn."} /></div>
          )}
        </div>
      )}

      {/* Pagination / Summary Footer */}
      {reviews.length > 0 && (
        <div className='border-border/60 border-t pt-4 text-center'>
          <span className='text-muted-foreground text-xs'><UiText value={"Hiển thị "} />{filteredReviews.length}<UiText value={" trên tổng số "} />{totalReviews}<UiText value={" đánh giá thực tế"} /></span>
        </div>
      )}
    </div>
  );
}
