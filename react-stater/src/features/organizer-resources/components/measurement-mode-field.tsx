import type { MeasurementMode } from '../api/floor-design';
import { useLanguage } from '@/features/landing/context/language-context';

/** Floor edits preserve all workspace and resource geometry. */
export function MeasurementModeField(_props: {
  value: MeasurementMode; onChange: (mode: MeasurementMode) => void; disabled?: boolean;
}) {
  const { language } = useLanguage();
  return <p className='rounded-xl border bg-muted/30 p-3 text-xs leading-relaxed text-muted-foreground'>
    {language === 'vi'
      ? 'Đổi biên tầng, giữ nguyên vị trí và kích thước ghế/phòng. Nếu bố trí vượt biên tầng mới, hệ thống sẽ chặn lưu.'
      : 'Resize the floor while keeping resource positions and dimensions. A layout that exceeds the new boundary cannot be saved.'}
  </p>;
}
