
import { UiText } from '@/components/ui/ui-text';
import { ImageIcon } from '@/components/ui/hugeicons';
import { WizardStepIntro } from './wizard-step-intro';
import { useLocation } from '@tanstack/react-router';
import { Spinner as Loader2 } from '@/components/ui/spinner';
import { useOrganizerCopy } from '@/hooks/use-organizer-copy';
import { getWizardValidationMessage } from '../utils/wizard-copy';
import React, { useState, useRef, useEffect } from 'react';
import { useRouter } from '@tanstack/react-router';
import {
  CloudUpload,
  FolderOpen,
  Star,
  Trash2,
  ChevronLeft,
  ChevronRight,
  Plus,
  Lightbulb,
  ArrowLeft,
  ArrowRight,
  Save,
  CheckCircle2,
  AlertCircle,
  Check,
  Eye
} from '@/components/ui/hugeicons';
import { Button } from '@/components/ui/button';
import { Badge } from '@/components/ui/badge';
import {
  Dialog,
  DialogContent,
  DialogDescription,
  DialogHeader,
  DialogTitle,
  DialogFooter
} from '@/components/ui/dialog';
import { toast } from '@/lib/toast';
import { showWizardSaveResult } from '../utils/wizard-save-notification';
import { useAuthStore } from '@/features/auth/store/auth-store';
import { WizardHeader } from './wizard-header';
import { WizardStepper } from './wizard-stepper';
import { useWizardStore } from '../store/wizard-store';
import { useWizardDraftSync } from '../hooks/use-wizard-draft-sync';
import { mediaGallerySchema } from '../schemas/wizard-schemas';
import type { MediaItem } from '../types/wizard';
import { workspaceService, workspaceQueryKeys } from '@/features/workspaces/api';
import { useQueryClient, useQuery } from '@tanstack/react-query';
import { isDurableMediaUrl } from '../utils/wizard-api-mapper';
import { workspaceMediaId } from '../utils/workspace-media-id';

export interface StepMediaGalleryViewProps {
  routeWorkspaceId?: string;
  routeMode?: 'create' | 'edit';
}

const pendingGalleryWrites = new Map<number, Promise<boolean>>();

