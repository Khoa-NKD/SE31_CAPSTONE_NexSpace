
import { UiText, useUiString } from '@/components/ui/ui-text';
import { Spinner as Loader2 } from '@/components/ui/spinner';
import React, { useEffect, useState } from 'react';
import { Link, useNavigate } from '@tanstack/react-router';
import { NexSpaceLogo } from '@/components/brand/logo';
import {
  ChevronDown,
  Check,
  ArrowLeft,
  CheckCircle2,
  ShieldCheck,
  ArrowRight,
  Building2
} from '@/components/ui/hugeicons';
import {
  DropdownMenu,
  DropdownMenuContent,
  DropdownMenuItem,
  DropdownMenuTrigger
} from '@/components/ui/dropdown-menu';
import { ThemeModeToggle } from '@/components/themes/theme-mode-toggle';
import { useLanguage } from '../../landing/context/language-context';
import { cn } from '@/lib/utils';
import { motion } from 'motion/react';
import { broadcastAuthSync } from '../utils/auth-sync';
import { authService } from '../api/auth-service';
import { useAuthStore } from '../store/auth-store';
import { getRoleHomeUrl, getSignInReturnPath } from '../utils/role-guard';
import { toast } from '@/lib/toast';
import type { UserDto } from '../api/types';

export default function VerifySuccessViewPage() {
  const uiCopy = useUiString();
  const { language, setLanguage } = useLanguage();
  const navigate = useNavigate();
  const [isProcessingAutoLogin] = useState(() => {
    if (typeof window !== 'undefined') {
      return Boolean(new URLSearchParams(window.location.search).get('token'));
    }
    return false;
  });

  useEffect(() => {
    const params = typeof window !== 'undefined' ? new URLSearchParams(window.location.search) : null;
    const token = params?.get('token');
    const email = params?.get('email') || undefined;
    const redirectParam = params?.get('redirect') || (typeof window !== 'undefined' ? sessionStorage.getItem('nexspace_auth_redirect') : null);

    if (token) {
      // Temporary stub while fetching me
      useAuthStore.getState().setAuth({
        user: {
          id: 0,
          userName: email || 'user',
          email: email || '',
          status: 'ACTIVE'
        } as unknown as UserDto,
        accessToken: token
      });

      authService
        .getMe()
        .then((user) => {
          useAuthStore.getState().setAuth({ user, accessToken: token });
          broadcastAuthSync({
            type: 'EMAIL_VERIFIED_SUCCESS',
            email: email || user.email,
            accessToken: token,
            user
          });
          toast.success(
            language === 'vi'
              ? `Xác thực và đăng nhập thành công! Chào mừng ${user.fullName || user.userName}`
              : `Successfully verified and signed in! Welcome ${user.fullName || user.userName}`
          );
          const target = getSignInReturnPath(redirectParam, user) || getRoleHomeUrl(user);
          if (typeof window !== 'undefined' && redirectParam) {
            sessionStorage.removeItem('nexspace_auth_redirect');
          }
          setTimeout(() => {
            if (target.startsWith('http')) {
              window.location.replace(target);
            } else {
              navigate({ to: target });
            }
          }, 800);
        })
        .catch(() => {
          broadcastAuthSync({ type: 'EMAIL_VERIFIED_SUCCESS', email, accessToken: token });
          setTimeout(() => {
            navigate({ to: '/' });
          }, 1000);
        });
      return;
    }

    // Fallback: Notify the original waiting sign-up tab via BroadcastChannel & localStorage
    broadcastAuthSync({ type: 'EMAIL_VERIFIED_SUCCESS' });

    // Try closing this tab immediately so the browser focuses back on the original tab
    try {
      window.open('', '_self', '');
      window.close();
    } catch {
      // Ignored if browser blocks window.close
    }

    const timer = setTimeout(() => {
      navigate({ to: '/auth/sign-in', search: { verified: 'true', email, redirect: redirectParam || undefined } });
    }, 1200);

    return () => clearTimeout(timer);
  }, [navigate, language]);

  const handleReturnToHomeOrSignIn = () => {
    try {
      window.open('', '_self', '');
      window.close();
    } catch {
      // Ignore
    }
    const redirectParam = typeof window !== 'undefined'
      ? new URLSearchParams(window.location.search).get('redirect') || sessionStorage.getItem('nexspace_auth_redirect')
      : null;
    navigate({ to: '/auth/sign-in', search: { verified: 'true', redirect: redirectParam || undefined } });
  };

  return (
    <div className='relative flex min-h-screen flex-col items-center justify-center overflow-hidden bg-white dark:bg-slate-950 md:grid lg:max-w-none lg:grid-cols-2 lg:px-0'>
      {/* Left Side: Hero Visual Panel */}
      <motion.div
        initial={{ opacity: 0, filter: 'blur(4px)' }}
        animate={{ opacity: 1, filter: 'blur(0px)' }}
        transition={{ duration: 0.5, ease: 'easeOut' }}
        className='relative hidden h-full flex-col lg:flex overflow-hidden bg-slate-900'
      >
        {/* Background Asset */}
        <img
          src='https://lh3.googleusercontent.com/aida-public/AB6AXuCl4gF0jK0Fes5_FTSU4HUixywxC48EjhF5h9tIDRp3e372ESWNcR1f3ylN2GHs6xEwxcjwl_IYJ4-LPmSkKG4GAhE6If4amR4LlU4H-VyjYEpo32skeg6ZbvOhMY5yJFyS-cGkQebWtMwEhPAg-uDSkSygLkCB5mFSlD39rUScTTChB7BBnMOZiTsU7x3VzvDksxU-6Dq4OlMmlvJwTXuL5trZVjYAMH6JhLDgVh8M1KdF-G7B5ozqGQ'
          alt={uiCopy("Premium Workspace")}
          className='absolute inset-0 h-full w-full object-cover object-center scale-105 motion-safe:transition-transform motion-safe:duration-1000'
          fetchPriority='high'
          decoding='async'
        />

        {/* Architectural Tone Overlays */}
        <div className='absolute inset-0 bg-slate-950/65 backdrop-blur-[1px]' />
        <div className='absolute inset-0 bg-gradient-to-t from-slate-950 via-slate-950/40 to-transparent' />
        <div className='absolute inset-0 bg-gradient-to-r from-slate-900/80 via-transparent to-slate-900/30' />

        <div className='relative z-20 flex h-full flex-col justify-between p-12 xl:p-16 w-full'>
          {/* Top Branding */}
          <div className='flex items-center justify-between'>
            <Link
              to='/'
              className='inline-flex items-center outline-none transition-transform active:scale-95 cursor-pointer'
              aria-label={uiCopy("Return to homepage")}
            >
              <NexSpaceLogo variant='horizontal' inverted className='h-10 w-auto' />
            </Link>
            <div className='inline-flex items-center gap-1.5 px-3 py-1 rounded-full bg-white/10 backdrop-blur-md border border-white/20 text-white shadow-sm'>
              <ShieldCheck className='w-3.5 h-3.5 text-emerald-400' />
              <span className='font-caption-code text-caption-code tracking-wider uppercase font-semibold text-white'><UiText value={"Identity Verified"} /></span>
            </div>
          </div>

          {/* Center Architectural Motif */}
          <div className='hidden lg:flex my-auto py-12 flex-col items-start opacity-70 hover:opacity-100 transition-opacity duration-300'>
            <div className='border-l-2 border-emerald-400/40 pl-6 space-y-2'>
              <div className='font-caption-code text-caption-code uppercase tracking-widest text-emerald-400'><UiText value={"Account Activation • Confirmed"} /></div>
              <div className='font-headline-sm text-headline-sm text-white font-semibold tracking-tight'><UiText value={"Seamless Access to Premium Workspaces"} /></div>
              <div className='flex items-center gap-3 pt-2 text-slate-300'>
                <span className='inline-flex items-center gap-1.5 font-label-sm text-label-sm'>
                  <Building2 className='w-4 h-4' /><UiText value={"On-Demand Desk & Meeting Rooms"} /></span>
              </div>
            </div>
          </div>

          {/* Bottom Quote & Metrics */}
          <div className='space-y-6 mt-auto'>
            <div className='space-y-3 max-w-xl'>
              <div className='font-display-hero text-white/30 leading-none select-none font-serif text-5xl'>
                "
              </div>
              <p className='font-headline-sm text-headline-sm lg:text-headline-md font-semibold text-white tracking-tight -mt-4 leading-snug'><UiText value={"Welcome aboard. Your identity has been authenticated and verified."} /></p>
              <p className='font-body-base text-body-base text-slate-300'><UiText value={"Enjoy frictionless workspace booking, resource management, and team collaboration."} /></p>
            </div>
          </div>
        </div>
      </motion.div>

      {/* Right Side: Content Section */}
      <motion.div
        initial={{ opacity: 0, x: 20, filter: 'blur(4px)' }}
        animate={{ opacity: 1, x: 0, filter: 'blur(0px)' }}
        transition={{ duration: 0.5, ease: 'easeOut', delay: 0.1 }}
        className='flex h-full w-full flex-col p-4 sm:p-6 lg:p-10 relative z-10'
      >
        {/* Static Header Navigation */}
        <header className='flex flex-wrap items-center justify-between gap-2 w-full'>
          <button
            type='button'
            onClick={handleReturnToHomeOrSignIn}
            className='inline-flex items-center gap-2 text-sm font-medium text-slate-500 hover:text-slate-900 dark:text-slate-400 dark:hover:text-white transition-colors outline-none cursor-pointer'
          >
            <ArrowLeft className='h-4 w-4' />
            {language === 'vi' ? 'Quay lại trang Đăng nhập' : 'Back to Sign In'}
          </button>

          {/* Micro-Utility Capsule */}
          <div className='flex items-center rounded-full border border-slate-200 dark:border-slate-800 bg-white/80 dark:bg-slate-950/80 p-0.5 shadow-sm backdrop-blur-md'>
            <ThemeModeToggle compact />
            <div className='mx-0.5 h-3.5 w-px bg-slate-200 dark:bg-slate-800' />
            <DropdownMenu>
              <DropdownMenuTrigger asChild>
                <button
                  type='button'
                  aria-label={uiCopy("Chuyển đổi ngôn ngữ / Switch Language")}
                  className='flex h-7 cursor-pointer items-center gap-1 rounded-full px-2.5 text-xs font-semibold text-slate-500 hover:bg-slate-100 hover:text-slate-900 dark:text-slate-400 dark:hover:bg-slate-800 dark:hover:text-white transition-all duration-150 active:scale-95 outline-none'
                >
                  <span className='text-sm leading-none'>{language === 'vi' ? '🇻🇳' : '🇺🇸'}</span>
                  <span className='text-[11px] font-bold uppercase tracking-wider'>{language}</span>
                  <ChevronDown className='h-3 w-3 opacity-60' />
                </button>
              </DropdownMenuTrigger>
              <DropdownMenuContent align='end' className='w-44 p-1.5 shadow-lg z-50 rounded-xl'>
                <DropdownMenuItem
                  onClick={() => setLanguage('vi')}
                  className={cn(
                    'flex cursor-pointer items-center justify-between rounded-md px-2.5 py-2 text-xs font-medium',
                    language === 'vi'
                      ? 'bg-indigo-50 font-bold text-indigo-700 dark:bg-indigo-950/60 dark:text-indigo-300'
                      : 'text-slate-700 dark:text-slate-200 hover:bg-slate-100 dark:hover:bg-slate-800'
                  )}
                >
                  <div className='flex items-center gap-2'>
                    <span className='text-base leading-none'>🇻🇳</span>
                    <span><UiText value={"Tiếng Việt (VI)"} /></span>
                  </div>
                  {language === 'vi' && (
                    <Check className='h-3.5 w-3.5 text-indigo-600 dark:text-indigo-400' />
                  )}
                </DropdownMenuItem>
                <DropdownMenuItem
                  onClick={() => setLanguage('en')}
                  className={cn(
                    'flex cursor-pointer items-center justify-between rounded-md px-2.5 py-2 text-xs font-medium',
                    language === 'en'
                      ? 'bg-indigo-50 font-bold text-indigo-700 dark:bg-indigo-950/60 dark:text-indigo-300'
                      : 'text-slate-700 dark:text-slate-200 hover:bg-slate-100 dark:hover:bg-slate-800'
                  )}
                >
                  <div className='flex items-center gap-2'>
                    <span className='text-base leading-none'>🇺🇸</span>
                    <span><UiText value={"English (EN)"} /></span>
                  </div>
                  {language === 'en' && (
                    <Check className='h-3.5 w-3.5 text-indigo-600 dark:text-indigo-400' />
                  )}
                </DropdownMenuItem>
              </DropdownMenuContent>
            </DropdownMenu>
          </div>
        </header>

        {/* Center Card Content */}
        <main className='flex flex-1 flex-col items-center justify-center py-10'>
          <div className='w-full max-w-[440px] text-center space-y-6'>
            {/* Animated Icon with Glow Ring */}
            <div className='relative mx-auto w-20 h-20'>
              <div className='absolute inset-0 rounded-full bg-emerald-500/20 animate-ping' />
              <div className='relative w-20 h-20 rounded-full bg-emerald-100 dark:bg-emerald-950/70 border border-emerald-500/30 text-emerald-600 dark:text-emerald-400 flex items-center justify-center shadow-lg'>
                <CheckCircle2 className='w-10 h-10 stroke-[2.5]' />
              </div>
            </div>

            <div className='space-y-2'>
              <h1 className='text-2xl sm:text-3xl font-bold tracking-tight text-slate-900 dark:text-white'>
                {isProcessingAutoLogin
                  ? language === 'vi'
                    ? 'Đang đăng nhập vào NexSpace...'
                    : 'Signing into NexSpace...'
                  : language === 'vi'
                    ? 'Xác thực email thành công!'
                    : 'Email Verified Successfully!'}
              </h1>
              <p className='text-sm text-slate-600 dark:text-slate-300 leading-relaxed max-w-sm mx-auto'>
                {isProcessingAutoLogin
                  ? language === 'vi'
                    ? 'Tài khoản của bạn đã được kích hoạt thành công. Đang tự động chuyển hướng vào hệ thống...'
                    : 'Your account is activated. Redirecting you to the platform...'
                  : language === 'vi'
                    ? 'Tài khoản của bạn đã được kích hoạt. Đang chuyển về trang đăng nhập...'
                    : 'Your account has been activated. Returning to sign in...'}
              </p>
            </div>

            <div className='pt-4 space-y-3'>
              {isProcessingAutoLogin ? (
                <div className='flex items-center justify-center gap-2 py-3 text-indigo-600 dark:text-indigo-400 font-medium'>
                  <Loader2 className='w-5 h-5' />
                  <span>{language === 'vi' ? 'Đang chuyển hướng...' : 'Redirecting...'}</span>
                </div>
              ) : (
                <>
                  <button
                    type='button'
                    onClick={handleReturnToHomeOrSignIn}
                    className='w-full h-11 bg-indigo-600 hover:bg-indigo-700 active:bg-indigo-800 text-white font-semibold rounded-lg flex items-center justify-center gap-2 shadow-md hover:shadow-lg active:scale-[0.98] transition-all outline-none focus:ring-4 focus:ring-indigo-600/25 cursor-pointer'
                  >
                    <span>{language === 'vi' ? 'Đăng nhập ngay' : 'Sign In Now'}</span>
                    <ArrowRight className='w-4 h-4 stroke-[2.5]' />
                  </button>

                  <Link
                    to='/'
                    className='w-full h-10 border border-slate-300 dark:border-slate-700 text-slate-700 dark:text-slate-300 hover:bg-slate-100 dark:hover:bg-slate-800 font-medium rounded-lg flex items-center justify-center transition-all'
                  >
                    <span>{language === 'vi' ? 'Về Trang chủ' : 'Return to Home'}</span>
                  </Link>
                </>
              )}
            </div>
          </div>
        </main>
      </motion.div>
    </div>
  );
}
