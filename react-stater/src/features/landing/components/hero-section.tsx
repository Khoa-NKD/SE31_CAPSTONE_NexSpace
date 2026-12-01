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
import { WORKSPACE_ASSETS } from '@/components/react-bits/grid-scan-workspace-layouts';
const loadGridScan = () => import('@/components/react-bits/GridScan');
// Start fetching the visible hero renderer alongside the page, before effect/observer callbacks.
const gridScanPreload = typeof window !== 'undefined' ? loadGridScan() : null;
void gridScanPreload?.catch(() => {});
const GridScan = lazy(() => gridScanPreload ?? loadGridScan());
const HERO_AURORA_COLORS = {
  light: ['#312e81', '#3730a3', '#075985', '#5b21b6'],
  dark: ['#c4b5fd', '#9fa9ff', '#4acbff', '#bfa2ff']
};
interface HeroSectionProps {
  criteria?: SearchCriteria;
  onChangeCriteria?: (criteria: SearchCriteria) => void;
  onSearch?: (criteria: SearchCriteria) => void;
  onFilterChange?: (criteria: SearchCriteria) => void;
}
export function HeroSection(props: HeroSectionProps) {
  const { resolvedTheme } = useTheme();
  const lightMode = resolvedTheme === 'light';
  const { language, t } = useLanguage();
  const vi = language === 'vi';
  const title = t('hero.title');
  const titleBreak = title.indexOf(vi ? ' phù hợp' : ' workspace');
  const titleLines =
    titleBreak > 0 ? [title.slice(0, titleBreak), title.slice(titleBreak + 1)] : [title];
  return (
    <section className='ns-hero' aria-labelledby='landing-title'>
      {Object.values(WORKSPACE_ASSETS).map((asset) => (
        <link
          key={asset.id}
          rel='preload'
          as='fetch'
          href={`${import.meta.env.BASE_URL}models/workspace/${asset.id}/${asset.file}`}
          crossOrigin='anonymous'
          fetchPriority='low'
        />
      ))}
      <DeferredEffect className='ns-hero-background' eager>
        <GridScan
          enableWebcam={false}
          enableGyro={false}
          showPreview={false}
          interactive
          parallax={1}
          clickEffect='ping'
          dpr={2}
          lightMode={lightMode}
          linesColor={lightMode ? '#9ba6bd' : '#495379'}
          scanColor={lightMode ? '#6354df' : '#aa97ff'}
          points
          autoScan
          workspaceObjects
          reflection={0.35}
          glow={0.6}
          scanDuration={4.2}
          scanDelay={4.5}
          intro
        />
      </DeferredEffect>
      <div className='ns-shell'>
        <div className='ns-hero-grid ns-hero-copy-depth'>
          <div className='ns-hero-copy'>
            <LandingReveal>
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
                    colors={HERO_AURORA_COLORS[lightMode ? 'light' : 'dark']}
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
