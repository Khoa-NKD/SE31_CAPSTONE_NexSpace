
import { UiText, useUiString } from '@/components/ui/ui-text';
import { Spinner, Spinner as Loader2 } from '@/components/ui/spinner';
import { useState, useEffect, useRef, useCallback } from 'react';
import {
  X,
  Lock,
  ArrowRight,
  ShieldCheck,
  Shield,
  CheckCircle2,
  Copy,
  Check,
  ArrowLeft,
  RefreshCw,
  FileText,
  AlertTriangle,
  Ban
} from '@/components/ui/hugeicons';
import { QRCodeSVG } from 'qrcode.react';
import { NexSpaceLogo, NexSpaceMark } from '@/components/brand/logo';
import {
  Dialog,
  DialogContent,
  DialogHeader,
  DialogTitle,
  DialogDescription,
  DialogClose
} from '@/components/ui/dialog';
import { Button } from '@/components/ui/button';
import { useNavigate } from '@tanstack/react-router';
import { useQueryClient } from '@tanstack/react-query';
import { bookingKeys } from '../../api/booking-queries';
import type { PaymentCheckoutResponse } from '@/features/payments/api/types';
import { usePaymentStatus, useCancelPayment, paymentKeys, paymentService } from '@/features/payments/api';
import { toast } from '@/lib/toast';

interface PayOSCheckoutDialogProps {
  open: boolean;
  onOpenChange: (open: boolean) => void;
  seatCode?: string;
  orderRef?: string;
  checkoutData?: PaymentCheckoutResponse | null;
  serverTime?: string | null;
  holdExpiresAt?: string | null;
  secondsRemaining?: number;
  isLoading?: boolean;
  onRetry?: () => void;
  onPaymentConfirmed?: () => void;
  onCancelCheckoutSuccess?: () => void;
}

