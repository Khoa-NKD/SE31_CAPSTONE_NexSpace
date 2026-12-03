import React, { useState } from 'react';
import { Navbar } from './navbar';
import { HeroSection } from './hero-section';
import { StickyTopSearchBar } from './sticky-top-search-bar';
import { MarketplaceShowcase } from './marketplace-showcase';
import { HowItWorksSection } from './how-it-works-section';
import { PartnerCtaSection } from './partner-cta-section';
import { ScrollToTopButton } from './scroll-to-top-button';
import { Footer } from './footer';
import { LandingSmoothScroll } from './landing-smooth-scroll';
import { LandingSpaceJourney } from './landing-space-journey';
import type { SearchCriteria } from './search-card';
import '../styles/landing-premium.css';

export default function LandingPage() {
  const [searchCriteria, setSearchCriteria] = useState<SearchCriteria>({
    mode: 'all',
    location: '',
    dateTime: 'today-flexible',
    capacity: '1 - 4 People'
  });
  const [filterCriteria, setFilterCriteria] = useState<SearchCriteria | null>(null);

  const handleSearch = (criteria: SearchCriteria) => {
    setFilterCriteria(criteria);
  };

  const handleFilterChange = (criteria: SearchCriteria) => {
    setFilterCriteria(criteria);
  };

  const handleResetFilters = () => {
    setFilterCriteria(null);
    setSearchCriteria({
      mode: 'all',
      location: '',
      dateTime: 'today-flexible',
      capacity: '1 - 4 People'
    });
  };

  return (
    <div
      data-landing-root='true'
      className='landing-scope landing-premium relative min-h-screen flex flex-col antialiased selection:bg-indigo-100 selection:text-indigo-900 dark:selection:bg-indigo-950 dark:selection:text-indigo-200'
      style={{ fontFamily: 'var(--font-app)' }}
    >
      <LandingSmoothScroll />
      {/* Dynamic Sticky Search Bar - Appears at top when scrolling past hero search */}
      <StickyTopSearchBar
        criteria={searchCriteria}
        onChangeCriteria={setSearchCriteria}
        onSearch={handleSearch}
        onFilterChange={handleFilterChange}
      />

      <main className='flex-1'>
        <LandingSpaceJourney
          hero={
            <>
              <Navbar sticky={false} />
              <HeroSection
                criteria={searchCriteria}
                onChangeCriteria={setSearchCriteria}
                onSearch={handleSearch}
                onFilterChange={handleFilterChange}
              />
            </>
          }
        >
          <MarketplaceShowcase
            filterCriteria={filterCriteria}
            onResetFilters={handleResetFilters}
          />
        </LandingSpaceJourney>

        {/* 04. How It Works */}
        <HowItWorksSection />

        {/* 05. Become a Partner CTA */}
        <PartnerCtaSection />
      </main>

      {/* Floating Scroll to Top Button */}
      <ScrollToTopButton />

      {/* 06. Footer */}
      <Footer />
    </div>
  );
}
