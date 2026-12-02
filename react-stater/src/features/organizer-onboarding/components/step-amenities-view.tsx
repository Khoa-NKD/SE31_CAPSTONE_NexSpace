
import { UiText } from '@/components/ui/ui-text';
import { WizardStepIntro } from './wizard-step-intro';
import { getAmenityIcon } from '@/features/amenities/components/amenity-icons';
import { useLocation } from '@tanstack/react-router';
import { Spinner as Loader2 } from '@/components/ui/spinner';
import { useOrganizerCopy } from '@/hooks/use-organizer-copy';
import React, { useState, useMemo, useRef, useEffect } from 'react';
import { useRouter } from '@tanstack/react-router';
import {
  Wifi,
  Search,
  X,
  Check,
  Sparkles,
  ArrowLeft,
  ArrowRight,
  Save,
  AlertCircle,
  Plus
} from '@/components/ui/hugeicons';
import { Button } from '@/components/ui/button';
import { Input } from '@/components/ui/input';
import { Badge } from '@/components/ui/badge';
import { toast } from '@/lib/toast';
import { WizardHeader } from './wizard-header';
import { WizardStepper } from './wizard-stepper';
import { useWizardStore } from '../store/wizard-store';
import { useWizardDraftSync } from '../hooks/use-wizard-draft-sync';
import { amenitiesSchema } from '../schemas/wizard-schemas';
import type { AmenityItem } from '../types/wizard';
import { useQuery, useQueryClient } from '@tanstack/react-query';
import { amenityQueries, amenityService, AmenityFormDialog } from '@/features/amenities';

const getCategoryMetadata = (c: (en: string, vi: string) => string) =>
  ({
    technology: {
      label: c('Technology & Connectivity', 'Công nghệ và kết nối'),
      badge: c('Digital Infra', 'Hạ tầng số')
    },
    facilities: {
      label: c('Facilities & Ergonomics', 'Cơ sở vật chất và công thái học'),
      badge: c('Workplace Ergonomics', 'Tiện nghi làm việc')
    },
    hospitality: {
      label: c('Hospitality & Refreshments', 'Dịch vụ và giải khát'),
      badge: c('Food & Beverage', 'Ăn uống')
    },
    security: {
      label: c('Access, Security & Services', 'Ra vào, an ninh và dịch vụ'),
      badge: c('Safety & Management', 'An toàn và quản lý')
    }
  }) as const;

function renderAmenityIcon(name: string) {
  const Icon = getAmenityIcon(name);
  return <Icon className='size-5' />;
}

