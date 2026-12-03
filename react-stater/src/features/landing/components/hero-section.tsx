import { lazy } from 'react';
import { useTheme } from '@/components/themes/theme-provider';
import { ArrowDown, Search } from '@/components/ui/hugeicons';
import { SearchCard, type SearchCriteria } from './search-card';
import { useLanguage } from '../context/language-context';
import BlurText from '@/components/react-bits/BlurText';
import { AuroraText } from '@/components/ui/aurora-text';
import { DeferredEffect } from '@/components/react-bits/effect-boundary';
import { LandingReveal } from './landing-effects';
import { highlightSearchCard } from './search-card-highlight';
import { scrollLandingTo } from './landing-smooth-scroll';
import { useLandingJourneyProgress } from './landing-space-journey';
const GridScan = lazy(() => import('@/components/react-bits/GridScan'));
const HERO_COLORS = [
  'var(--ns-hero-violet)',
  'var(--ns-hero-blue)',
  'var(--ns-hero-lilac)',
  'var(--ns-hero-violet)'
];
const REFLECTION_SOURCES = [
  '.ns-hero-aurora',
  '.ns-primary-link',
  '#landing-search-card button[type="submit"]'
];
interface HeroSectionProps {
  criteria?: SearchCriteria;
  onChangeCriteria?: (criteria: SearchCriteria) => void;
  onSearch?: (criteria: SearchCriteria) => void;
  onFilterChange?: (criteria: SearchCriteria) => void;
}
export function HeroSection(props: HeroSectionProps) {
  const { language, t } = useLanguage();
  const { resolvedTheme } = useTheme();
  const lightMode = resolvedTheme === 'light';
  const travelProgress = useLandingJourneyProgress();
  const vi = language === 'vi';
  const title = t('hero.title');
  const titleBreak = title.indexOf(vi ? ' phù hợp' : ' workspace');
  const titleLines =
    titleBreak > 0 ? [title.slice(0, titleBreak), title.slice(titleBreak + 1)] : [title];
  return (
    <section className='ns-hero' aria-labelledby='landing-title'>
      <DeferredEffect className='ns-hero-background' eager>
        <GridScan
          enableWebcam={false}
          enableGyro={false}
          showPreview={false}
          interactive={false}
          parallax={0}
          travelProgress={travelProgress}
          clickEffect='none'
          dpr={1.5}
          lightMode={lightMode}
          linesColor={lightMode ? '#9da5b8' : '#505b74'}
          scanColor={lightMode ? '#817697' : '#9a90bf'}
          points
          autoScan
          reflection={0.65}
          reflectionSources={REFLECTION_SOURCES}
          depthFade={0.78}
          shading={0.7}
          glow={0.42}
          scanDuration={2.4}
          scanDelay={1.6}
          intro
        />
      </DeferredEffect>
      <div className='ns-shell'>
        <div className='ns-hero-grid ns-hero-copy-depth'>
          <div className='ns-hero-copy'>
            <LandingReveal className='ns-hero-eyebrow'>
              <p className='ns-eyebrow'>
                <span className='ns-status-dot' />
                {vi ? 'KHÔNG GIAN MỚI. CẢM HỨNG MỚI.' : 'A NEW SPACE. A FRESH PERSPECTIVE.'}
              </p>
            </LandingReveal>
            <h1 id='landing-title' className='ns-hero-title'>
              {titleLines.map((line, index) =>
                index === 1 ? (
                  <AuroraText
                    key={`${language}-${index}`}
                    className='ns-hero-aurora'
                    colors={HERO_COLORS}
                    speed={0.8}
                  >
                    {line}
                  </AuroraText>
                ) : (
                  <BlurText
                    key={`${language}-${index}`}
                    text={line}
                    animateBy='words'
                    trigger='load'
                    delay={32}
                    stepDuration={0.2}
                    blur={4}
                    distance={12}
                    animationFrom={{ opacity: 1, filter: 'blur(2px)', y: 8 }}
                    animationTo={[{ opacity: 1, filter: 'blur(0px)', y: 0 }]}
                    className='ns-heading-reveal'
                  />
                )
              )}
            </h1>
            <LandingReveal delay={0.1}>
              <p className='ns-hero-description'>{t('hero.subtitle')}</p>
            </LandingReveal>
            <LandingReveal delay={0.16} className='ns-hero-links'>
              <a
                href='#landing-search-card'
                className='ns-primary-link'
                onClick={(event) => {
                  highlightSearchCard();
                  const target = document.getElementById('landing-search-card');
                  if (target) {
                    event.preventDefault();
                    scrollLandingTo(target);
                    target
                      .querySelector<HTMLInputElement>('#search-location')
                      ?.focus({ preventScroll: true });
                  }
                }}
              >
                {vi ? 'Tìm không gian của bạn' : 'Find your space'}
                <Search
                  size={18}
                  className='transition-transform duration-200 group-hover:scale-110'
                />
              </a>
              <a
                href='#how-it-works'
                className='ns-text-link'
                onClick={(event) => {
                  const target = document.getElementById('how-it-works');
                  if (target) {
                    event.preventDefault();
                    scrollLandingTo(target);
                  }
                }}
              >
                {vi ? 'Cách hoạt động' : 'How it works'}
                <ArrowDown size={16} />
              </a>
            </LandingReveal>
          </div>
        </div>
        <div className='ns-search-wrap ns-hero-search-depth'>
          <LandingReveal delay={0.18}>
            <SearchCard {...props} />
          </LandingReveal>
        </div>
      </div>
    </section>
  );
}
