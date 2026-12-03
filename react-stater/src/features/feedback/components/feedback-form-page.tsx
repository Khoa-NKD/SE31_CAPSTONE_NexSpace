import { useEffect, useMemo, useState } from 'react';
import { Link, useNavigate } from '@tanstack/react-router';
import { ApiError } from '@/lib/api-client';
import { toast } from '@/lib/toast';
import { Card, CardContent, CardDescription, CardHeader, CardTitle } from '@/components/ui/card';
import { Button } from '@/components/ui/button';
import { Slider } from '@/components/ui/slider';
import { Textarea } from '@/components/ui/textarea';
import { Badge } from '@/components/ui/badge';
import { Alert, AlertDescription, AlertTitle } from '@/components/ui/alert';
import { Skeleton } from '@/components/ui/skeleton';
import { Star, CheckCircle2, AlertCircle, Sparkles } from '@/components/ui/hugeicons';
import { Spinner } from '@/components/ui/spinner';
import { extractFeedbackErrorCode, feedbackService } from '../api/service';
import {
  FEEDBACK_DIMENSIONS,
  type FeedbackDimensionKey,
  type FeedbackInfoResponse,
  type SubmitFeedbackResponse
} from '../api/types';

interface FeedbackFormPageProps {
  initialToken?: string;
}

type DimensionState = Record<FeedbackDimensionKey, number | null>;

const INITIAL_DIMENSIONS: DimensionState = {
  staffAttitude: null,
  facilities: null,
  quietness: null,
  cleanliness: null,
  spaceComfort: null
};

const MAX_CONTENT_LENGTH = 2000;
const CURRENT_YEAR = new Date().getFullYear();

function formatDateTimeRange(startIso?: string, endIso?: string): string {
  if (!startIso) return '';
  try {
    const start = new Date(startIso);
    const end = endIso ? new Date(endIso) : null;
    const dateStr = start.toLocaleDateString('vi-VN', {
      day: '2-digit',
      month: '2-digit',
      year: 'numeric'
    });
    const startTimeStr = start.toLocaleTimeString('vi-VN', { hour: '2-digit', minute: '2-digit' });
    const endTimeStr = end
      ? end.toLocaleTimeString('vi-VN', { hour: '2-digit', minute: '2-digit' })
      : '';
    return endTimeStr ? `${dateStr} (${startTimeStr} – ${endTimeStr})` : `${dateStr} (${startTimeStr})`;
  } catch {
    return '';
  }
}