export function StepAmenitiesView() {
  const c = useOrganizerCopy();
  const router = useRouter();
  const queryClient = useQueryClient();

  const {
    amenities,
    amenityAddonRates,
    canonicalWorkspaceId,
    toggleAmenity,
    setAmenityAddonRate,
    setAmenities,
    selectCommonAmenities,
    clearAmenities,
    saveDraft
  } = useWizardStore();
  const editing = (useLocation().search as Record<string, unknown>).mode === 'edit';
  const { saveDraftToServer, isSaving: isSavingDraft } = useWizardDraftSync();
  const [syncing, setSyncing] = useState(false);
  const isSaving = isSavingDraft || syncing;

  const [searchQuery, setSearchQuery] = useState('');
  const [validationError, setValidationError] = useState<string | null>(null);
  const [isCustomAmenityOpen, setIsCustomAmenityOpen] = useState(false);

  // Load platform standard + organizer custom active catalog from Backend (GET /api/organizer/amenities/available)
  const {
    data: serverAmenities,
    isLoading,
    isError,
    refetch
  } = useQuery(amenityQueries.organizerAvailable());

  // Convert raw server amenities to typed items for onboarding catalog
  const activeCatalog: AmenityItem[] = useMemo(() => {
    if (!serverAmenities || serverAmenities.length === 0) {
      return [];
    }
    return serverAmenities.map((item) => {
      let cat: 'technology' | 'facilities' | 'hospitality' | 'security' = 'technology';
      if (item.category === 'TECH') cat = 'technology';
      else if (item.category === 'COMFORT') cat = 'hospitality';
      else if (item.category === 'SPACE') cat = 'facilities';

      return {
        id: String(item.id),
        name: item.name,
        description: item.description || '',
        category: cat,
        icon: item.icon || 'Sparkles',
        isCommon: !item.custom,
        custom: item.custom
      };
    });
  }, [serverAmenities]);

  // Clean up legacy non-numeric string IDs if any exist (do NOT auto-select)
  useEffect(() => {
    if (!activeCatalog.length) return;
    const hasLegacyIds = amenities.some((id) => isNaN(Number(id)));
    if (hasLegacyIds) {
      const validNumericIds = amenities.filter((id) => !isNaN(Number(id)));
      setAmenities(validNumericIds);
    }
  }, [activeCatalog, amenities, setAmenities]);

  const numericWorkspaceId =
    canonicalWorkspaceId && !isNaN(Number(canonicalWorkspaceId))
      ? Number(canonicalWorkspaceId)
      : undefined;

  const { data: existingWorkspaceAmenities } = useQuery({
    ...amenityQueries.workspaceAmenities(numericWorkspaceId),
    enabled: !!numericWorkspaceId && numericWorkspaceId > 0
  });

  const hasHydratedRef = useRef<string | null>(null);
  useEffect(() => {
    if (
      hasHydratedRef.current !== String(numericWorkspaceId) &&
      numericWorkspaceId &&
      existingWorkspaceAmenities &&
      !useWizardStore.getState().editAmenitiesDirty
    ) {
      hasHydratedRef.current = String(numericWorkspaceId);
      const ids = existingWorkspaceAmenities.map((wa) => String(wa.amenityId));
      setAmenities(ids);
      existingWorkspaceAmenities.forEach((wa) => {
        setAmenityAddonRate(String(wa.amenityId), wa.addonPricePerHour ?? 0);
      });
      useWizardStore.setState({ editAmenitiesDirty: false });
    }
  }, [numericWorkspaceId, existingWorkspaceAmenities, setAmenities, setAmenityAddonRate]);

  const filteredAmenities = useMemo(() => {
    if (!searchQuery.trim()) return activeCatalog;
    const q = searchQuery.toLowerCase();
    return activeCatalog.filter(
      (a) =>
        a.name.toLowerCase().includes(q) ||
        a.description.toLowerCase().includes(q) ||
        a.category.toLowerCase().includes(q)
    );
  }, [searchQuery, activeCatalog]);

  const groupedAmenities = useMemo(() => {
    const groups: Record<string, AmenityItem[]> = {
      technology: [],
      facilities: [],
      hospitality: [],
      security: []
    };
    filteredAmenities.forEach((item) => {
      groups[item.category].push(item);
    });
    return groups;
  }, [filteredAmenities]);

  const handleSelectCommon = () => {
    const commonIds = activeCatalog.filter((a) => a.isCommon).map((a) => a.id);
    selectCommonAmenities(commonIds);
    setValidationError(null);
    toast.success(c('Common Amenities Added', 'Đã chọn các tiện ích chung'), {
      description: c(
        'Standard enterprise essentials selected.',
        'Đã chọn các tiện ích cơ bản cho không gian.'
      )
    });
  };

  const handleClearAll = () => {
    clearAmenities();
    toast.info(c('Selections Cleared', 'Đã bỏ chọn tiện ích'), {
      description: c('All amenities have been unselected.', 'Đã bỏ chọn tất cả tiện ích.')
    });
  };

  const syncAmenitiesToBackend = async (targetWorkspaceId?: string | number) => {
    if (editing) {
      useWizardStore.setState({ editAmenitiesDirty: true });
      return true;
    }
    const rawId = targetWorkspaceId || canonicalWorkspaceId;
    const wsId = Number(rawId);
    if (isNaN(wsId) || wsId <= 0) return false;

    const validAmenities = amenities
      .map((id) => {
        const numId = Number(id);
        if (isNaN(numId) || numId <= 0) return null;
        return {
          amenityId: numId,
          addonPricePerHour: amenityAddonRates?.[id] || 0
        };
      })
      .filter((item): item is { amenityId: number; addonPricePerHour: number } => item !== null);

    try {
      setSyncing(true);
      await amenityService.syncWorkspaceAmenities(wsId, { amenities: validAmenities });
      queryClient.invalidateQueries({
        queryKey: [...amenityQueries.all, 'workspace', String(wsId)]
      });
      useWizardStore.getState().markDraftSynced(true);
      toast.success(c('Workspace Amenities Synced', 'Đã đồng bộ tiện ích'), {
        description: c(
          `Successfully synchronized ${validAmenities.length} amenities to workspace #${wsId}.`,
          `Đã đồng bộ ${validAmenities.length} tiện ích cho không gian #${wsId}.`
        )
      });
    } catch (err: unknown) {
      toast.error(err instanceof Error ? err.message : 'Không lưu được tiện ích.');
      return false;
    } finally {
      setSyncing(false);
    }
    return true;
  };

  const handleSaveDraft = async () => {
    if (editing) {
      useWizardStore.setState({ editAmenitiesDirty: true });
      await saveDraftToServer({ commitEdit: true });
      return;
    }
    saveDraft();
    const updated = await saveDraftToServer();
    const targetId = updated?.id || canonicalWorkspaceId;
    if (targetId) {
      if (!(await syncAmenitiesToBackend(targetId))) return;
    }
  };

  const handleBack = () => {
    saveDraft();
    router.navigate({ to: '/dashboard/organizer/workspaces/create/hours', search: (prev) => prev });
  };

  const handleContinue = async (e: React.FormEvent) => {
    e.preventDefault();

    const result = amenitiesSchema.safeParse(amenities);
    if (!result.success) {
      const err = result.error.issues[0]?.message || 'Lựa chọn tiện ích không hợp lệ.';
      setValidationError(err);
      toast.error(c('Invalid amenities', 'Thông tin tiện ích chưa hợp lệ'), {
        description: err
      });
      return;
    }

    setValidationError(null);
    saveDraft();
    const updated = await saveDraftToServer({ silent: true });
    if (!updated) return;
    const targetId = updated.id;
    if (targetId) {
      await syncAmenitiesToBackend(targetId);
    }

    toast.success(c('Amenities Saved', 'Đã lưu tiện ích'), {
      description: c(
        'Proceeding to Media Gallery & Cover Photo.',
        'Tiếp tục thiết lập thư viện ảnh và ảnh bìa.'
      )
    });

    router.navigate({
      to: '/dashboard/organizer/workspaces/create/media',
      search: (prev) => prev
    });
  };

  return (
    <div className='wizard-shell wizard-amenities'>
      <div>
        {/* Wizard Header Bar */}
        <WizardHeader currentStep={5} />

        {/* Wizard Stepper */}
        <WizardStepper currentStep={5} />

        <WizardStepIntro
          icon={Wifi}
          title={c('Amenities and services', 'Tiện ích và dịch vụ')}
          description={c(
            'Choose what is included and which extras guests can add.',
            'Chọn tiện ích đi kèm và những dịch vụ khách có thể đặt thêm.'
          )}
        />
        <div className='mb-5 grid gap-3 sm:grid-cols-2'>
          <div className='wizard-hint'>
            <p className='mb-1 font-medium text-foreground'><UiText value={"Tiện ích miễn phí"} /></p><UiText value={"Hiển thị trên trang không gian và đã bao gồm trong tiền thuê."} /></div>
          <div className='wizard-hint'>
            <p className='mb-1 font-medium text-foreground'><UiText value={"Tiện ích tính phí"} /></p><UiText value={"Đặt đơn giá theo giờ. Khách tự chọn trước khi thanh toán."} /></div>
        </div>
        {isError && (
          <div role='alert' className='mb-4 rounded-lg border border-destructive p-4 text-sm'><UiText value={"Không tải được danh mục tiện ích."} />{' '}
            <Button variant='link' onClick={() => void refetch()}><UiText value={"Thử lại"} /></Button>
          </div>
        )}
        {/* Validation Error Banner */}
        {validationError && (
          <div className='mb-6 p-4 rounded-xl bg-destructive/10 border border-destructive/20 text-destructive flex items-start gap-3 text-xs sm:text-sm'>
            <AlertCircle className='size-5 shrink-0 mt-0.5' />
            <div>
              <p className='font-semibold'>{c('Selection Incomplete', 'Chưa chọn đủ tiện ích')}</p>
              <p className='mt-0.5 text-xs opacity-90'>{validationError}</p>
            </div>
          </div>
        )}

        {/* Search & Filter Toolbar */}
        <div className='mb-6 flex flex-col sm:flex-row items-stretch sm:items-center justify-between gap-3 bg-card border border-border p-3.5 sm:p-4 rounded-xl shadow-2xs'>
          {/* Search Input */}
          <div className='relative flex-1'>
            <Search className='absolute left-3 top-1/2 -translate-y-1/2 size-4 text-muted-foreground' />
            <Input
              type='text'
              value={searchQuery}
              onChange={(e) => setSearchQuery(e.target.value)}
              placeholder={c(
                'Search amenities (e.g. WiFi, Ergonomic chair, Phone booth, Coffee)...',
                'Tìm tiện ích (Wi-Fi, ghế công thái học, buồng điện thoại, cà phê)...'
              )}
              className='pl-9 h-10 text-xs sm:text-sm'
            />
            {searchQuery && (
              <button
                type='button'
                onClick={() => setSearchQuery('')}
                className='absolute right-3 top-1/2 -translate-y-1/2 text-muted-foreground hover:text-foreground'
                aria-label={c('Clear search query', 'Xóa từ khóa tìm kiếm')}
              >
                <X className='size-4' />
              </button>
            )}
          </div>

          {/* Counter + Bulk Actions */}
          <div className='flex items-center justify-between sm:justify-end gap-2.5 flex-wrap'>
            <Badge
              variant='secondary'
              className='bg-primary/5 bg-primary/5 text-primary text-primary border border-primary/25 border-primary/25 text-xs font-semibold px-2.5 py-1'
            >
              {amenities.length} {c('of', 'trên')} {activeCatalog.length} {c('selected', 'đã chọn')}
            </Badge>

            <Button
              type='button'
              variant='outline'
              size='sm'
              onClick={() => setIsCustomAmenityOpen(true)}
              className='text-xs h-9 gap-1.5 border-primary/25 border-primary/25 text-primary text-primary hover:bg-primary/5 dark:hover:bg-primary/5'
            >
              <Plus className='size-3.5' />

              {c('Create custom amenity', 'Tạo tiện ích riêng')}
            </Button>

            <Button
              type='button'
              variant='outline'
              size='sm'
              onClick={handleSelectCommon}
              className='text-xs h-9 border-border hover:bg-muted'
            >
              {c('Select All Common', 'Chọn tất cả tiện ích chung')}
            </Button>

            <Button
              type='button'
              variant='ghost'
              size='sm'
              onClick={handleClearAll}
              disabled={amenities.length === 0}
              className='text-xs h-9 text-muted-foreground hover:text-foreground'
            >
              {c('Clear All', 'Bỏ chọn tất cả')}
            </Button>
          </div>
        </div>

        {/* Loading state */}
        {isLoading && (
          <div className='flex items-center justify-center py-16 gap-3 text-muted-foreground'>
            <Loader2 className='size-5' />
            <span className='text-sm'>
              {c('Loading available amenities...', 'Đang tải danh mục tiện ích từ hệ thống...')}
            </span>
          </div>
        )}

        {/* Empty state */}
        {!isLoading && filteredAmenities.length === 0 && (
          <div className='text-center py-16 border rounded-xl border-dashed bg-muted/20'>
            <div className='size-12 rounded-full bg-primary/10 text-primary flex items-center justify-center mx-auto mb-2'>
              <Sparkles className='size-6' />
            </div>
            <p className='text-sm font-semibold text-foreground'>
              {c(
                'No amenities available for this workspace yet',
                'Chưa có tiện ích nào cho không gian này'
              )}
            </p>
            <p className='text-xs text-muted-foreground mt-1 max-w-md mx-auto'>
              {searchQuery ? (<UiText value={"Thử tìm kiếm với từ khóa khác"} />) : (<UiText value={"Tổ chức của bạn chưa tạo tiện ích riêng nào. Hãy nhấn nút bên dưới để tạo các tiện ích độc quyền cho không gian làm việc này."} />)}
            </p>
            {!searchQuery && (
              <Button
                type='button'
                size='sm'
                onClick={() => setIsCustomAmenityOpen(true)}
                className='mt-4 gap-1.5'
              >
                <Plus className='size-4' />

                {c('Create your first amenity', 'Tạo tiện ích đầu tiên')}
              </Button>
            )}
          </div>
        )}

        {/* Amenities Categories */}
        {!isLoading && (
          <div className='space-y-8'>
            {(['technology', 'facilities', 'hospitality', 'security'] as const).map((catKey) => {
              const items = groupedAmenities[catKey];
              if (!items || items.length === 0) return null;

              const meta = getCategoryMetadata(c)[catKey];
              const selectedInCat = items.filter((i) => amenities.includes(i.id)).length;

              return (
                <section key={catKey} className='space-y-3.5'>
                  {/* Category Header */}
                  <div className='flex flex-wrap items-center justify-between gap-2 border-b border-border pb-2.5'>
                    <div className='flex items-center gap-2.5'>
                      <h2 className='text-sm sm:text-base font-bold text-foreground'>
                        {<UiText value={meta.label} />}
                      </h2>
                      <span className='text-xs text-muted-foreground'>
                        ({selectedInCat}/{items.length} {c('selected)', 'đã chọn)')}
                      </span>
                    </div>
                    <Badge variant='outline' className='text-[10px] text-muted-foreground'>
                      {meta.badge}
                    </Badge>
                  </div>

                  {/* 4-column Responsive Grid */}
                  <div className='grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 xl:grid-cols-3 gap-3.5'>
                    {items.map((item) => {
                      const isSelected = amenities.includes(item.id);
                      const addonRate = amenityAddonRates?.[item.id] || 0;

                      return (
                        <div
                          key={item.id}
                          role='checkbox'
                          aria-checked={isSelected}
                          tabIndex={0}
                          onClick={() => {
                            toggleAmenity(item.id);
                            setValidationError(null);
                          }}
                          onKeyDown={(e) => {
                            if (e.key === ' ' || e.key === 'Enter') {
                              e.preventDefault();
                              toggleAmenity(item.id);
                              setValidationError(null);
                            }
                          }}
                          className={`relative group rounded-xl p-4 cursor-pointer transition-all border text-left flex flex-col justify-between select-none ${
                            isSelected
                              ? 'bg-primary/5 bg-primary/5 border-primary/25 dark:border-primary shadow-2xs ring-1 ring-primary/20'
                              : 'bg-card border-border hover:border-slate-400 dark:hover:border-slate-600 hover:bg-muted/40 shadow-2xs'
                          }`}
                        >
                          <div>
                            {/* Top Row: Icon + Checkbox */}
                            <div className='flex items-start justify-between gap-2 mb-3'>
                              <div
                                className={`size-10 rounded-lg flex items-center justify-center transition-colors ${
                                  isSelected
                                    ? 'bg-primary text-white shadow-xs'
                                    : 'bg-muted text-muted-foreground group-hover:text-foreground group-hover:bg-muted/80'
                                }`}
                              >
                                {renderAmenityIcon(item.icon)}
                              </div>

                              <div
                                className={`size-5 rounded flex items-center justify-center border transition-all ${
                                  isSelected
                                    ? 'bg-primary border-primary/25 text-white'
                                    : 'border-muted-foreground/40 bg-background group-hover:border-foreground/70'
                                }`}
                              >
                                {isSelected && <Check className='size-3.5 stroke-[3]' />}
                              </div>
                            </div>

                            {/* Amenity Title & Custom Tag */}
                            <div className='flex items-center gap-1.5 flex-wrap'>
                              <h3
                                className={`text-xs sm:text-sm font-bold tracking-tight leading-snug ${
                                  isSelected
                                    ? 'text-primary text-primary font-bold'
                                    : 'text-foreground'
                                }`}
                              >
                                {item.name}
                              </h3>
                              {item.custom && (
                                <Badge
                                  variant='outline'
                                  className='bg-amber-50 text-amber-700 dark:bg-amber-950/60 dark:text-amber-300 border-amber-200 dark:border-amber-800 text-[10px] font-semibold px-1.5 py-0'
                                >
                                  {c('Custom amenities', 'Tiện ích riêng')}
                                </Badge>
                              )}
                            </div>

                            {/* Amenity Description */}
                            <p className='text-[11px] sm:text-xs text-muted-foreground leading-relaxed mt-1'>
                              {item.description}
                            </p>
                          </div>

                          {/* Pricing & Addon Config */}
                          <div className='mt-3 pt-2.5 border-t border-border/40'>
                            {isSelected ? (
                              <div className='space-y-1.5'>
                                <div className='flex items-center justify-between text-[11px]'>
                                  <span className='text-muted-foreground font-medium'>
                                    {c('Surcharge', 'Phụ thu')}
                                  </span>
                                  <span
                                    className={`font-semibold ${
                                      addonRate > 0
                                        ? 'text-emerald-600 dark:text-emerald-400'
                                        : 'text-primary'
                                    }`}
                                  >
                                    {addonRate > 0
                                      ? `+${addonRate.toLocaleString('vi-VN')} đ/h`
                                      : c('Free', 'Miễn phí')}
                                  </span>
                                </div>
                                <div className='flex items-center gap-1.5'>
                                  <Button
                                    type='button'
                                    size='sm'
                                    variant={addonRate === 0 ? 'default' : 'outline'}
                                    className={`h-7 text-[10px] px-2 py-0 ${
                                      addonRate === 0
                                        ? 'bg-primary text-white hover:bg-primary/90'
                                        : 'border-border text-muted-foreground'
                                    }`}
                                    onClick={(e) => {
                                      e.stopPropagation();
                                      setAmenityAddonRate(item.id, 0);
                                    }}
                                  >
                                    {c('Free', 'Miễn phí')}
                                  </Button>
                                  <div className='relative flex-1'>
                                    <Input
                                      type='number'
                                      min='0'
                                      step='5000'
                                      placeholder={c('VND/hour...', 'VND/giờ...')}
                                      value={addonRate > 0 ? addonRate : ''}
                                      onClick={(e) => e.stopPropagation()}
                                      onKeyDown={(e) => e.stopPropagation()}
                                      onChange={(e) => {
                                        const val = Math.max(0, parseInt(e.target.value, 10) || 0);
                                        setAmenityAddonRate(item.id, val);
                                      }}
                                      className='h-7 text-[11px] px-2 text-right'
                                    />
                                  </div>
                                </div>
                              </div>
                            ) : (
                              <div className='flex items-center justify-between text-[10px] text-muted-foreground'>
                                <span>
                                  {item.isCommon ? (<UiText value={"Popular Essential"} />) : (<UiText value={"Tiện ích không gian"} />)}
                                </span>
                                <span className='text-primary font-medium'>
                                  {c('Select to enable', 'Chọn để bật')}
                                </span>
                              </div>
                            )}
                          </div>
                        </div>
                      );
                    })}
                  </div>
                </section>
              );
            })}
          </div>
        )}
      </div>

      {/* Page actions */}
      <footer className='wizard-actions'>
        {/* Left: Back to Operating Hours */}
        <Button
          type='button'
          variant='ghost'
          onClick={handleBack}
          className='gap-2 text-xs sm:text-sm text-muted-foreground hover:text-foreground'
        >
          <ArrowLeft className='size-4' />
          <span>{c('Back to Operating Hours', 'Quay lại giờ hoạt động')}</span>
        </Button>

        {/* Right: Save Draft & Continue */}
        <div className='flex flex-wrap items-center gap-2.5 sm:gap-3'>
          <Button
            type='button'
            variant={editing ? 'default' : 'outline'}
            disabled={isSaving || isError}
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
              disabled={isSaving}
              onClick={handleContinue}
              className='h-11 px-6 bg-primary hover:bg-primary/90 text-white font-medium text-xs sm:text-sm gap-2 shadow-2xs'
            >
              <span>{c('Continue to Media Gallery', 'Tiếp tục đến thư viện ảnh')}</span>
              {isSaving ? <Loader2 className='size-4' /> : <ArrowRight className='size-4' />}
            </Button>
          )}
        </div>
      </footer>

      {/* Organizer Custom Amenity Form Dialog */}
      <AmenityFormDialog
        open={isCustomAmenityOpen}
        onOpenChange={setIsCustomAmenityOpen}
        isOrganizer={true}
      />
    </div>
  );
}