export function PayOSCheckoutDialog({
  open,
  onOpenChange,
  seatCode: _seatCode = 'Desk A-04',
  orderRef = '#NX-8821',
  checkoutData,
  serverTime,
  holdExpiresAt,
  secondsRemaining: propSecondsRemaining,
  isLoading = false,
  onRetry: _onRetry,
  onPaymentConfirmed,
  onCancelCheckoutSuccess: _onCancelCheckoutSuccess
}: PayOSCheckoutDialogProps) {
  const uiCopy = useUiString();
  const navigate = useNavigate();
  const queryClient = useQueryClient();
  const [copiedField, setCopiedField] = useState<string | null>(null);
  const [isManualSuccess, setIsManualSuccess] = useState(false);
  const [isDownloadingInvoice, setIsDownloadingInvoice] = useState(false);

  const effectiveExpiry = checkoutData?.expiresAt || holdExpiresAt;
  const hasNotifiedSuccessRef = useRef(false);
  const hasNotifiedExpiryRef = useRef(false);

  const [internalSecondsRemaining, setInternalSecondsRemaining] = useState<number>(() => {
    if (effectiveExpiry) {
      try {
        const exp = new Date(effectiveExpiry).getTime();
        if (!isNaN(exp)) {
          if (serverTime) {
            const srv = new Date(serverTime).getTime();
            if (!isNaN(srv)) {
              return Math.max(0, Math.floor((exp - srv) / 1000));
            }
          }
        }
      } catch {
        // Fallback
      }
    }
    return 900;
  });

  const cancelMutation = useCancelPayment();

  // Real-time polling for payment status
  const bookingId = checkoutData?.bookingId;
  const {
    data: statusData,
    refetch: refetchPaymentStatus,
    isFetching: isCheckingPaymentStatus
  } = usePaymentStatus(bookingId, open && !isManualSuccess);

  const isConfirmed =
    isManualSuccess ||
    statusData?.paymentStatus === 'SUCCESS' ||
    statusData?.bookingStatus === 'CONFIRMED' ||
    statusData?.bookingStatus === 'CHECKED_IN' ||
    statusData?.bookingStatus === 'COMPLETED';

  // Countdown timer clock đồng bộ mốc thời gian máy chủ (chỉ chạy khi không được truyền secondsRemaining từ component cha)
  useEffect(() => {
    if (propSecondsRemaining != null || !open || isConfirmed) return;

    let targetClientExpiry: number;
    const clientNow = Date.now();
    if (effectiveExpiry) {
      try {
        const exp = new Date(effectiveExpiry).getTime();
        if (!isNaN(exp)) {
          if (serverTime) {
            const srv = new Date(serverTime).getTime();
            if (!isNaN(srv)) {
              const diffMs = Math.max(0, exp - srv);
              targetClientExpiry = clientNow + diffMs;
            } else {
              targetClientExpiry = exp;
            }
          } else {
            targetClientExpiry = exp;
          }
        } else {
          targetClientExpiry = clientNow + 900 * 1000;
        }
      } catch {
        targetClientExpiry = clientNow + 900 * 1000;
      }
    } else {
      targetClientExpiry = clientNow + 900 * 1000;
    }

    const interval = setInterval(() => {
      const remaining = Math.max(0, Math.floor((targetClientExpiry - Date.now()) / 1000));
      setInternalSecondsRemaining(remaining);
      if (remaining <= 0) {
        clearInterval(interval);
      }
    }, 500);

    return () => clearInterval(interval);
  }, [propSecondsRemaining, open, isConfirmed, effectiveExpiry, serverTime]);

  const secondsRemaining = propSecondsRemaining != null ? propSecondsRemaining : internalSecondsRemaining;

  const isExpired =
    !isConfirmed &&
    (secondsRemaining <= 0 ||
      statusData?.paymentStatus === 'EXPIRED' ||
      statusData?.bookingStatus === 'EXPIRED' ||
      statusData?.bookingStatus === 'CANCELLED');

  useEffect(() => {
    if (isConfirmed && !hasNotifiedSuccessRef.current) {
      hasNotifiedSuccessRef.current = true;
      void queryClient.invalidateQueries({ queryKey: bookingKeys.all });
      void queryClient.invalidateQueries({ queryKey: paymentKeys.all });
      onPaymentConfirmed?.();
      toast.success('Thanh toán thành công!', {
        description: `Đơn đặt chỗ #${checkoutData?.bookingCode || orderRef} đã được xác nhận.`
      });
    }
  }, [isConfirmed, checkoutData, orderRef, onPaymentConfirmed, queryClient]);

  const handleOpenChange = useCallback(
    (isOpen: boolean) => {
      if (!isOpen) {
        setIsManualSuccess(false);
        hasNotifiedSuccessRef.current = false;
        hasNotifiedExpiryRef.current = false;
      }
      onOpenChange(isOpen);
    },
    [onOpenChange]
  );

  const handleGoToConfirmation = useCallback(() => {
    void queryClient.invalidateQueries({ queryKey: bookingKeys.all });
    void queryClient.invalidateQueries({ queryKey: paymentKeys.all });
    const resolvedBookingId = checkoutData?.bookingId ?? statusData?.bookingId;
    const resolvedBookingCode =
      checkoutData?.bookingCode ??
      orderRef?.replace(/^#/, '');
    handleOpenChange(false);
    navigate({
      to: '/workspaces/confirmation',
      search: {
        ...(resolvedBookingId ? { bookingId: resolvedBookingId } : {}),
        ...(resolvedBookingCode ? { bookingCode: resolvedBookingCode } : {})
      }
    });
  }, [
    checkoutData?.bookingCode,
    checkoutData?.bookingId,
    handleOpenChange,
    navigate,
    orderRef,
    queryClient,
    statusData?.bookingId
  ]);

  const handleCheckPaymentStatus = async () => {
    if (!bookingId || isCheckingPaymentStatus) return;
    const result = await refetchPaymentStatus();
    const latest = result.data;
    const confirmedNow =
      latest?.paymentStatus === 'SUCCESS' ||
      latest?.bookingStatus === 'CONFIRMED' ||
      latest?.bookingStatus === 'CHECKED_IN' ||
      latest?.bookingStatus === 'COMPLETED';
    if (!confirmedNow) {
      toast.info(
        'Chưa ghi nhận giao dịch từ PayOS. Vui lòng đợi vài giây sau khi chuyển khoản rồi thử lại.'
      );
    }
  };

  // Notify when booking/payment expires
  useEffect(() => {
    if (isExpired && open && !hasNotifiedExpiryRef.current) {
      hasNotifiedExpiryRef.current = true;
      toast.error('Phiên giữ chỗ đã hết hạn', {
        description: 'Đang chuyển về trang đơn đặt chỗ của bạn để theo dõi trạng thái...'
      });
      const timer = setTimeout(() => {
        handleOpenChange(false);
        navigate({ to: '/workspaces/my-bookings' });
      }, 1800);
      return () => clearTimeout(timer);
    }
  }, [isExpired, open, navigate, handleOpenChange]);

  const handleCopy = (value: string, fieldName: string) => {
    navigator.clipboard?.writeText(value);
    setCopiedField(fieldName);
    toast.info('Đã sao chép: ' + value);
    setTimeout(() => setCopiedField(null), 2000);
  };

  void cancelMutation;

  const handleDownloadInvoice = async () => {
    if (!bookingId) return;
    try {
      setIsDownloadingInvoice(true);
      toast.info('Đang tạo và tải hóa đơn điện tử VAT...');
      await paymentService.downloadInvoicePdf(bookingId);
      toast.success('Hóa đơn VAT đã được tải về máy thành công');
    } catch (err: unknown) {
      toast.error('Lỗi khi tải hóa đơn', {
        description: err instanceof Error ? err.message : 'Vui lòng thử lại sau.'
      });
    } finally {
      setIsDownloadingInvoice(false);
    }
  };

  const mins = Math.floor(secondsRemaining / 60);
  const secs = secondsRemaining % 60;
  const timeFormatted = `${String(mins).padStart(2, '0')}:${String(secs).padStart(2, '0')}`;

  const displayOrderRef = checkoutData?.bookingCode
    ? `#${checkoutData.bookingCode}`
    : checkoutData?.orderCode
      ? `#NX-${checkoutData.orderCode % 10000}`
      : orderRef;

  const displayVndAmount =
    checkoutData?.amount != null
      ? checkoutData.amount.toLocaleString('vi-VN') + ' ₫'
      : 'Đang chờ số tiền từ PayOS';

  return (
    <Dialog open={open} onOpenChange={handleOpenChange}>
      <DialogContent className='bg-card border-border sm:max-w-[480px] w-[95vw] max-h-[92vh] flex flex-col gap-0 overflow-hidden rounded-2xl p-0 shadow-2xl [&>button]:hidden'>
        <style>{`
          @keyframes scanline {
            0% { top: 6%; opacity: 0.15; }
            50% { top: 90%; opacity: 0.85; }
            100% { top: 6%; opacity: 0.15; }
          }
          .scanner-line {
            animation: scanline 2.8s ease-in-out infinite;
          }
          @keyframes pulse-ring {
            0% { box-shadow: 0 0 0 0 rgba(79, 70, 229, 0.4); }
            70% { box-shadow: 0 0 0 8px rgba(79, 70, 229, 0); }
            100% { box-shadow: 0 0 0 0 rgba(79, 70, 229, 0); }
          }
          .pulse-glow {
            animation: pulse-ring 2s cubic-bezier(0.4, 0, 0.6, 1) infinite;
          }
        `}</style>

        {/* Minimalist Top Control Bar */}
        <div className='border-border/60 bg-muted/40 shrink-0 flex items-center justify-between border-b px-4 py-2.5 text-xs'>
          <button
            type='button'
            onClick={() => handleOpenChange(false)}
            className='text-muted-foreground hover:text-foreground inline-flex cursor-pointer items-center gap-1.5 font-medium transition-colors group'
          >
            <ArrowLeft className='h-3.5 w-3.5 transition-transform group-hover:-translate-x-0.5' />
            <span><UiText value={"Quay lại "} /><strong className='text-foreground font-mono'>({displayOrderRef})</strong>
            </span>
          </button>
          <div className='flex items-center gap-2'>
            <div className='flex items-center gap-1.5'>
              <span className='h-2 w-2 rounded-full bg-emerald-500 animate-pulse' />
              <span className='font-mono text-[10px] font-semibold text-muted-foreground tracking-wider uppercase'><UiText value={"Cổng VietQR Live"} /></span>
            </div>
            <DialogClose asChild>
              <button
                aria-label={uiCopy("Close dialog")}
                className='text-muted-foreground hover:bg-muted hover:text-foreground flex h-6 w-6 cursor-pointer items-center justify-center rounded-full transition-colors'
                type='button'
              >
                <X className='h-3.5 w-3.5' />
              </button>
            </DialogClose>
          </div>
        </div>

        {/* Scrollable Main Content Area */}
        <div className='flex-1 overflow-y-auto px-5 py-3.5 space-y-3'>
          {isLoading ? (
            <div className='py-16 text-center space-y-3'>
              <Loader2 className='h-8 w-8 mx-auto text-primary' />
              <div className='text-sm font-semibold text-foreground'><UiText value={"Đang khởi tạo mã VietQR từ cổng PayOS..."} /></div>
              <p className='text-xs text-muted-foreground'><UiText value={"Vui lòng đợi giây lát, hệ thống đang giữ chỗ cho bạn."} /></p>
            </div>
          ) : isConfirmed ? (
            /* --- SUCCESS STATE --- */
            <div className='space-y-4 text-center py-2'>
              <div className='bg-emerald-500/10 text-emerald-600 dark:text-emerald-400 mx-auto flex h-14 w-14 items-center justify-center rounded-full ring-6 ring-emerald-500/10'>
                <CheckCircle2 className='h-8 w-8' />
              </div>

              <div className='space-y-1 pb-2'>
                <DialogHeader className='p-0 text-center'>
                  <DialogTitle className='text-foreground text-lg font-bold tracking-tight'><UiText value={"Thanh Toán Đã Được Xác Nhận!"} /></DialogTitle>
                  <DialogDescription className='text-muted-foreground text-xs'><UiText value={"Hệ thống đã nhận thanh toán qua PayOS • Chỗ ngồi đã được giữ chính thức"} /></DialogDescription>
                </DialogHeader>
              </div>

              <div className='flex flex-col sm:flex-row items-center gap-2 pt-2'>
                <Button
                  type='button'
                  variant='outline'
                  disabled={isDownloadingInvoice}
                  onClick={handleDownloadInvoice}
                  className='w-full sm:w-1/2 cursor-pointer h-10 text-xs font-medium border-border'
                >
                  {isDownloadingInvoice ? (
                    <Loader2 className='mr-1.5 h-3.5 w-3.5 text-primary' />
                  ) : (
                    <FileText className='mr-1.5 h-3.5 w-3.5 text-primary' />
                  )}
                  {isDownloadingInvoice ? (<UiText value={"Đang tải..."} />) : (<UiText value={"Tải Hóa Đơn (PDF)"} />)}
                </Button>
                <Button
                  type='button'
                  onClick={handleGoToConfirmation}
                  className='w-full sm:w-1/2 cursor-pointer h-10 text-xs font-semibold shadow-md bg-emerald-600 hover:bg-emerald-500 text-white'
                ><UiText value={"Xác nhận thanh toán thành công"} /></Button>
              </div>
            </div>
          ) : (
            /* --- ACTIVE IN-APP VIETQR VIEW --- */
            <>
              {/* 1. Co-Branding Header */}
              <div className='flex flex-wrap items-center justify-between gap-2 pt-0.5'>
                <div className='flex items-center gap-2'>
                  <NexSpaceLogo variant='horizontal' className='h-6 w-auto' />
                  <ArrowRight className='h-3.5 w-3.5 text-muted-foreground/60' />
                  <div className='flex items-center gap-1.5 bg-slate-900 text-white px-2 py-0.5 rounded-md shadow-xs'>
                    <span className='h-1.5 w-1.5 rounded-full bg-cyan-400' />
                    <span className='font-sans text-xs font-bold tracking-tight text-white'><UiText value={"pay"} /><span className='text-cyan-400'>OS</span>
                    </span>
                  </div>
                </div>

                <div className='inline-flex items-center gap-1 px-2 py-0.5 rounded-full bg-emerald-500/10 text-emerald-700 dark:text-emerald-400 border border-emerald-500/20 text-[10px] font-medium'>
                  <Lock className='h-3 w-3 text-emerald-600 dark:text-emerald-400' />
                  <span><UiText value={"VietQR Tự Động"} /></span>
                </div>
              </div>

              {/* 2. Order Brief Box */}
              <div className='bg-muted/40 border-border/70 rounded-xl border p-2.5 text-xs'>
                <div className='flex items-center justify-between gap-3'>
                  <div className='space-y-1.5'>
                    <div className='flex items-center gap-1.5'>
                      <span className='text-muted-foreground text-[11px]'><UiText value={"Mã đơn:"} /></span>
                      <button
                        type='button'
                        onClick={() => handleCopy(displayOrderRef.replace('#', ''), 'orderRef')}
                        className='bg-card border-border/80 hover:border-primary/50 flex cursor-pointer items-center gap-1 rounded border px-1.5 py-0.5 font-mono text-[11px] font-semibold text-foreground transition-colors active:scale-95'
                        title={uiCopy("Sao chép mã đơn")}
                      >
                        <span>{displayOrderRef}</span>
                        {copiedField === 'orderRef' ? (
                          <Check className='h-3 w-3 text-emerald-600' />
                        ) : (
                          <Copy className='text-muted-foreground h-3 w-3' />
                        )}
                      </button>
                    </div>

                    <div
                      className={`inline-flex items-center gap-1 rounded-full px-2 py-0.5 text-[10px] font-semibold border ${
                        secondsRemaining > 0
                          ? 'bg-amber-500/10 text-amber-700 dark:text-amber-400 border-amber-500/20'
                          : 'bg-destructive/10 text-destructive border-destructive/20'
                      }`}
                    >
                      <Spinner className='h-3 w-3 [animation-duration:3s]' />
                      <span>
                        {secondsRemaining > 0 ? (<><UiText value={"Giữ chỗ: "} />{timeFormatted}</>) : (<UiText value={"Hết hạn giữ chỗ"} />)}
                      </span>
                    </div>
                  </div>

                  <div className='text-right'>
                    <span className='text-muted-foreground text-[10px] block'><UiText value={"Số tiền thanh toán"} /></span>
                    <span className='text-foreground font-sans text-base sm:text-lg font-bold tracking-tight text-primary'>
                      {displayVndAmount}
                    </span>
                  </div>
                </div>
              </div>

              {/* 3. In-App VietQR Code Container */}
              <div className='bg-muted/20 border-border/80 flex flex-col items-center justify-center rounded-xl border p-3'>
                <div className='relative flex flex-col items-center justify-between overflow-hidden rounded-2xl border-2 border-indigo-100 bg-white p-3 shadow-xs'>
                  {/* Top VietQR Badges */}
                  <div className='z-10 flex w-full items-center justify-between px-1 mb-1.5'>
                    <span className='rounded border border-blue-200 bg-blue-50 px-1.5 py-0.25 text-[10px] font-bold tracking-tighter text-blue-900'><UiText value={"VietQR"} /></span>
                    <span className='rounded border border-emerald-200 bg-emerald-50 px-1.5 py-0.25 text-[9px] font-bold tracking-tight text-emerald-800'><UiText value={"NAPAS 24/7"} /></span>
                  </div>

                  {/* Dynamic VietQR Matrix */}
                  <div className='relative my-auto flex h-40 w-40 sm:h-44 sm:w-44 items-center justify-center'>
                    {!isExpired && (
                      <div className='scanner-line absolute left-0 right-0 z-10 h-0.5 bg-gradient-to-r from-transparent via-indigo-600 to-transparent shadow-[0_0_6px_#4F46E5] pointer-events-none' />
                    )}

                    {checkoutData?.qrCode ? (
                      <div
                        className={`relative transition-all duration-300 ${
                          isExpired
                            ? 'blur-[6px] opacity-20 grayscale pointer-events-none select-none'
                            : ''
                        }`}
                      >
                        <QRCodeSVG
                          value={checkoutData.qrCode}
                          size={168}
                          level='M'
                          includeMargin={false}
                        />
                        {/* NexSpace Logo Center Embed */}
                        <div className='absolute inset-0 m-auto flex h-7 w-7 items-center justify-center rounded-md border border-slate-200 bg-white p-0.5 shadow-xs z-20 pointer-events-none'>
                          <NexSpaceMark className='h-5 w-5' />
                        </div>
                      </div>
                    ) : (
                      <div className='flex flex-col items-center justify-center gap-2 text-muted-foreground text-xs'>
                        <Spinner className='h-6 w-6 text-primary' />
                        <span><UiText value={"Đang nạp mã QR..."} /></span>
                      </div>
                    )}

                    {/* Expired Overlay over the QR Code */}
                    {isExpired && (
                      <div className='absolute inset-0 z-30 flex flex-col items-center justify-center p-3 text-center bg-background/85 backdrop-blur-[2px] rounded-xl border border-destructive/20 shadow-inner'>
                        <div className='h-11 w-11 rounded-full bg-destructive/10 text-destructive flex items-center justify-center mb-1.5 ring-4 ring-destructive/10'>
                          <AlertTriangle className='h-5 w-5' />
                        </div>
                        <span className='text-xs font-bold text-destructive leading-tight'><UiText value={"Mã QR đã hết hạn"} /></span>
                        <span className='text-[10px] text-muted-foreground mt-1 line-clamp-2 px-1 leading-snug'><UiText value={"Thời gian giữ chỗ đã kết thúc. Vị trí đã được giải phóng tự động."} /></span>
                      </div>
                    )}
                  </div>

                  {/* Micro Status Bar */}
                  <div className='z-10 flex w-full items-center justify-center gap-1.5 border-t border-slate-100 pt-1.5 mt-2'>
                    {isExpired ? (
                      <>
                        <span className='bg-destructive h-1.5 w-1.5 rounded-full' />
                        <span className='font-mono text-[10px] font-semibold text-destructive'><UiText value={"Phiên giao dịch đã đóng"} /></span>
                      </>
                    ) : (
                      <>
                        <span className='pulse-glow bg-indigo-600 h-1.5 w-1.5 rounded-full' />
                        <span className='font-mono text-[10px] font-semibold text-indigo-600'><UiText value={"Đang chờ tín hiệu chuyển khoản..."} /></span>
                      </>
                    )}
                  </div>
                </div>

                {/* Instruction / Warning */}
                {isExpired ? (
                  <div className='mt-2.5 px-2.5 py-1.5 rounded-lg bg-destructive/10 border border-destructive/20 text-center w-full'>
                    <p className='text-destructive text-[11px] font-medium leading-tight flex items-center justify-center gap-1.5'>
                      <Ban className='h-3.5 w-3.5 shrink-0' />
                      <span><UiText value={"Vui lòng không quét mã hoặc chuyển tiền cho đơn đã hết hạn."} /></span>
                    </p>
                  </div>
                ) : (
                  <p className='text-muted-foreground mt-2 px-1 text-center text-[11px] leading-tight'><UiText value={"Mở ứng dụng ngân hàng ("} /><strong className='text-foreground font-medium'><UiText value={"Vietcombank, MB, Techcombank"} /></strong><UiText value={") hoặc "} /><strong className='text-foreground font-medium'><UiText value={"MoMo"} /></strong><UiText value={" quét mã để thanh toán tự động."} /></p>
                )}
              </div>

              {/* 4. Manual Transfer Information Panel */}
              <div
                className={`rounded-xl border border-border/80 bg-muted/30 p-3 space-y-2 text-xs transition-opacity ${
                  isExpired ? 'opacity-40 grayscale select-none pointer-events-none' : ''
                }`}
              >
                <div className='text-[10px] font-semibold text-muted-foreground uppercase tracking-wider flex flex-wrap items-center justify-between gap-1'>
                  <span><UiText value={"Thông tin chuyển khoản thủ công"} /></span>
                  <span className='text-[10px] text-emerald-600 font-normal lowercase'>
                    {isExpired ? (<UiText value={"Đã vô hiệu hóa"} />) : (<UiText value={"Tự động đối soát 24/7"} />)}
                  </span>
                </div>

                <div className='grid grid-cols-1 sm:grid-cols-2 gap-2 pt-1'>
                  <div className='min-w-0'>
                    <span className='text-[10px] text-muted-foreground block'><UiText value={"Ngân hàng"} /></span>
                    <span className='font-semibold text-foreground text-xs break-words'>
                      {checkoutData?.bankName || 'MBBank'}
                    </span>
                  </div>
                  <div className='min-w-0'>
                    <span className='text-[10px] text-muted-foreground block'><UiText value={"Số tài khoản"} /></span>
                    <div className='flex items-center gap-1 min-w-0'>
                      <span className='font-mono font-bold text-foreground text-xs break-all'>
                        {checkoutData?.accountNumber || '0987654321'}
                      </span>
                      <button
                        type='button'
                        onClick={() =>
                          handleCopy(checkoutData?.accountNumber || '0987654321', 'accountNumber')
                        }
                        className='text-muted-foreground hover:text-foreground cursor-pointer shrink-0'
                        title={uiCopy("Sao chép số tài khoản")}
                      >
                        {copiedField === 'accountNumber' ? (
                          <Check className='h-3 w-3 text-emerald-600' />
                        ) : (
                          <Copy className='h-3 w-3' />
                        )}
                      </button>
                    </div>
                  </div>
                </div>

                <div className='grid grid-cols-1 sm:grid-cols-2 gap-2 pt-1.5 border-t border-border/40'>
                  <div className='min-w-0'>
                    <span className='text-[10px] text-muted-foreground block'><UiText value={"Chủ tài khoản"} /></span>
                    <span className='font-semibold text-foreground text-xs uppercase break-words'>
                      {checkoutData?.accountName || 'NEXSPACE TECHNOLOGIES'}
                    </span>
                  </div>
                  <div className='min-w-0'>
                    <span className='text-[10px] text-muted-foreground block'><UiText value={"Số tiền"} /></span>
                    <div className='flex items-center gap-1'>
                      <span className='font-mono font-bold text-primary text-xs'>
                        {displayVndAmount}
                      </span>
                      <button
                        type='button'
                        onClick={() => handleCopy(String(checkoutData?.amount || 255000), 'amount')}
                        className='text-muted-foreground hover:text-foreground cursor-pointer'
                        title={uiCopy("Sao chép số tiền")}
                      >
                        {copiedField === 'amount' ? (
                          <Check className='h-3 w-3 text-emerald-600' />
                        ) : (
                          <Copy className='h-3 w-3' />
                        )}
                      </button>
                    </div>
                  </div>
                </div>

                <div className='pt-1.5 border-t border-border/40'>
                  <span className='text-[10px] text-muted-foreground block'><UiText value={"Nội dung chuyển khoản (bắt buộc)"} /></span>
                  <div className='flex items-center justify-between bg-amber-500/10 border border-amber-500/20 rounded-md px-2 py-1 mt-0.5'>
                    <span className='font-mono font-bold text-amber-700 dark:text-amber-400 text-xs'>
                      {checkoutData?.description || 'NX8821'}
                    </span>
                    <button
                      type='button'
                      onClick={() =>
                        handleCopy(checkoutData?.description || 'NX8821', 'description')
                      }
                      className='text-amber-700 dark:text-amber-400 hover:opacity-80 cursor-pointer'
                      title={uiCopy("Sao chép nội dung")}
                    >
                      {copiedField === 'description' ? (
                        <Check className='h-3 w-3 text-emerald-600' />
                      ) : (
                        <Copy className='h-3 w-3' />
                      )}
                    </button>
                  </div>
                  <p className='text-[10px] text-amber-600 dark:text-amber-400 mt-1 leading-tight'><UiText value={"* Vui lòng giữ nguyên nội dung chuyển khoản để hệ thống tự động xác nhận đơn tức thì."} /></p>
                </div>
              </div>

              {/* Active Payment Check Action & Expired Action Control Buttons */}
              {!isExpired && checkoutData?.bookingId && (
                <div className='pt-1'>
                  <Button
                    type='button'
                    onClick={() => void handleCheckPaymentStatus()}
                    disabled={isCheckingPaymentStatus}
                    className='w-full cursor-pointer h-10 text-xs font-semibold shadow-sm bg-emerald-600 hover:bg-emerald-500 text-white flex items-center justify-center gap-2'
                  >
                    {isCheckingPaymentStatus ? (
                      <>
                        <Loader2 className='h-3.5 w-3.5 animate-spin' />
                        <span><UiText value={"Đang kiểm tra trạng thái thanh toán..."} /></span>
                      </>
                    ) : (
                      <>
                        <RefreshCw className='h-3.5 w-3.5' />
                        <span><UiText value={"Tôi đã thanh toán — Kiểm tra ngay"} /></span>
                      </>
                    )}
                  </Button>
                </div>
              )}
              {isExpired && (
                <div className='space-y-2 pt-1'>
                  <Button
                    type='button'
                    onClick={() => {
                      handleOpenChange(false);
                      navigate({ to: '/workspaces/my-bookings' });
                    }}
                    className='w-full cursor-pointer h-10 text-xs font-semibold shadow-md bg-destructive text-destructive-foreground hover:bg-destructive/90 flex items-center justify-center gap-2'
                  >
                    <span><UiText value={"Xem danh sách đơn đặt chỗ của tôi"} /></span>
                  </Button>
                </div>
              )}

              {/* Security Footnote */}
              <div className='border-border/60 flex items-center justify-center gap-2 border-t pt-2 text-[11px] text-muted-foreground'>
                <ShieldCheck className='h-3.5 w-3.5 text-emerald-600 shrink-0' />
                <span>
                  <strong className='text-foreground font-medium'><UiText value={"Mã hóa 256-bit SSL"} /></strong><UiText value={" • Xác nhận đơn tự động qua Webhook"} /></span>
              </div>
            </>
          )}
        </div>

        {/* Modal Bottom Strip: Compliance & Dismiss */}
        <div className='bg-muted/40 border-border/60 shrink-0 space-y-1 border-t px-4 py-2.5 text-center'>
          <div className='text-muted-foreground flex items-center justify-center gap-1 text-[10px]'>
            <Shield className='h-3 w-3' />
            <span><UiText value={"Được bảo vệ bởi PayOS & Napas 24/7 • Đạt chứng nhận SOC-2 Type II"} /></span>
          </div>
        </div>
      </DialogContent>
    </Dialog>
  );
}
