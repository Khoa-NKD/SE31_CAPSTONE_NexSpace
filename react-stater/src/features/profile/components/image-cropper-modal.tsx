
import { UiText, useUiString } from '@/components/ui/ui-text';
import React, { useState, useRef, useCallback, useEffect } from 'react';
import {
  Dialog,
  DialogContent,
  DialogDescription,
  DialogHeader,
  DialogTitle,
  DialogFooter
} from '@/components/ui/dialog';
import { Button } from '@/components/ui/button';
import { Slider } from '@/components/ui/slider';
import {
  ZoomIn,
  ZoomOut,
  RotateCw,
  RotateCcw,
  Crop,
  Check,
  Zap
} from '@/components/ui/hugeicons';
import { toast } from '@/lib/toast';

export type CropShape = 'circle';

interface ImageCropperModalProps {
  open: boolean;
  onOpenChange: (open: boolean) => void;
  imageSrc: string | null;
  fileName?: string;
  onCropComplete: (croppedFile: File, previewUrl: string, autoSave?: boolean) => void;
}

const MAX_VIEWPORT_SIZE = 340; // Kích thước viewport tối đa hiển thị (px)
const EXPORT_SIZE = 320; // Kích thước xuất chuẩn tối ưu cho avatar sắc nét (Retina) và siêu nhẹ (~15-25KB)
const CROP_RATIO = 0.84; // Vùng cắt tròn chiếm 84% viewport (bán kính = 42%)