export function StepMediaGalleryView({
  routeWorkspaceId,
  routeMode
}: StepMediaGalleryViewProps = {}) {
  const c = useOrganizerCopy();
  const router = useRouter();
  const queryClient = useQueryClient();
  const fileInputRef = useRef<HTMLInputElement>(null);
  const editing = (useLocation().search as Record<string, unknown>).mode === 'edit';
  const fileRefMap = useRef<Map<string, File>>(new Map());

  const {
    canonicalWorkspaceId,
    basicInfo,
    location,
    operatingHours,
    amenities,
    media,
    setMediaGallery,
    addMediaItem,
    updateMediaItem,
    removeMediaItem,
    setCoverPhoto,
    reorderMediaItems,
    saveDraft
  } = useWizardStore();
  const { saveDraftToServer, isSaving } = useWizardDraftSync();

  // Mode resolution:
  // If routeMode === 'create', strictly create mode (empty gallery, no server fetch).
  // If routeWorkspaceId exists, or if routeMode === 'edit' (with canonicalWorkspaceId), it is edit mode.
  const isExplicitCreate = routeMode === 'create';
  const hasRouteWsId = Boolean(routeWorkspaceId);
  const isEditMode =
    !isExplicitCreate && (hasRouteWsId || (routeMode === 'edit' && Boolean(canonicalWorkspaceId)));
  const activeWorkspaceId = isExplicitCreate
    ? undefined
    : routeWorkspaceId || (routeMode === 'edit' ? canonicalWorkspaceId : undefined);
  const numericWsId = activeWorkspaceId ? Number(activeWorkspaceId.replace(/\D/g, '')) : undefined;

  // Fetch existing media from backend if in edit mode
  const { data: backendMediaList, isLoading: isLoadingBackendMedia } = useQuery({
    queryKey: workspaceQueryKeys.media(numericWsId || 0),
    queryFn: () => workspaceService.getWorkspaceMedia(numericWsId!),
    enabled: isEditMode && Boolean(numericWsId),
    staleTime: 10 * 1000
  });

  const hasHydratedBackendRef = useRef(false);

  useEffect(() => {
    if (
      !isEditMode ||
      !backendMediaList ||
      hasHydratedBackendRef.current ||
      useWizardStore.getState().editMediaDirty
    )
      return;
    hasHydratedBackendRef.current = true;

    const mappedItems: MediaItem[] = backendMediaList.map((m) => ({
      id: String(m.id),
      url: m.url,
      name: `Photo #${m.id}`,
      caption: '',
      dimension: 'Standard High-Res',
      isCover: Boolean(m.cover ?? m.isCover),
      uploadStatus: 'uploaded' as const
    }));

    const coverItem = mappedItems.find((i) => i.isCover) || mappedItems[0];

    setMediaGallery({
      items: mappedItems,
      coverPhotoId: coverItem?.id || ''
    });
    useWizardStore.setState({ editMediaDirty: false });
  }, [isEditMode, backendMediaList, setMediaGallery]);

  // In create mode: clear any legacy mock photos so the gallery starts completely empty
  useEffect(() => {
    if (!isEditMode) {
      const hasMockPhotos = media.items.some(
        (item) => item.id.startsWith('media-') && item.url.includes('unsplash.com')
      );
      if (hasMockPhotos) {
        setMediaGallery({ items: [], coverPhotoId: '' });
      }
    }
  }, [isEditMode, media.items, setMediaGallery]);

  const [isDragging, setIsDragging] = useState(false);
  const [validationError, setValidationError] = useState<string | null>(null);
  const [isContinuing, setIsContinuing] = useState(false);
  const continuingRef = useRef(false);
  const [isCompletionModalOpen, setIsCompletionModalOpen] = useState(false);
  const [previewItem, setPreviewItem] = useState<MediaItem | null>(null);

  // Derived progress
  const uploadedCount = media.items.length;
  const recommendedMin = 5;
  const maxPhotos = 20;
  const progressPercent = Math.min(100, Math.round((uploadedCount / recommendedMin) * 100));

  const uploadFileItem = async (id: string, file: File) => {
    const actorId = useAuthStore.getState().user?.id;
    const stillEditingPhoto = () =>
      useAuthStore.getState().user?.id === actorId &&
      useWizardStore.getState().media.items.some((item) => item.id === id);
    try {
      useWizardStore.setState({ editMediaDirty: true });
      updateMediaItem(id, { uploadStatus: 'uploading', uploadError: undefined });
      const res = await workspaceService.uploadMedia(file, file.name);
      if (!stillEditingPhoto()) return;
      updateMediaItem(id, {
        url: res.url,
        uploadStatus: 'uploaded',
        uploadError: undefined
      });
      if (activeWorkspaceId) {
        await syncMediaToBackend(activeWorkspaceId);
      }
    } catch (err: unknown) {
      if (!stillEditingPhoto()) return;
      const msg = err instanceof Error ? err.message : 'Media upload failed';
      updateMediaItem(id, {
        uploadStatus: 'error',
        uploadError: msg
      });
      showWizardSaveResult('error', c('Upload failed', 'Tải ảnh thất bại'), `${file.name}: ${msg}`);
    }
  };

  const handleRetryUpload = (id: string) => {
    const file = fileRefMap.current.get(id);
    if (!file) {
      toast.error(c('Cannot Retry', 'Không thể thử lại'), {
        description: 'File reference is not in memory. Please select the file again.'
      });
      return;
    }
    void uploadFileItem(id, file);
  };

  const handleFileSelect = (files: FileList | null) => {
    if (!files || files.length === 0) return;

    if (uploadedCount + files.length > maxPhotos) {
      toast.error(c('Upload Limit Exceeded', 'Vượt giới hạn tải ảnh'), {
        description: `You can upload up to ${maxPhotos} photos total. Please select fewer images.`
      });
      return;
    }

    const acceptedTypes = ['image/png', 'image/jpeg', 'image/webp'];
    const maxSizeBytes = 5 * 1024 * 1024; // 5MB limit (BR-37)

    const filesToUpload: { id: string; file: File }[] = [];
    let addedCount = 0;
    Array.from(files).forEach((file) => {
      if (!acceptedTypes.includes(file.type)) {
        toast.error(c('Invalid File Type', 'Định dạng tệp không hợp lệ'), {
          description: `${file.name} is not a supported format (PNG, JPG, WebP).`
        });
        return;
      }

      if (file.size > maxSizeBytes) {
        toast.error(c('File Too Large', 'Tệp quá lớn'), {
          description: `${file.name} exceeds 5MB limit (BR-37). Please select an image under 5MB.`
        });
        return;
      }

      const objectUrl = URL.createObjectURL(file);
      const isFirst = media.items.length === 0 && addedCount === 0;
      const itemId = `media-local-${Date.now()}-${Math.random().toString(36).substring(2, 7)}`;

      fileRefMap.current.set(itemId, file);

      const newItem: MediaItem = {
        id: itemId,
        url: objectUrl,
        name: file.name,
        dimension: 'High-Res Image',
        caption: file.name.replace(/\.[^/.]+$/, ''),
        size: file.size,
        isCover: isFirst,
        uploadStatus: 'uploading'
      };

      addMediaItem(newItem);
      filesToUpload.push({ id: itemId, file });
      addedCount++;
    });

    if (addedCount > 0) {
      setValidationError(null);
      for (const item of filesToUpload) {
        void uploadFileItem(item.id, item.file);
      }
    }

    if (fileInputRef.current) {
      fileInputRef.current.value = '';
    }
  };

  const handleDragOver = (e: React.DragEvent) => {
    e.preventDefault();
    setIsDragging(true);
  };

  const handleDragLeave = () => {
    setIsDragging(false);
  };

  const handleDrop = (e: React.DragEvent) => {
    e.preventDefault();
    setIsDragging(false);
    handleFileSelect(e.dataTransfer.files);
  };

  const handleDeletePhoto = (id: string) => {
    useWizardStore.setState({ editMediaDirty: true });
    fileRefMap.current.delete(id);
    removeMediaItem(id);
    if (activeWorkspaceId) {
      void syncMediaToBackend(activeWorkspaceId);
    }
  };

  const handleSetCover = (id: string) => {
    useWizardStore.setState({ editMediaDirty: true });
    setCoverPhoto(id);
    if (activeWorkspaceId) {
      void syncMediaToBackend(activeWorkspaceId);
    }
  };

  const handleMove = (index: number, direction: 'left' | 'right') => {
    useWizardStore.setState({ editMediaDirty: true });
    const toIndex = direction === 'left' ? index - 1 : index + 1;
    reorderMediaItems(index, toIndex);
    if (activeWorkspaceId) {
      void syncMediaToBackend(activeWorkspaceId);
    }
  };

  // Each sync replaces the gallery. Read the latest selection after earlier writes finish.
  const syncMediaToBackend = async (workspaceIdStr?: string | number): Promise<boolean> => {
    if (editing) {
      useWizardStore.setState({ editMediaDirty: true });
      return true;
    }
    const wsId = workspaceMediaId(workspaceIdStr ?? activeWorkspaceId);
    if (!wsId) {
      const message = c('Save the workspace draft before saving photos.', 'Lưu bản nháp trước khi lưu ảnh.');
      setValidationError(message);
      return false;
    }

    const actorId = useAuthStore.getState().user?.id;
    const isCurrentGallery = () => useAuthStore.getState().user?.id === actorId &&
      workspaceMediaId(useWizardStore.getState().canonicalWorkspaceId) === wsId;
    const write = async () => {
      if (!isCurrentGallery()) return false;
      const currentMedia = useWizardStore.getState().media;
      const durableItems = currentMedia.items.filter((item) => isDurableMediaUrl(item.url));
      const cover = durableItems.find((item) => item.id === currentMedia.coverPhotoId) ?? durableItems[0];

      const items = durableItems.map((item, index) => ({
        url: item.url,
        isCover: item === cover,
        displayOrder: index,
        mediaType: 'IMAGE' as const
      }));

      try {
        const saved = await workspaceService.syncWorkspaceMedia(wsId, { items });
        queryClient.setQueryData(workspaceQueryKeys.media(wsId), saved);
        if (!isCurrentGallery()) return false;
        if (useWizardStore.getState().media === currentMedia &&
            durableItems.length === currentMedia.items.length) {
          useWizardStore.setState({ editMediaDirty: false });
        }
        setValidationError(null);
        return true;
      } catch (err: unknown) {
        if (isCurrentGallery()) {
          setValidationError(err instanceof Error ? err.message : c(
            'Could not save the gallery. Please retry.', 'Chưa lưu được thư viện ảnh. Vui lòng thử lại.'
          ));
        }
        return false;
      }
    };
    const pending = (pendingGalleryWrites.get(wsId) ?? Promise.resolve(true)).then(write);
    pendingGalleryWrites.set(wsId, pending);
    try {
      return await pending;
    } finally {
      if (pendingGalleryWrites.get(wsId) === pending) pendingGalleryWrites.delete(wsId);
    }
  };

  const handleSaveDraft = async () => {
    if (continuingRef.current) return;
    continuingRef.current = true;
    setIsContinuing(true);
    try {
      if (
        media.items.some(
          (item) => item.uploadStatus === 'uploading' || item.uploadStatus === 'error'
        )
      ) {
        setValidationError(c('Finish uploading or resolve failed photos before saving.',
          'Hoàn tất tải ảnh hoặc xử lý ảnh lỗi trước khi lưu.'));
        return;
      }
      if (editing) {
        await saveDraftToServer({ commitEdit: true });
        return;
      }
      saveDraft();
      const targetId = activeWorkspaceId || canonicalWorkspaceId ||
        (await saveDraftToServer({ silent: true }))?.id;
      if (targetId && await syncMediaToBackend(targetId)) {
        showWizardSaveResult('success', c('Draft saved', 'Đã lưu bản nháp'));
      }
    } finally {
      continuingRef.current = false;
      setIsContinuing(false);
    }
  };

  const handleBack = () => {
    saveDraft();
    router.navigate({
      to: '/dashboard/organizer/workspaces/create/amenities',
      search: (prev) => prev
    });
  };

  const handleCompleteReview = async (e: React.FormEvent) => {
    e.preventDefault();
    if (continuingRef.current) return;

    if (media.items.some((i) => i.uploadStatus === 'uploading')) {
      toast.error(c('Upload in Progress', 'Đang tải ảnh'), {
        description: c(
          'Please wait for all photo uploads to finish before completing.',
          'Vui lòng chờ tải xong tất cả ảnh trước khi tiếp tục.'
        )
      });
      return;
    }

    if (media.items.some((i) => i.uploadStatus === 'error')) {
      toast.error(c('Upload Incomplete', 'Chưa tải ảnh xong'), {
        description: 'One or more photos failed to upload. Please retry or remove them.'
      });
      return;
    }

    if (media.items.some((item) => !isDurableMediaUrl(item.url))) {
      const err =
        'Uploaded photos are still in local preview mode. Please wait for upload to complete.';
      setValidationError(err);
      return;
    }

    const result = mediaGallerySchema.safeParse(media);
    if (!result.success) {
      const err =
        result.error.issues[0]?.message ||
        'Please add at least 1 photo for your workspace gallery.';
      setValidationError(err);
      return;
    }

    setValidationError(null);
    continuingRef.current = true;
    setIsContinuing(true);
    try {
      saveDraft();
      let targetId = activeWorkspaceId || canonicalWorkspaceId;
      if (!targetId) {
        const updated = await saveDraftToServer({ silent: true });
        if (!updated) return;
        targetId = String(updated.id);
      }
      if (!(await syncMediaToBackend(targetId))) return;
      await router.navigate({
        to: '/dashboard/organizer/workspaces/create/review',
        search: (prev) => ({ ...prev, id: String(targetId) })
      });
    } catch (err) {
      const message =
        err instanceof Error
          ? err.message
          : c('Unable to continue. Please retry.', 'Không thể tiếp tục. Vui lòng thử lại.');
      setValidationError(message);
    } finally {
      continuingRef.current = false;
      setIsContinuing(false);
    }
  };

  return (
    <div className='wizard-shell wizard-media'>
      <div>
        {/* Hidden File Input */}
        <input
          ref={fileInputRef}
          type='file'
          accept='image/png,image/jpeg,image/webp'
          multiple
          className='hidden'
          onChange={(e) => handleFileSelect(e.target.files)}
          aria-label={c('Upload workspace photos', 'Tải ảnh không gian lên')}
        />

        {/* Wizard Header Bar */}
        <WizardHeader currentStep={6} />

        {/* Wizard Stepper */}
        <WizardStepper currentStep={6} />

        <WizardStepIntro
          icon={ImageIcon}
          title={c('Photos and cover image', 'Thư viện ảnh')}
          description={c(
            'Show your workspace clearly and choose a strong cover image.',
            'Thể hiện không gian qua ảnh rõ nét và chọn ảnh bìa nổi bật.'
          )}
        />
        {validationError && (
          <div className='mb-6 p-4 rounded-xl bg-destructive/10 border border-destructive/20 text-destructive flex items-start gap-3 text-xs sm:text-sm'>
            <AlertCircle className='size-5 shrink-0 mt-0.5' />
            <div>
              <p className='font-semibold'>{c('Gallery Incomplete', 'Thư viện ảnh chưa đầy đủ')}</p>
              <p className='mt-0.5 text-xs opacity-90'>
                {getWizardValidationMessage(validationError, c)}
              </p>
            </div>
          </div>
        )}

        <div className='space-y-6'>
          {/* CARD 1: Upload Dropzone Container */}
          <div className='bg-card rounded-xl border border-border p-5 sm:p-6 shadow-2xs'>
            <div
              role='button'
              tabIndex={0}
              onDragOver={handleDragOver}
              onDragLeave={handleDragLeave}
              onDrop={handleDrop}
              onClick={() => fileInputRef.current?.click()}
              onKeyDown={(e) => {
                if (e.key === ' ' || e.key === 'Enter') {
                  e.preventDefault();
                  fileInputRef.current?.click();
                }
              }}
              className={`border-2 border-dashed rounded-xl p-5 sm:p-6 text-center cursor-pointer transition-all flex flex-col items-center group ${
                isDragging
                  ? 'border-primary/25 bg-primary/5 bg-primary/5 scale-[1.005]'
                  : 'border-border hover:border-primary hover:bg-muted/40 bg-muted/20'
              }`}
            >
              {/* Upload Icon */}
              <div className='size-11 rounded-xl bg-primary/5 bg-primary/5 border border-primary/25 border-primary/25 flex items-center justify-center text-primary mb-3.5 group-hover:scale-105 transition-transform'>
                <CloudUpload className='size-5' />
              </div>

              {/* Main & Subtext */}
              <h3 className='text-sm sm:text-base font-semibold text-foreground mb-1'>
                {c(
                  'Click to upload or drag and drop high-resolution photos',
                  'Nhấn để chọn hoặc kéo thả ảnh chất lượng cao'
                )}
              </h3>
              <p className='text-xs text-muted-foreground max-w-lg mb-5'>
                {c(
                  'PNG, JPG or WebP up to 5MB each (BR-37). Minimum 1920×1080px recommended. High-quality photos increase booking conversion.',
                  'PNG, JPG hoặc WebP, tối đa 5 MB mỗi ảnh. Nên dùng ảnh từ 1920 × 1080 px để khách xem rõ không gian.'
                )}
              </p>

              {/* Requirement Tracker Bar */}
              <div className='w-full max-w-sm mb-5 p-3 rounded-lg bg-card border border-border shadow-2xs'>
                <div className='flex items-center justify-between mb-2'>
                  <span
                    className={`inline-flex items-center px-2 py-0.5 rounded text-[11px] font-semibold ${
                      uploadedCount >= recommendedMin
                        ? 'bg-emerald-50 dark:bg-emerald-950/50 text-emerald-700 dark:text-emerald-400 border border-emerald-200 dark:border-emerald-800'
                        : 'bg-amber-50 dark:bg-amber-950/50 text-amber-800 dark:text-amber-400 border border-amber-200 dark:border-amber-800'
                    }`}
                  >
                    {uploadedCount >= recommendedMin ? (<>{uploadedCount}<UiText value={" ảnh đã tải · Đạt gợi ý"} /></>) : (<>{uploadedCount}<UiText value={" ảnh đã tải · Gợi ý từ "} />{recommendedMin}<UiText value={" ảnh"} /></>)}
                  </span>
                  <span className='text-xs font-bold text-foreground'>{progressPercent}%</span>
                </div>
                <div className='w-full h-1.5 bg-muted rounded-full overflow-hidden'>
                  <div
                    className={`h-full rounded-full transition-all duration-300 ${
                      uploadedCount >= recommendedMin ? 'bg-emerald-500' : 'bg-amber-500'
                    }`}
                    style={{ width: `${progressPercent}%` }}
                  />
                </div>
              </div>

              {/* Action Button */}
              <Button
                type='button'
                variant='outline'
                size='sm'
                className='border-border bg-card hover:bg-muted text-foreground text-xs gap-2 shadow-2xs pointer-events-none'
              >
                <FolderOpen className='size-4 text-muted-foreground' />
                <span>{c('Browse Files', 'Chọn ảnh')}</span>
              </Button>
            </div>
          </div>

          {/* CARD 2: Photo Gallery Manager */}
          <div className='bg-card rounded-xl border border-border p-5 sm:p-6 shadow-2xs'>
            {/* Section Header */}
            <div className='flex flex-col sm:flex-row sm:items-center justify-between pb-4 border-b border-border mb-6 gap-2'>
              <div>
                <div className='flex flex-wrap items-center gap-2'>
                  <h2 className='text-sm sm:text-base font-bold text-foreground'>
                    {c('Uploaded Media (', 'Ảnh đã tải lên (')}
                    {uploadedCount})
                  </h2>
                  <span className='px-2 py-0.5 rounded-full bg-muted text-muted-foreground text-xs font-semibold'>
                    {uploadedCount} / {maxPhotos}
                  </span>
                  {isEditMode && numericWsId ? (
                    <Badge
                      variant='outline'
                      className='border-primary/25 bg-primary/5 text-primary border-primary/25 bg-primary/5 text-primary text-[11px]'
                    >
                      {c('Editing workspace #', 'Chỉnh sửa không gian #')}
                      {numericWsId}
                    </Badge>
                  ) : (
                    <Badge
                      variant='outline'
                      className='border-border bg-muted/40 text-muted-foreground text-[11px]'
                    >
                      {c('Create a new workspace', 'Tạo mới không gian')}
                    </Badge>
                  )}
                </div>
                <p className='text-xs text-muted-foreground mt-0.5'>
                  {c(
                    'The first photo or starred photo serves as the primary marketplace cover.',
                    'Ảnh đầu tiên hoặc ảnh được đánh dấu sao sẽ dùng làm ảnh bìa.'
                  )}
                </p>
              </div>

              <div className='text-xs text-muted-foreground flex items-center gap-1.5'>
                <Star className='size-3.5 fill-amber-400 text-amber-500' />
                <span>{c('1 designated cover photo', '1 ảnh được chọn làm ảnh bìa')}</span>
              </div>
            </div>

            {/* Content: Loading State vs Empty State vs Grid */}
            {isLoadingBackendMedia ? (
              <div className='flex flex-col items-center justify-center py-12 text-center text-muted-foreground border-2 border-dashed border-border rounded-xl'>
                <Loader2 className='size-8 text-primary mb-3' />
                <p className='text-sm font-medium'>
                  {c('Loading existing workspace photos...', 'Đang tải ảnh không gian hiện có...')}
                </p>
                <p className='text-xs text-muted-foreground mt-1'>
                  {c('Connecting to workspace #', 'Đang kết nối backend cho không gian #')}
                  {numericWsId}
                </p>
              </div>
            ) : media.items.length === 0 ? (
              <div className='flex flex-col items-center justify-center py-10 text-center border-2 border-dashed border-border rounded-xl p-6 bg-muted/10'>
                <div className='size-12 rounded-full bg-muted flex items-center justify-center text-muted-foreground mb-3'>
                  <FolderOpen className='size-6' />
                </div>
                <h4 className='text-sm sm:text-base font-semibold text-foreground mb-1'>
                  {c('No photos in your gallery yet', 'Chưa có ảnh nào trong thư viện')}
                </h4>
                <p className='text-xs text-muted-foreground max-w-sm mb-4 leading-relaxed'>
                  {isEditMode ? (<UiText value={"Không gian này hiện chưa có ảnh tải lên. Bạn có thể kéo thả vào khung ở trên hoặc bấm nút dưới đây để thêm ảnh."} />) : (<UiText value={"Không gian tạo mới chưa có ảnh nào. Hãy thêm ảnh chất lượng cao để hiển thị trên marketplace."} />)}
                </p>
                <Button
                  type='button'
                  size='sm'
                  onClick={() => fileInputRef.current?.click()}
                  className='bg-primary hover:bg-primary/90 text-white text-xs gap-1.5 shadow-2xs font-medium'
                >
                  <Plus className='size-4' />
                  <span>{c('Add photos now', 'Thêm ảnh ngay')}</span>
                </Button>
              </div>
            ) : (
              <div className='grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 gap-4'>
                {media.items.map((item, index) => {
                  const isCover = item.id === media.coverPhotoId || item.isCover;

                  return (
                    <div
                      key={item.id}
                      className={`relative group rounded-xl overflow-hidden aspect-[16/10] bg-slate-900 shadow-2xs flex flex-col justify-between transition-all ${
                        isCover
                          ? 'border-2 border-primary/25 ring-2 ring-primary/20 shadow-md'
                          : 'border border-border hover:border-slate-400 dark:hover:border-slate-600'
                      }`}
                    >
                      {/* Image Preview */}
                      <img
                        src={item.url}
                        alt={item.caption || item.name}
                        className='absolute inset-0 w-full h-full object-cover transition-transform duration-300 group-hover:scale-105'
                        loading='lazy'
                      />

                      {/* Gradient Overlay */}
                      <div className='absolute inset-0 bg-gradient-to-t from-slate-950/85 via-slate-950/20 to-slate-950/50 pointer-events-none' />

                      {/* Top Badges (visible when not hovered) */}
                      <div className='relative z-10 p-3 flex items-start justify-between pointer-events-none'>
                        <div className='flex flex-col gap-1 items-start'>
                          {isCover && (
                            <span className='inline-flex items-center gap-1 bg-primary text-white text-[11px] font-bold px-2.5 py-1 rounded shadow-sm tracking-wide'>
                              <Star className='size-3 fill-white' />
                              <span>{c('COVER PHOTO', 'ẢNH BÌA')}</span>
                            </span>
                          )}
                          {item.uploadStatus === 'uploading' && (
                            <span className='inline-flex items-center gap-1 bg-sky-600 text-white text-[10px] font-semibold px-2 py-0.5 rounded shadow-sm tracking-wide'>
                              <Loader2 className='size-3' />
                              <span>{c('Uploading...', 'Đang tải lên...')}</span>
                            </span>
                          )}
                          {item.uploadStatus === 'error' && (
                            <span
                              className='inline-flex items-center gap-1 bg-red-600 text-white text-[10px] font-semibold px-2 py-0.5 rounded shadow-sm tracking-wide'
                              title={item.uploadError}
                            >
                              <AlertCircle className='size-3' />
                              <span>{c('Upload Failed', 'Tải ảnh thất bại')}</span>
                            </span>
                          )}
                          {(item.url.startsWith('/uploads/') ||
                            item.url.startsWith('/api/media/') ||
                            item.url.startsWith('/api/v1/media/')) && (
                            <span className='inline-flex items-center gap-1 bg-emerald-600/90 text-white text-[10px] font-semibold px-2 py-0.5 rounded shadow-sm tracking-wide'>
                              <Check className='size-3' />
                              <span>{c('Local Media Persisted', 'Đã lưu ảnh cục bộ')}</span>
                            </span>
                          )}
                          {item.url.startsWith('blob:') &&
                            item.uploadStatus !== 'uploading' &&
                            item.uploadStatus !== 'error' && (
                              <span className='inline-flex items-center gap-1 bg-amber-500/95 text-white text-[10px] font-semibold px-2 py-0.5 rounded shadow-sm tracking-wide'>
                                <AlertCircle className='size-3' />
                                <span>
                                  {c('Local Preview (Unsynced)', 'Xem trước cục bộ (chưa đồng bộ)')}
                                </span>
                              </span>
                            )}
                        </div>

                        <span className='size-6 rounded-full bg-slate-900/75 backdrop-blur-md text-white flex items-center justify-center text-xs font-bold border border-white/20'>
                          {index + 1}
                        </span>
                      </div>

                      {/* Action Overlay: Hover / Focus action toolbar (always accessible on touch <md) */}
                      <div className='absolute inset-0 bg-gradient-to-b from-slate-950/65 via-slate-950/20 to-slate-950/75 md:bg-slate-950/65 opacity-100 md:opacity-0 md:group-hover:opacity-100 focus-within:opacity-100 transition-opacity flex flex-col justify-between p-2.5 sm:p-3 z-20 pointer-events-auto'>
                        {/* Top Row: Left has Cover badge or Set Cover button, Right has Delete + Index */}
                        <div className='flex items-start justify-between gap-2'>
                          <div>
                            {isCover ? (
                              <span className='inline-flex items-center gap-1.5 bg-primary text-white text-[11px] font-bold px-2.5 py-1 rounded shadow-sm tracking-wide'>
                                <Star className='size-3.5 fill-white text-white' />
                                <span>{c('COVER PHOTO', 'ẢNH BÌA')}</span>
                              </span>
                            ) : (
                              <Button
                                type='button'
                                size='sm'
                                variant='secondary'
                                onClick={(e) => {
                                  e.stopPropagation();
                                  handleSetCover(item.id);
                                }}
                                className='h-7 px-2.5 bg-slate-900/80 hover:bg-primary text-white hover:text-white border border-white/20 text-xs font-semibold shadow transition-colors'
                                title={c('Set as primary cover photo', 'Đặt làm ảnh bìa chính')}
                              >
                                <Star className='size-3 mr-1 text-amber-400' />
                                <span>{c('Set Cover', 'Đặt ảnh bìa')}</span>
                              </Button>
                            )}
                          </div>

                          <div className='flex items-center gap-1.5'>
                            <Button
                              type='button'
                              size='icon'
                              variant='destructive'
                              onClick={(e) => {
                                e.stopPropagation();
                                handleDeletePhoto(item.id);
                              }}
                              className='size-7 rounded-md bg-red-600 hover:bg-red-700 text-white shadow'
                              title={c('Delete photo', 'Xóa ảnh')}
                            >
                              <Trash2 className='size-3.5' />
                            </Button>
                            <span className='size-6 rounded-full bg-slate-900/85 backdrop-blur-md text-white flex items-center justify-center text-xs font-bold border border-white/20'>
                              {index + 1}
                            </span>
                          </div>
                        </div>

                        {/* Middle Area: Click opens preview modal without affecting cover status */}
                        <div className='flex items-center justify-center'>
                          <Button
                            type='button'
                            size='sm'
                            variant='secondary'
                            onClick={(e) => {
                              e.stopPropagation();
                              setPreviewItem(item);
                            }}
                            className='h-8 px-3 rounded-full bg-slate-900/80 hover:bg-slate-900 text-white border border-white/20 text-xs font-medium backdrop-blur-sm shadow hover:scale-105 transition-all'
                            title={c('View full size photo', 'Xem ảnh kích thước đầy đủ')}
                          >
                            <Eye className='size-3.5 mr-1.5' />
                            <span>{c('Preview', 'Xem trước')}</span>
                          </Button>
                        </div>

                        {/* Bottom Row: Metadata Tag & Reordering / Retry */}
                        <div className='flex items-center justify-between gap-2'>
                          <span className='inline-block px-2.5 py-1 rounded bg-slate-900/85 backdrop-blur-md text-white text-[11px] font-medium border border-white/10 truncate max-w-[130px] sm:max-w-[170px]'>
                            {item.dimension ? `${item.dimension} • ` : ''}
                            {item.caption || item.name}
                          </span>

                          <div className='flex items-center gap-1'>
                            {item.uploadStatus === 'error' && (
                              <Button
                                type='button'
                                size='sm'
                                variant='secondary'
                                onClick={(e) => {
                                  e.stopPropagation();
                                  handleRetryUpload(item.id);
                                }}
                                className='h-7 px-2 bg-amber-500 hover:bg-amber-600 text-white text-xs font-semibold shadow'
                                title={c('Retry uploading this image', 'Tải lại ảnh này')}
                              >
                                <span>{c('Retry', 'Thử lại')}</span>
                              </Button>
                            )}

                            {index > 0 && (
                              <Button
                                type='button'
                                size='icon'
                                variant='secondary'
                                onClick={(e) => {
                                  e.stopPropagation();
                                  handleMove(index, 'left');
                                }}
                                className='size-7 rounded-md bg-white/90 hover:bg-white text-slate-900 shadow'
                                title={c('Move Earlier', 'Chuyển lên trước')}
                              >
                                <ChevronLeft className='size-4' />
                              </Button>
                            )}

                            {index < media.items.length - 1 && (
                              <Button
                                type='button'
                                size='icon'
                                variant='secondary'
                                onClick={(e) => {
                                  e.stopPropagation();
                                  handleMove(index, 'right');
                                }}
                                className='size-7 rounded-md bg-white/90 hover:bg-white text-slate-900 shadow'
                                title={c('Move Later', 'Chuyển về sau')}
                              >
                                <ChevronRight className='size-4' />
                              </Button>
                            )}
                          </div>
                        </div>
                      </div>

                      {/* Bottom Metadata Tag (visible when not hovered) */}
                      <div className='relative z-10 p-3 pointer-events-none'>
                        <span className='inline-block px-2.5 py-1 rounded bg-slate-900/80 backdrop-blur-md text-white text-[11px] font-medium border border-white/10 truncate max-w-full'>
                          {item.dimension ? `${item.dimension} • ` : ''}
                          {item.caption || item.name}
                        </span>
                      </div>
                    </div>
                  );
                })}

                {/* Add More Slot */}
                {uploadedCount < maxPhotos && (
                  <div
                    onClick={() => fileInputRef.current?.click()}
                    className='border-2 border-dashed border-border rounded-xl flex flex-col items-center justify-center p-6 text-center hover:border-primary hover:bg-primary/5 dark:hover:bg-primary/5 transition-all cursor-pointer aspect-[16/10] group'
                    role='button'
                    tabIndex={0}
                    onKeyDown={(e) => {
                      if (e.key === ' ' || e.key === 'Enter') {
                        fileInputRef.current?.click();
                      }
                    }}
                    aria-label={c('Add more photos', 'Thêm ảnh')}
                  >
                    <div className='size-10 rounded-full bg-muted flex items-center justify-center text-muted-foreground group-hover:text-primary dark:group-hover:text-primary group-hover:bg-primary/5 dark:group-hover:bg-primary/5 transition-colors mb-2'>
                      <Plus className='size-5' />
                    </div>
                    <span className='text-xs sm:text-sm font-semibold text-foreground group-hover:text-primary dark:group-hover:text-primary transition-colors'>
                      {c('+ Add more photos', '+ Thêm ảnh')}
                    </span>
                    <span className='text-[11px] text-muted-foreground mt-0.5'>
                      {c('Up to', 'Tối đa')} {maxPhotos} {c('photos total', 'ảnh')}
                    </span>
                  </div>
                )}
              </div>
            )}
          </div>

          {/* CARD 3: Photography Tips Callout */}
          <div className='bg-card border border-border rounded-xl p-4 flex items-start gap-3.5 shadow-2xs'>
            <div className='size-8 rounded-lg bg-amber-50 dark:bg-amber-950/50 border border-amber-200 dark:border-amber-800 flex items-center justify-center text-amber-700 dark:text-amber-400 shrink-0'>
              <Lightbulb className='size-4' />
            </div>
            <div className='flex-1'>
              <h4 className='text-xs sm:text-sm font-bold text-foreground mb-0.5'>
                {c('NexSpace Photography Standard', 'Tiêu chuẩn ảnh NexSpace')}
              </h4>
              <p className='text-xs text-muted-foreground leading-relaxed'>
                <strong className='text-foreground font-semibold'>{c('Pro Tip:', 'Gợi ý:')}</strong>{' '}
                {c(
                  'List at least one wide-angle shot of the main floor, one meeting room, and one close-up of amenities (coffee bar, phone booths) to pass NexSpace Quality Review on the first submission.',
                  'Nên có ảnh toàn cảnh, phòng họp và tiện ích để thể hiện đầy đủ không gian.'
                )}
              </p>
            </div>
          </div>
        </div>
      </div>

      {/* Page actions */}
      <footer className='wizard-actions'>
        {/* Left: Back to Amenities */}
        <Button
          type='button'
          variant='ghost'
          onClick={handleBack}
          className='gap-2 text-xs sm:text-sm text-muted-foreground hover:text-foreground'
        >
          <ArrowLeft className='size-4' />
          <span>{c('Back to Amenities', 'Quay lại tiện ích')}</span>
        </Button>

        {/* Right: Save Draft & Complete */}
        <div className='flex flex-wrap items-center gap-2.5 sm:gap-3'>
          <Button
            type='button'
            variant={editing ? 'default' : 'outline'}
            disabled={isSaving || isContinuing}
            onClick={handleSaveDraft}
            className='gap-1.5 text-xs sm:text-sm border-border hover:bg-muted'
          >
            {isSaving ? <Loader2 className='size-4' /> : <Save className='size-4' />}
            <span>
              {isSaving
                ? c('Saving...', 'Đang lưu...')
                : editing
                  ? c('Review changes', 'Xem lại thay đổi')
                  : c('Save Draft', 'Lưu bản nháp')}
            </span>
          </Button>

          {!editing && (
            <Button
              type='button'
              disabled={isSaving || isContinuing}
              onClick={handleCompleteReview}
              className='h-11 px-6 bg-primary hover:bg-primary/90 text-white font-medium text-xs sm:text-sm gap-2 shadow-2xs'
            >
              <span>
                {isContinuing
                  ? c('Saving gallery…', 'Đang lưu thư viện ảnh…')
                  : c('Continue', 'Tiếp tục')}
              </span>
              {isSaving || isContinuing ? (
                <Loader2 className='size-4' />
              ) : (
                <ArrowRight className='size-4' />
              )}
            </Button>
          )}
        </div>
      </footer>

      {/* Preview Lightbox Dialog */}
      <Dialog open={!!previewItem} onOpenChange={(open) => !open && setPreviewItem(null)}>
        <DialogContent className='max-w-3xl p-4 sm:p-6 overflow-hidden'>
          <DialogHeader>
            <DialogTitle className='text-sm sm:text-base font-semibold truncate'>
              {previewItem?.name || c('Photo Preview', 'Xem trước ảnh')}
            </DialogTitle>
            {previewItem?.dimension && (
              <DialogDescription className='text-xs text-muted-foreground'>
                {c('Resolution:', 'Độ phân giải:')} {previewItem.dimension}
              </DialogDescription>
            )}
          </DialogHeader>

          {previewItem && (
            <div className='relative my-3 rounded-lg overflow-hidden bg-slate-950 flex items-center justify-center max-h-[65vh]'>
              <img
                src={previewItem.url}
                alt={previewItem.caption || previewItem.name}
                className='w-full h-auto max-h-[65vh] object-contain'
              />
            </div>
          )}

          <DialogFooter className='flex flex-wrap flex-row justify-between items-center gap-2 pt-2 border-t border-border'>
            <div>
              {previewItem &&
                (previewItem.id === media.coverPhotoId || previewItem.isCover ? (
                  <Badge className='h-8 px-2.5 bg-primary text-white text-xs font-semibold gap-1.5'>
                    <Star className='size-3.5 fill-white' />
                    <span>{c('Cover Photo Active', 'Đang dùng làm ảnh bìa')}</span>
                  </Badge>
                ) : (
                  <Button
                    type='button'
                    size='sm'
                    variant='outline'
                    onClick={() => {
                      if (previewItem) {
                        handleSetCover(previewItem.id);
                      }
                    }}
                    className='h-8 text-xs font-medium border-border hover:bg-muted'
                  >
                    <Star className='size-3.5 mr-1 text-amber-500' />
                    <span>{c('Set as Cover Photo', 'Đặt làm ảnh bìa')}</span>
                  </Button>
                ))}
            </div>

            <Button
              type='button'
              variant='secondary'
              size='sm'
              onClick={() => setPreviewItem(null)}
              className='h-8 text-xs px-4'
            >
              {c('Close', 'Đóng')}
            </Button>
          </DialogFooter>
        </DialogContent>
      </Dialog>

      {/* Continuation Dialog: Batch 2 Complete -> Batch 3 Handoff */}
      <Dialog open={isCompletionModalOpen} onOpenChange={setIsCompletionModalOpen}>
        <DialogContent className='max-w-lg'>
          <DialogHeader>
            <div className='size-12 rounded-full bg-emerald-50 dark:bg-emerald-950/60 border border-emerald-200 dark:border-emerald-800 flex items-center justify-center text-emerald-600 dark:text-emerald-400 mb-2'>
              <CheckCircle2 className='size-6' />
            </div>
            <DialogTitle className='text-base sm:text-lg'><UiText value={"Batch 2 Onboarding Draft Verified!"} /></DialogTitle>
            <DialogDescription className='text-xs sm:text-sm text-muted-foreground'><UiText value={"You have completed all 5 steps of the Workspace Onboarding Wizard."} /></DialogDescription>
          </DialogHeader>

          <div className='space-y-3 py-2 text-xs sm:text-sm'>
            <div className='rounded-lg border border-border bg-muted/30 p-3 space-y-2'>
              <div className='flex justify-between items-center'>
                <span className='text-muted-foreground'><UiText value={"Workspace:"} /></span>
                <span className='font-semibold text-foreground'>{basicInfo.name}</span>
              </div>
              <div className='flex justify-between items-center'>
                <span className='text-muted-foreground'><UiText value={"Location:"} /></span>
                <span className='font-semibold text-foreground'>
                  {location.city || (<UiText value={"Set from linked building"} />)}
                </span>
              </div>
              <div className='flex justify-between items-center'>
                <span className='text-muted-foreground'><UiText value={"Schedule:"} /></span>
                <span className='font-semibold text-foreground'>
                  {operatingHours.is247 ? (<UiText value={"24/7 Access"} />) : (<UiText value={"Custom Weekly Hours"} />)}
                </span>
              </div>
              <div className='flex justify-between items-center'>
                <span className='text-muted-foreground'><UiText value={"Amenities:"} /></span>
                <span className='font-semibold text-foreground'>
                  {amenities.length} {c('selected', 'đã chọn')}
                </span>
              </div>
              <div className='flex justify-between items-center'>
                <span className='text-muted-foreground'><UiText value={"Gallery:"} /></span>
                <span className='font-semibold text-foreground'>{media.items.length}<UiText value={" photos"} /></span>
              </div>
            </div>

            <div className='p-3 rounded-lg bg-primary/5 bg-primary/5 border border-primary/25 border-primary/25 text-primary text-primary text-xs leading-relaxed'>
              <p className='font-semibold mb-1'><UiText value={"Next Stage: Floor Plan & Zones Setup (O10)"} /></p>
              <p className='opacity-90'><UiText value={"All draft configuration is securely stored in local persistence. Proceed to define your workspace architectural floor layout and functional zones."} /></p>
            </div>
          </div>

          <DialogFooter className='flex flex-col-reverse sm:flex-row sm:justify-end gap-3 pt-3'>
            <Button
              type='button'
              variant='outline'
              onClick={() => setIsCompletionModalOpen(false)}
              className='h-10 px-4 text-xs sm:text-sm font-medium border-border hover:bg-muted'
            >
              {c('Keep Editing', 'Tiếp tục chỉnh sửa')}
            </Button>
            <Button
              type='button'
              onClick={() => {
                setIsCompletionModalOpen(false);
                router.navigate({
                  to: '/dashboard/organizer/workspaces/create/floor-plan',
                  search: (prev) => prev
                });
              }}
              className='h-10 px-5 text-xs sm:text-sm font-medium bg-primary hover:bg-primary/90 text-white shadow-xs flex items-center gap-1.5'
            >
              <span><UiText value={"Continue to Floor Plan & Zones (O10)"} /></span>
              <ArrowRight className='size-4' />
            </Button>
          </DialogFooter>
        </DialogContent>
      </Dialog>
    </div>
  );
}
