
import { UiText } from '@/components/ui/ui-text';
import { useOrganizerCopy } from '@/hooks/use-organizer-copy';
import { ShieldCheck, History, QrCode } from '@/components/ui/hugeicons';

export function SeatsReassuranceBar() {
  const c=useOrganizerCopy();
  return (
    <div className='bg-card border-border shadow-xs grid grid-cols-1 gap-4 rounded-xl border p-4 sm:p-5 md:grid-cols-3'>
      {/* Col 1: PayOS */}
      <div className='flex items-center gap-3'>
        <div className='bg-emerald-50 dark:bg-emerald-500/20 text-emerald-700 dark:text-emerald-400 flex h-10 w-10 shrink-0 items-center justify-center rounded-lg'>
          <ShieldCheck className='h-5 w-5' />
        </div>
        <div>
          <h3 className='text-foreground text-sm font-semibold'><UiText value={"PayOS Secure Payment"} /></h3>
          <p className='text-muted-foreground text-xs'><UiText value={"Encrypted 256-bit instant settlement"} /></p>
        </div>
      </div>

      {/* Col 2: {c('Cancellation policy','Chính sách hủy')} */}
      <div className='border-border/60 flex items-center gap-3 border-t pt-3 md:border-t-0 md:border-l md:pt-0 md:pl-4'>
        <div className='bg-primary/10 text-primary flex h-10 w-10 shrink-0 items-center justify-center rounded-lg'>
          <History className='h-5 w-5' />
        </div>
        <div>
          <h3 className='text-foreground text-sm font-semibold'><UiText value={"Free Cancellation"} /></h3>
          <p className='text-muted-foreground text-xs'>
            {c('See the applicable policy before payment','Xem chính sách áp dụng trước khi thanh toán')}
          </p>
        </div>
      </div>

      {/* Col 3: Instant QR Smart-Lock */}
      <div className='border-border/60 flex items-center gap-3 border-t pt-3 md:border-t-0 md:border-l md:pt-0 md:pl-4'>
        <div className='bg-amber-500/10 text-amber-600 dark:text-amber-400 flex h-10 w-10 shrink-0 items-center justify-center rounded-lg'>
          <QrCode className='h-5 w-5' />
        </div>
        <div>
          <h3 className='text-foreground text-sm font-semibold'><UiText value={"Instant QR Smart-Lock"} /></h3>
          <p className='text-muted-foreground text-xs'><UiText value={"Direct mobile turnstile & door access"} /></p>
        </div>
      </div>
    </div>
  );
}