export function ImageCropperModal({
  open,
  onOpenChange,
  imageSrc,
  fileName = 'avatar.png',
  onCropComplete
}: ImageCropperModalProps) {
  const uiCopy = useUiString();
  const [viewportSize, setViewportSize] = useState<number>(MAX_VIEWPORT_SIZE);
  const [zoom, setZoom] = useState<number>(1);
  const [rotation, setRotation] = useState<number>(0);
  const [pan, setPan] = useState<{ x: number; y: number }>({ x: 0, y: 0 });
  const [isDragging, setIsDragging] = useState<boolean>(false);
  const [dragStart, setDragStart] = useState<{ x: number; y: number }>({ x: 0, y: 0 });
  const [imageLoaded, setImageLoaded] = useState<boolean>(false);
  const [naturalSize, setNaturalSize] = useState<{ width: number; height: number }>({ width: 0, height: 0 });

  const imgRef = useRef<HTMLImageElement>(null);
  const containerRef = useRef<HTMLDivElement>(null);

  useEffect(() => {
    if (typeof window === 'undefined') return;
    const updateSize = () => {
      const next = Math.max(220, Math.min(MAX_VIEWPORT_SIZE, window.innerWidth - 72));
      setViewportSize(next);
    };
    updateSize();
    window.addEventListener('resize', updateSize);
    return () => window.removeEventListener('resize', updateSize);
  }, []);

  const cropDiameter = viewportSize * CROP_RATIO;

  // Tính kích thước cơ sở để ảnh luôn luôn bao phủ (COVER) kín toàn bộ vòng tròn cắt
  const aspect = naturalSize.width > 0 && naturalSize.height > 0
    ? naturalSize.width / naturalSize.height
    : 1;

  let baseWidth = cropDiameter;
  let baseHeight = cropDiameter;
  if (aspect >= 1) {
    // Ảnh ngang hoặc vuông: chiều cao bằng đường kính, chiều rộng mở rộng theo tỉ lệ
    baseHeight = cropDiameter;
    baseWidth = cropDiameter * aspect;
  } else {
    // Ảnh dọc (như ảnh thẻ, chân dung): chiều rộng bằng đường kính, chiều cao mở rộng theo tỉ lệ
    baseWidth = cropDiameter;
    baseHeight = cropDiameter / aspect;
  }

  // Giới hạn kéo thả (Pan Clamping) để ảnh không bao giờ bị kéo hở khoảng trắng ngoài hình tròn
  const currentW = baseWidth * zoom;
  const currentH = baseHeight * zoom;
  const maxPanX = Math.max(0, (currentW - cropDiameter) / 2);
  const maxPanY = Math.max(0, (currentH - cropDiameter) / 2);

  const handleDialogChange = (isOpen: boolean) => {
    if (!isOpen) {
      setZoom(1);
      setRotation(0);
      setPan({ x: 0, y: 0 });
      setImageLoaded(false);
      setNaturalSize({ width: 0, height: 0 });
    }
    onOpenChange(isOpen);
  };

  const handleImageLoad = (e: React.SyntheticEvent<HTMLImageElement>) => {
    const target = e.currentTarget;
    const nw = target.naturalWidth || target.width;
    const nh = target.naturalHeight || target.height;
    setNaturalSize({ width: nw, height: nh });
    setImageLoaded(true);
  };

  // Xoay 90 độ
  const handleRotate = () => {
    setRotation((prev) => (prev + 90) % 360);
  };

  // Đặt lại căn giữa
  const handleReset = () => {
    setZoom(1);
    setRotation(0);
    setPan({ x: 0, y: 0 });
  };

  // Thay đổi zoom an toàn kèm kẹp biên độ pan
  const handleZoomChange = (newZoom: number) => {
    const clampedZoom = Math.min(Math.max(newZoom, 1), 3);
    setZoom(clampedZoom);
    const nextW = baseWidth * clampedZoom;
    const nextH = baseHeight * clampedZoom;
    const nextMaxX = Math.max(0, (nextW - cropDiameter) / 2);
    const nextMaxY = Math.max(0, (nextH - cropDiameter) / 2);
    setPan((prev) => ({
      x: Math.min(Math.max(prev.x, -nextMaxX), nextMaxX),
      y: Math.min(Math.max(prev.y, -nextMaxY), nextMaxY)
    }));
  };

  // Bắt đầu kéo thả (Pointer Down)
  const handlePointerDown = (e: React.PointerEvent<HTMLDivElement>) => {
    e.preventDefault();
    setIsDragging(true);
    setDragStart({ x: e.clientX - pan.x, y: e.clientY - pan.y });
    if (containerRef.current) {
      containerRef.current.setPointerCapture(e.pointerId);
    }
  };

  // Di chuyển ảnh (Pointer Move) kèm giới hạn kéo không lộ khoảng trắng
  const handlePointerMove = (e: React.PointerEvent<HTMLDivElement>) => {
    if (!isDragging) return;
    const rawX = e.clientX - dragStart.x;
    const rawY = e.clientY - dragStart.y;
    setPan({
      x: Math.min(Math.max(rawX, -maxPanX), maxPanX),
      y: Math.min(Math.max(rawY, -maxPanY), maxPanY)
    });
  };

  // Thả chuột (Pointer Up)
  const handlePointerUp = (e: React.PointerEvent<HTMLDivElement>) => {
    setIsDragging(false);
    if (containerRef.current && containerRef.current.hasPointerCapture(e.pointerId)) {
      containerRef.current.releasePointerCapture(e.pointerId);
    }
  };

  // Lăn chuột để zoom mượt
  const handleWheel = (e: React.WheelEvent<HTMLDivElement>) => {
    e.preventDefault();
    const zoomStep = 0.08;
    const next = e.deltaY < 0 ? zoom + zoomStep : zoom - zoomStep;
    handleZoomChange(next);
  };

  // Xuất ảnh đã crop bằng HTML5 Canvas hình tròn phủ kín 100% không bao giờ lộ viền trắng
  const performCrop = useCallback(
    (autoSave = false) => {
      if (!imgRef.current) return;

      try {
        const img = imgRef.current;
        const canvas = document.createElement('canvas');
        canvas.width = EXPORT_SIZE;
        canvas.height = EXPORT_SIZE;
        const ctx = canvas.getContext('2d');
        if (!ctx) return;

        ctx.imageSmoothingEnabled = true;
        ctx.imageSmoothingQuality = 'high';

        // 1. Áp dụng mặt nạ cắt hình tròn (Circle clip mask) khớp 100% canvas
        const cx = EXPORT_SIZE / 2;
        const cy = EXPORT_SIZE / 2;
        const radius = EXPORT_SIZE / 2;

        ctx.beginPath();
        ctx.arc(cx, cy, radius, 0, Math.PI * 2);
        ctx.closePath();
        ctx.clip();

        // 2. Tỉ lệ scale giữa vùng cắt viewport và canvas xuất ra
        const scaleToCanvas = EXPORT_SIZE / cropDiameter;

        ctx.save();
        ctx.translate(cx, cy);
        ctx.rotate((rotation * Math.PI) / 180);
        // Dịch chuyển pan theo chuẩn tọa độ canvas (độc lập với zoom)
        ctx.translate(pan.x * scaleToCanvas, pan.y * scaleToCanvas);
        // Phóng to theo zoom và tỉ lệ canvas
        ctx.scale(zoom * scaleToCanvas, zoom * scaleToCanvas);

        // Vẽ ảnh với kích thước cơ sở (COVER) căn đều quanh tâm
        ctx.drawImage(img, -baseWidth / 2, -baseHeight / 2, baseWidth, baseHeight);
        ctx.restore();

        // 3. Xuất file ảnh WebP siêu nhẹ với chất lượng 0.82 (~15-25KB, upload siêu tốc)
        const mimeType = 'image/webp';
        canvas.toBlob(
          (blob) => {
            if (!blob) {
              // Fallback sang JPEG nếu trình duyệt cũ không hỗ trợ WebP toBlob
              canvas.toBlob(
                (fallbackBlob) => {
                  if (!fallbackBlob) return;
                  const finalName = fileName.replace(/\.[^.]+$/, '.jpg');
                  const croppedFile = new File([fallbackBlob], finalName, {
                    type: 'image/jpeg',
                    lastModified: Date.now()
                  });
                  const previewUrl = URL.createObjectURL(fallbackBlob);
                  onCropComplete(croppedFile, previewUrl, autoSave);
                  onOpenChange(false);
                },
                'image/jpeg',
                0.85
              );
              return;
            }
            const finalName = fileName.replace(/\.[^.]+$/, '.webp');
            const croppedFile = new File([blob], finalName, {
              type: mimeType,
              lastModified: Date.now()
            });
            const previewUrl = URL.createObjectURL(blob);
            onCropComplete(croppedFile, previewUrl, autoSave);
            onOpenChange(false);
          },
          mimeType,
          0.82
        );
      } catch {
        toast.error('Lỗi khi xuất ảnh: Canvas bị hạn chế bảo mật bởi liên kết ngoài. Vui lòng tải ảnh về máy hoặc dùng chức năng proxy.');
      }
    },
    [zoom, rotation, pan, baseWidth, baseHeight, cropDiameter, fileName, onCropComplete, onOpenChange]
  );

  const gridOffset = cropDiameter / 6;

  return (
    <Dialog open={open} onOpenChange={handleDialogChange}>
      <DialogContent className='w-[calc(100vw-1.5rem)] sm:max-w-[440px] max-h-[90dvh] overflow-y-auto p-4 sm:p-5 gap-4'>
        <DialogHeader className='text-left pb-1'>
          <DialogTitle className='flex items-center gap-2 text-base font-semibold text-foreground'>
            <Crop className='w-4 h-4 text-indigo-600 dark:text-indigo-400 shrink-0' />
            <span><UiText value={"Cắt & Căn chỉnh ảnh đại diện"} /></span>
          </DialogTitle>
          <DialogDescription className='text-xs text-muted-foreground'><UiText value={"Kéo thả và phóng to để căn giữa khuôn mặt trong khung tròn chuẩn avatar."} /></DialogDescription>
        </DialogHeader>

        {/* Interactive Cropper Viewport */}
        <div
          ref={containerRef}
          onPointerDown={handlePointerDown}
          onPointerMove={handlePointerMove}
          onPointerUp={handlePointerUp}
          onPointerCancel={handlePointerUp}
          onWheel={handleWheel}
          className={`relative mx-auto max-w-full rounded-xl overflow-hidden bg-slate-950 border border-slate-800 shadow-inner select-none touch-none ${
            isDragging ? 'cursor-grabbing' : 'cursor-grab'
          }`}
          style={{ width: `${viewportSize}px`, height: `${viewportSize}px` }}
        >
          {/* Lớp hiển thị ảnh được biến đổi COVER */}
          {imageSrc && (
            <div
              className='absolute inset-0 flex items-center justify-center'
              style={{
                transform: `translate(${pan.x}px, ${pan.y}px) rotate(${rotation}deg)`,
                transformOrigin: 'center center',
                transition: isDragging ? 'none' : 'transform 0.08s ease-out'
              }}
            >
              <img
                ref={imgRef}
                src={imageSrc}
                alt={uiCopy("Crop preview")}
                onLoad={handleImageLoad}
                crossOrigin='anonymous'
                className='max-w-none pointer-events-none select-none'
                style={{
                  width: `${baseWidth * zoom}px`,
                  height: `${baseHeight * zoom}px`,
                  objectFit: 'fill'
                }}
              />
            </div>
          )}

          {/* Lớp phủ SVG: Mặt nạ làm tối vùng ngoài hình tròn + Lưới 3x3 trong khung cắt */}
          <svg
            className='absolute inset-0 pointer-events-none w-full h-full'
            viewBox={`0 0 ${viewportSize} ${viewportSize}`}
          >
            <defs>
              {/* Mask cho Hình tròn */}
              <mask id='mask-circle'>
                <rect width='100%' height='100%' fill='white' />
                <circle cx={viewportSize / 2} cy={viewportSize / 2} r={cropDiameter / 2} fill='black' />
              </mask>

              {/* Clip path để chỉ hiển thị lưới 3x3 bên trong khung tròn */}
              <clipPath id='clip-circle'>
                <circle cx={viewportSize / 2} cy={viewportSize / 2} r={cropDiameter / 2} />
              </clipPath>
            </defs>

            {/* Lớp phủ làm tối/mờ khu vực ngoài khung tròn */}
            <rect
              width='100%'
              height='100%'
              fill='rgba(15, 23, 42, 0.72)'
              mask='url(#mask-circle)'
            />

            {/* Lưới 3x3 căn chỉnh khuôn mặt bên trong hình tròn */}
            <g clipPath='url(#clip-circle)'>
              {/* 2 đường kẻ ngang */}
              <line
                x1='0'
                y1={viewportSize / 2 - gridOffset}
                x2={viewportSize}
                y2={viewportSize / 2 - gridOffset}
                stroke='rgba(255, 255, 255, 0.6)'
                strokeWidth='1'
              />
              <line
                x1='0'
                y1={viewportSize / 2 + gridOffset}
                x2={viewportSize}
                y2={viewportSize / 2 + gridOffset}
                stroke='rgba(255, 255, 255, 0.6)'
                strokeWidth='1'
              />
              {/* 2 đường kẻ dọc */}
              <line
                x1={viewportSize / 2 - gridOffset}
                y1='0'
                x2={viewportSize / 2 - gridOffset}
                y2={viewportSize}
                stroke='rgba(255, 255, 255, 0.6)'
                strokeWidth='1'
              />
              <line
                x1={viewportSize / 2 + gridOffset}
                y1='0'
                x2={viewportSize / 2 + gridOffset}
                y2={viewportSize}
                stroke='rgba(255, 255, 255, 0.6)'
                strokeWidth='1'
              />
            </g>

            {/* Đường viền khung tròn cắt ảnh */}
            <circle
              cx={viewportSize / 2}
              cy={viewportSize / 2}
              r={cropDiameter / 2}
              fill='none'
              stroke='rgba(255, 255, 255, 0.9)'
              strokeWidth='1.5'
            />
          </svg>
        </div>

        {/* Thanh điều khiển Zoom & Rotate */}
        <div className='flex items-center gap-3 px-1'>
          <ZoomOut className='w-4 h-4 text-muted-foreground shrink-0' />
          <Slider
            value={[zoom]}
            min={1}
            max={3}
            step={0.05}
            onValueChange={(val) => handleZoomChange(val[0])}
            className='flex-1 cursor-pointer'
          />
          <ZoomIn className='w-4 h-4 text-muted-foreground shrink-0' />

          <Button
            type='button'
            variant='outline'
            size='icon-sm'
            onClick={handleRotate}
            title={uiCopy("Xoay 90 độ")}
            className='shrink-0 h-8 w-8 text-xs cursor-pointer'
          >
            <RotateCw className='w-3.5 h-3.5' />
          </Button>

          <Button
            type='button'
            variant='ghost'
            size='icon-sm'
            onClick={handleReset}
            title={uiCopy("Đặt lại vị trí")}
            className='shrink-0 h-8 w-8 text-xs text-muted-foreground cursor-pointer'
          >
            <RotateCcw className='w-3.5 h-3.5' />
          </Button>
        </div>

        {/* Action Buttons */}
        <DialogFooter className='flex flex-col-reverse sm:flex-row sm:items-center sm:justify-between pt-2 border-t border-border mt-1 gap-2'>
          <Button
            type='button'
            variant='outline'
            size='sm'
            onClick={() => onOpenChange(false)}
            className='text-xs w-full sm:w-auto'
          ><UiText value={"Hủy"} /></Button>

          <div className='flex flex-wrap items-center justify-end gap-2 w-full sm:w-auto'>
            <Button
              type='button'
              variant='outline'
              size='sm'
              onClick={() => performCrop(false)}
              disabled={!imageLoaded}
              className='text-xs flex items-center gap-1.5 cursor-pointer'
            >
              <Check className='w-3.5 h-3.5' />
              <span><UiText value={"Cắt & Xem lại"} /></span>
            </Button>

            <Button
              type='button'
              size='sm'
              onClick={() => performCrop(true)}
              disabled={!imageLoaded}
              className='bg-indigo-600 hover:bg-indigo-700 text-white text-xs flex items-center gap-1.5 shadow-sm cursor-pointer'
            >
              <Zap className='w-3.5 h-3.5' />
              <span><UiText value={"Cắt & Lưu ngay"} /></span>
            </Button>
          </div>
        </DialogFooter>
      </DialogContent>
    </Dialog>
  );
}

export default ImageCropperModal;
