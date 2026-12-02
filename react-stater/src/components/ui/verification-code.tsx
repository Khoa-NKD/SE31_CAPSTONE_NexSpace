import CodeSlots, { type CodeSlotsProps } from '@/components/react-bits/CodeSlots';
/** Visual-only OTP adapter: validation and submission remain owned by the caller. */
export function VerificationCode(
  props: Pick<
    CodeSlotsProps,
    'value' | 'onChange' | 'disabled' | 'ariaLabel' | 'status' | 'autoFocus'
  >
) {
  return (
    <div className='max-w-full overflow-x-auto pb-1'>
      <CodeSlots
        length={6}
        slotSize={34}
        gap={5}
        accentColor='var(--primary)'
        inkColor='var(--foreground)'
        slotColor='var(--muted)'
        digitColor='var(--primary-foreground)'
        dangerColor='var(--destructive)'
        {...props}
      />
    </div>
  );
}