export function FeedbackFormPage({ initialToken }: FeedbackFormPageProps) {
  const navigate = useNavigate();
  const token = initialToken?.trim() || '';
  const [loadingInfo, setLoadingInfo] = useState(() => Boolean(token));
  const [info, setInfo] = useState<FeedbackInfoResponse | null>(null);
  const [fatalError, setFatalError] = useState<{ title: string; message: string } | null>(() =>
    token
      ? null
      : {
          title: 'Liên kết đánh giá không hợp lệ',
          message: 'Không tìm thấy mã xác thực đánh giá trong liên kết. Vui lòng mở lại từ email NexSpace của bạn.'
        }
  );

  const [dimensions, setDimensions] = useState<DimensionState>(INITIAL_DIMENSIONS);
  const [content, setContent] = useState('');
  const [submitting, setSubmitting] = useState(false);
  const [submitError, setSubmitError] = useState<string | null>(null);
  const [submittedResult, setSubmittedResult] = useState<SubmitFeedbackResponse | null>(null);

  useEffect(() => {
    if (!token) return;

    const redirectBackUrl = `/feedback?t=${encodeURIComponent(token)}`;
    let active = true;

    (async () => {
      try {
        const res = await feedbackService.getFeedbackInfo(token);
        if (!active) return;
        setInfo(res);
      } catch (err) {
        if (!active) return;
        const code = extractFeedbackErrorCode(err);
        if (err instanceof ApiError && err.status === 401) {
          if (typeof window !== 'undefined') {
            sessionStorage.setItem('nexspace_auth_redirect', redirectBackUrl);
            sessionStorage.setItem(
              'auth_redirect_reason',
              'Vui lòng đăng nhập bằng đúng tài khoản Gmail đã đặt chỗ để đánh giá.'
            );
          }
          navigate({
            to: '/auth/sign-in',
            search: { redirect: redirectBackUrl } as unknown as Record<string, string>,
            replace: true
          });
          return;
        }
        if (code === 'EMAIL_MISMATCH' || (err instanceof ApiError && err.status === 403)) {
          toast.error('Không trùng tài khoản Gmail', {
            description: 'Tài khoản đang đăng nhập không trùng với Gmail đặt chỗ nên không thể đánh giá.'
          });
          navigate({ to: '/', replace: true });
          return;
        }
        if (code === 'TOKEN_EXPIRED') {
          setFatalError({
            title: 'Liên kết đánh giá đã hết hạn',
            message: 'Liên kết đánh giá này đã quá thời hạn 30 ngày kể từ khi hoàn tất đặt chỗ.'
          });
        } else if (code === 'TOKEN_REVOKED') {
          setFatalError({
            title: 'Liên kết đánh giá đã bị thu hồi',
            message: 'Liên kết này không còn hiệu lực sử dụng.'
          });
        } else if (code === 'FEATURE_DISABLED') {
          setFatalError({
            title: 'Chức năng đang tạm bảo trì',
            message: 'Hệ thống nhận đánh giá qua email hiện đang tạm ngưng. Vui lòng thử lại sau.'
          });
        } else if (err instanceof ApiError) {
          setFatalError({
            title: 'Không thể tải biểu mẫu đánh giá',
            message: err.message || 'Liên kết đánh giá không hợp lệ hoặc đơn đặt chỗ chưa sẵn sàng.'
          });
        } else {
          setFatalError({
            title: 'Lỗi kết nối',
            message: 'Không thể kết nối tới máy chủ NexSpace. Vui lòng kiểm tra mạng và thử tải lại.'
          });
        }
      } finally {
        if (active) setLoadingInfo(false);
      }
    })();

    return () => {
      active = false;
    };
  }, [token, navigate]);

  const ratedCount = useMemo(
    () => FEEDBACK_DIMENSIONS.filter((d) => dimensions[d.key] !== null).length,
    [dimensions]
  );

  const allDimensionsSelected = ratedCount === FEEDBACK_DIMENSIONS.length;

  // Tính nhẩm bằng số nguyên phần mười (integer tenths) để tránh sai số dấu phẩy động
  const averagePreview = useMemo(() => {
    if (!allDimensionsSelected) return null;
    const sumTenths = FEEDBACK_DIMENSIONS.reduce(
      (acc, d) => acc + Math.round((dimensions[d.key] ?? 0) * 10),
      0
    );
    const avgTenths = Math.round(sumTenths / FEEDBACK_DIMENSIONS.length);
    return (avgTenths / 10).toFixed(1);
  }, [allDimensionsSelected, dimensions]);

  const handleSliderChange = (key: FeedbackDimensionKey, values: number[]) => {
    const raw = values[0];
    if (typeof raw !== 'number' || Number.isNaN(raw)) return;
    const clampedTenths = Math.max(0, Math.min(50, Math.round(raw * 10)));
    setDimensions((prev) => ({
      ...prev,
      [key]: clampedTenths / 10
    }));
    if (submitError) setSubmitError(null);
  };

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    if (submitting) return;

    if (!allDimensionsSelected) {
      setSubmitError('Vui lòng kéo thanh đánh giá cho đầy đủ cả 5 tiêu chí trước khi gửi.');
      return;
    }

    const trimmedContent = content.trim();
    if (!trimmedContent) {
      setSubmitError('Vui lòng nhập lời nhận xét về trải nghiệm của bạn.');
      return;
    }
    if (trimmedContent.length > MAX_CONTENT_LENGTH) {
      setSubmitError(`Lời nhận xét không được vượt quá ${MAX_CONTENT_LENGTH} ký tự.`);
      return;
    }

    setSubmitting(true);
    setSubmitError(null);

    try {
      const result = await feedbackService.submitFeedback({
        token,
        content: trimmedContent,
        dimensionRatings: {
          staffAttitude: dimensions.staffAttitude ?? 0,
          facilities: dimensions.facilities ?? 0,
          quietness: dimensions.quietness ?? 0,
          cleanliness: dimensions.cleanliness ?? 0,
          spaceComfort: dimensions.spaceComfort ?? 0
        }
      });
      setSubmittedResult(result);
    } catch (err) {
      const code = extractFeedbackErrorCode(err);
      if (code === 'EMAIL_MISMATCH' || (err instanceof ApiError && err.status === 403)) {
        toast.error('Không trùng tài khoản Gmail', {
          description: 'Tài khoản đang đăng nhập không trùng với Gmail đặt chỗ nên không thể đánh giá.'
        });
        navigate({ to: '/', replace: true });
        return;
      }
      if (code === 'ALREADY_REVIEWED') {
        setInfo((prev) => (prev ? { ...prev, alreadyReviewed: true } : prev));
        return;
      }
      if (err instanceof ApiError) {
        setSubmitError(err.message || 'Không thể gửi đánh giá. Vui lòng kiểm tra lại.');
      } else {
        // Trường hợp timeout/mất mạng: kiểm tra lại trạng thái xem backend đã commit chưa
        try {
          const check = await feedbackService.getFeedbackInfo(token);
          if (check.alreadyReviewed) {
            setInfo(check);
            return;
          }
        } catch {
          // Bỏ qua lỗi phụ, giữ nguyên form cho phép người dùng bấm gửi lại
        }
        setSubmitError('Kết nối bị gián đoạn. Nội dung của bạn vẫn được giữ nguyên, vui lòng thử gửi lại.');
      }
    } finally {
      setSubmitting(false);
    }
  };

  return (
    <div className='min-h-screen bg-background text-foreground flex flex-col justify-between'>
      <header className='border-b border-border bg-card'>
        <div className='mx-auto flex max-w-2xl items-center justify-between px-4 py-4 sm:px-6'>
          <Link to='/' className='flex items-center gap-2 font-bold tracking-tight text-foreground'>
            <span className='flex size-8 items-center justify-center rounded-lg bg-primary text-primary-foreground text-sm font-extrabold'>
              N
            </span>
            <span>NexSpace</span>
          </Link>
          <Badge variant='secondary' className='text-xs'>
            Đánh giá trải nghiệm
          </Badge>
        </div>
      </header>

      <main className='mx-auto w-full max-w-2xl flex-1 px-4 py-8 sm:px-6'>
        {loadingInfo ? (
          <Card>
            <CardHeader className='space-y-3'>
              <Skeleton className='h-6 w-3/4' />
              <Skeleton className='h-4 w-1/2' />
            </CardHeader>
            <CardContent className='space-y-4'>
              <Skeleton className='h-24 w-full' />
              <Skeleton className='h-12 w-full' />
              <Skeleton className='h-12 w-full' />
              <Skeleton className='h-10 w-36' />
            </CardContent>
          </Card>
        ) : fatalError ? (
          <Card>
            <CardContent className='pt-6'>
              <Alert variant='destructive'>
                <AlertCircle className='size-4' />
                <AlertTitle>{fatalError.title}</AlertTitle>
                <AlertDescription>{fatalError.message}</AlertDescription>
              </Alert>
              <div className='mt-6 flex justify-end'>
                <Button asChild variant='outline'>
                  <Link to='/workspaces'>Khám phá không gian làm việc</Link>
                </Button>
              </div>
            </CardContent>
          </Card>
        ) : submittedResult || info?.alreadyReviewed ? (
          <Card className='border-border shadow-sm'>
            <CardContent className='py-10 text-center space-y-4'>
              <div className='mx-auto flex size-14 items-center justify-center rounded-full bg-emerald-500/10 text-emerald-600 dark:text-emerald-400'>
                <CheckCircle2 className='size-8' />
              </div>
              <div className='space-y-1.5'>
                <h1 className='text-xl font-bold tracking-tight text-foreground'>
                  {submittedResult
                    ? 'Cảm ơn bạn đã gửi đánh giá!'
                    : 'Đơn đặt chỗ này đã được đánh giá'}
                </h1>
                <p className='text-sm text-muted-foreground max-w-md mx-auto'>
                  {submittedResult
                    ? `Đánh giá của bạn tại ${info?.workspaceName ?? 'không gian làm việc'} đã được ghi nhận với điểm trung bình ${submittedResult.rating.toFixed(1)} / 5.0 sao.`
                    : `Cảm ơn bạn đã chia sẻ trải nghiệm tại ${info?.workspaceName ?? 'NexSpace'}. Đánh giá của bạn đã hiển thị trên trang không gian.`}
                </p>
              </div>
              {submittedResult && (
                <div className='inline-flex items-center gap-2 rounded-full border border-amber-500/30 bg-amber-500/10 px-4 py-1.5 text-sm font-bold text-foreground'>
                  <Star className='size-4 fill-amber-500 text-amber-500' />
                  <span>{submittedResult.rating.toFixed(1)} / 5.0</span>
                </div>
              )}
              <div className='pt-4 flex flex-wrap justify-center gap-3'>
                {info?.workspaceId && (
                  <Button asChild>
                    <Link
                      to='/workspaces/$workspaceId'
                      params={{ workspaceId: String(info.workspaceId) }}
                    >
                      Xem trang không gian
                    </Link>
                  </Button>
                )}
                <Button asChild variant='outline'>
                  <Link to='/workspaces'>Về danh sách không gian</Link>
                </Button>
              </div>
            </CardContent>
          </Card>
        ) : (
          <form onSubmit={handleSubmit} noValidate>
            <Card className='border-border shadow-sm'>
              <CardHeader className='border-b border-border/60 pb-5'>
                <div className='flex items-center gap-2 text-xs font-semibold text-primary'>
                  <Sparkles className='size-3.5' />
                  <span>Phiếu đánh giá từ Gmail NexSpace</span>
                </div>
                <CardTitle className='text-xl font-bold tracking-tight'>
                  Đánh giá trải nghiệm tại {info?.workspaceName}
                </CardTitle>
                <CardDescription className='space-y-1 text-xs sm:text-sm'>
                  <div>
                    Mã đặt chỗ: <span className='font-semibold text-foreground'>{info?.bookingCode}</span>
                    {info?.resourceName ? ` • ${info.resourceName}` : ''}
                  </div>
                  {info?.startTime && (
                    <div>Thời gian sử dụng: {formatDateTimeRange(info.startTime, info.endTime)}</div>
                  )}
                </CardDescription>
              </CardHeader>

              <CardContent className='space-y-6 pt-6'>
                {submitError && (
                  <Alert variant='destructive'>
                    <AlertCircle className='size-4' />
                    <AlertTitle>Không thể gửi đánh giá</AlertTitle>
                    <AlertDescription>{submitError}</AlertDescription>
                  </Alert>
                )}

                {/* Ô nhập nhận xét */}
                <div className='space-y-2'>
                  <div className='flex items-center justify-between'>
                    <label htmlFor='feedback-content' className='text-sm font-semibold text-foreground'>
                      Lời nhận xét của bạn <span className='text-destructive'>*</span>
                    </label>
                    <span className='text-xs text-muted-foreground'>
                      {content.length}/{MAX_CONTENT_LENGTH}
                    </span>
                  </div>
                  <Textarea
                    id='feedback-content'
                    rows={4}
                    maxLength={MAX_CONTENT_LENGTH}
                    value={content}
                    onChange={(e) => {
                      setContent(e.target.value);
                      if (submitError) setSubmitError(null);
                    }}
                    placeholder='Chia sẻ cảm nhận của bạn về không gian làm việc, tiện ích hoặc dịch vụ...'
                    disabled={submitting}
                  />
                </div>

                {/* 5 thanh kéo tiêu chí 0.0 - 5.0 */}
                <div className='space-y-5'>
                  <div className='flex items-center justify-between border-b border-border/60 pb-2'>
                    <div>
                      <h2 className='text-sm font-semibold text-foreground'>
                        Đánh giá chi tiết theo tiêu chí (0.0 – 5.0 sao)
                      </h2>
                      <p className='text-xs text-muted-foreground'>
                        Kéo từng thanh trượt để chấm điểm, hỗ trợ số thập phân (bước nhảy 0.1).
                      </p>
                    </div>
                    <Badge variant={allDimensionsSelected ? 'default' : 'outline'}>
                      {ratedCount}/5 tiêu chí
                    </Badge>
                  </div>

                  <div className='space-y-5'>
                    {FEEDBACK_DIMENSIONS.map((dim) => {
                      const currentVal = dimensions[dim.key];
                      return (
                        <div key={dim.key} className='space-y-2.5 rounded-xl border border-border/70 bg-muted/20 p-3.5'>
                          <div className='flex items-start justify-between gap-3'>
                            <div>
                              <label
                                htmlFor={`slider-${dim.key}`}
                                className='text-sm font-semibold text-foreground'
                              >
                                {dim.label}
                              </label>
                              <p className='text-xs text-muted-foreground'>{dim.description}</p>
                            </div>
                            {currentVal !== null ? (
                              <span className='inline-flex shrink-0 items-center gap-1 rounded-lg bg-amber-500/15 px-2.5 py-1 text-xs font-bold text-foreground'>
                                <Star className='size-3.5 fill-amber-500 text-amber-500' />
                                {currentVal.toFixed(1)}
                              </span>
                            ) : (
                              <Badge variant='outline' className='shrink-0 text-[11px]'>
                                Chưa đánh giá
                              </Badge>
                            )}
                          </div>

                          <div className='py-2'>
                            <Slider
                              id={`slider-${dim.key}`}
                              aria-label={dim.label}
                              min={0}
                              max={5}
                              step={0.1}
                              value={[currentVal ?? 0]}
                              onValueChange={(vals) => handleSliderChange(dim.key, vals)}
                              disabled={submitting}
                            />
                            <div className='mt-1.5 flex justify-between text-[11px] text-muted-foreground'>
                              <span>0.0</span>
                              <span>2.5</span>
                              <span>5.0</span>
                            </div>
                          </div>
                        </div>
                      );
                    })}
                  </div>
                </div>

                {/* Hiển thị điểm trung bình cộng */}
                <div className='flex flex-col sm:flex-row sm:items-center justify-between gap-3 rounded-xl border border-border bg-muted/30 p-4'>
                  <div>
                    <div className='text-sm font-semibold text-foreground'>
                      Điểm trung bình cộng dự kiến
                    </div>
                    <div className='text-xs text-muted-foreground'>
                      Hệ thống tự động chia trung bình 5 tiêu chí và làm tròn 1 chữ số thập phân.
                    </div>
                  </div>
                  <div className='flex items-center gap-2 self-start sm:self-auto'>
                    <Star className='size-5 fill-amber-500 text-amber-500' />
                    <span className='text-2xl font-extrabold tracking-tight text-foreground'>
                      {averagePreview !== null ? `${averagePreview} / 5.0` : '— / 5.0'}
                    </span>
                  </div>
                </div>

                <Button
                  type='submit'
                  className='w-full sm:w-auto'
                  size='lg'
                  disabled={submitting}
                >
                  {submitting ? (
                    <>
                      <Spinner className='mr-2 size-4' />
                      Đang gửi đánh giá...
                    </>
                  ) : (
                    'Gửi đánh giá'
                  )}
                </Button>
              </CardContent>
            </Card>
          </form>
        )}
      </main>

      <footer className='border-t border-border py-4 text-center text-xs text-muted-foreground'>
        © {CURRENT_YEAR} NexSpace — Đánh giá xác thực từ khách hàng
      </footer>
    </div>
  );
}

