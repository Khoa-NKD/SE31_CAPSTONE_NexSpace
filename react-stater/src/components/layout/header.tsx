
import { useUiString } from '@/components/ui/ui-text';
import React from 'react';
import { useRouter } from '@tanstack/react-router';
import { SidebarTrigger } from '../ui/sidebar';
import SearchInput from '../search-input';
import { Button } from '../ui/button';
import { ThemeModeToggle } from '../themes/theme-mode-toggle';
import { NotificationCenter } from '@/features/notifications/components/notification-center';
import { UserNav } from './user-nav';
import { Badge } from '../ui/badge';
import { ShieldCheck, Activity, Eye, Home } from '@/components/ui/hugeicons';
import { useAuthStore } from '@/features/auth/store/auth-store';
import { getUserRole } from '@/features/auth/utils/role-guard';
import { DashboardLanguageSwitcher } from './dashboard-language-switcher';
import { useLanguage } from '@/features/landing/context/language-context';

export default function Header() {
  const uiCopy = useUiString();
  const router = useRouter();
  const { language } = useLanguage();
  const user = useAuthStore((state) => state.user);
  const setAdminViewMode = useAuthStore((state) => state.setAdminViewMode);
  const role = getUserRole(user);

  const handleSwitchToCustomerView = () => {
    setAdminViewMode('customer');
    router.navigate({ to: '/', search: { view: 'customer' } });
  };

  const roleLabel =
    role === 'ADMIN'
      ? language === 'vi'
        ? 'QUẢN TRỊ VIÊN'
        : 'SUPER ADMIN'
      : role === 'ORGANIZER'
        ? language === 'vi'
          ? 'TRUNG TÂM ĐỐI TÁC'
          : 'ORGANIZER HUB'
        : language === 'vi'
          ? 'KHÁCH HÀNG'
          : 'CUSTOMER';

  return (
    <header className='bg-background/80 sticky top-0 z-20 flex h-14 shrink-0 items-center justify-between gap-1.5 sm:gap-2.5 lg:gap-4 border-b border-border/70 backdrop-blur-md px-2.5 sm:px-4'>
      {/* Left: Sidebar trigger + Prominent Global Search */}
      <div className='flex items-center gap-1.5 sm:gap-3 min-w-0 flex-1 max-w-xs sm:max-w-sm md:max-w-md'>
        <SidebarTrigger className='-ml-1 shrink-0' />
        <div className='flex-1 min-w-0'>
          <SearchInput />
        </div>
      </div>

      {/* Right: Cluster Telemetry + Role Badge + Theme Controls + Notifications */}
      <div className='flex items-center gap-1 sm:gap-1.5 xl:gap-2.5 shrink-0'>
        {/* Cluster Telemetry Status (AP-Southeast-1 Node & SLA) */}
        <div className='hidden xl:flex items-center gap-2 px-2.5 py-1 rounded-full bg-muted/40 border border-border/60 text-xs text-muted-foreground shrink-0'>
          <span className='relative flex h-2 w-2 shrink-0'>
            <span className='animate-ping absolute inline-flex h-full w-full rounded-full bg-emerald-400 opacity-75'></span>
            <span className='relative inline-flex rounded-full h-2 w-2 bg-emerald-500'></span>
          </span>
          <span className='font-mono text-[11px] font-medium text-foreground/90 whitespace-nowrap'>
            AP-Southeast-1 (HCM)
          </span>
          <span className='text-border'>|</span>
          <span className='font-mono text-[11px] text-emerald-600 dark:text-emerald-400 flex items-center gap-1 shrink-0'>
            <Activity className='h-3 w-3' />
            18ms
          </span>
          <span className='text-border hidden 2xl:inline'>|</span>
          <span className='hidden 2xl:flex items-center gap-1 text-[11px] font-medium text-foreground/80 shrink-0'>
            <ShieldCheck className='h-3.5 w-3.5 text-blue-500' />
            {language === 'vi' ? '99.98% Hoạt động' : '99.98% Uptime'}
          </span>
        </div>

        {/* Role Indicator */}
        <div className='hidden xl:flex items-center shrink-0'>
          <Badge
            variant='outline'
            className='font-mono text-[10px] tracking-wider font-semibold border-indigo-500/30 bg-indigo-500/10 text-indigo-600 dark:text-indigo-400 whitespace-nowrap'
          >
            {roleLabel}
          </Badge>
        </div>

        {/* Nút về trang chủ cho người dùng */}
        <Button
          variant='outline'
          size='sm'
          onClick={() => router.navigate({ to: '/' })}
          className='h-8 px-2 lg:px-2.5 text-xs font-semibold gap-1.5 border-border/80 bg-background hover:bg-muted/70 text-foreground transition-colors shadow-2xs cursor-pointer'
          title={uiCopy("Về trang chủ Landing Page")}
        >
          <Home className='size-3.5 text-indigo-600 dark:text-indigo-400 shrink-0' />
          <span className='hidden lg:inline'>{language === 'vi' ? 'Trang chủ' : 'Home'}</span>
        </Button>

        {/* Nút chuyển đổi sang giao diện Khách hàng cho Admin */}
        {role === 'ADMIN' && (
          <Button
            variant='outline'
            size='sm'
            onClick={handleSwitchToCustomerView}
            className='h-8 px-2 lg:px-2.5 text-xs font-semibold gap-1.5 border-indigo-200 dark:border-indigo-800 bg-indigo-50/60 dark:bg-indigo-950/40 text-indigo-700 dark:text-indigo-300 hover:bg-indigo-100 dark:hover:bg-indigo-900/60 shadow-2xs'
            title={language === 'vi' ? 'Chuyển sang trải nghiệm giao diện Khách hàng (Customer View / Marketplace)' : 'Switch to Customer View / Marketplace experience'}
          >
            <Eye className='size-3.5 text-indigo-600 dark:text-indigo-400 shrink-0' />
            <span className='hidden xl:inline'>{language === 'vi' ? 'Giao diện Khách hàng' : 'Customer View'}</span>
            <span className='hidden lg:inline xl:hidden'>{language === 'vi' ? 'Khách hàng' : 'Customer'}</span>
          </Button>
        )}

        {/* Theme Mode Toggle (Light/Dark) */}
        <ThemeModeToggle />
        <DashboardLanguageSwitcher />

        {/* Notification Center */}
        <NotificationCenter />

        {/* User Account Navigation */}
        <div className='pl-0.5 sm:pl-1'>
          <UserNav />
        </div>
      </div>
    </header>
  );
}
