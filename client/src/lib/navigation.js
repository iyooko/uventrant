import { useState, useEffect } from 'react';

const NAVIGATE_EVENT = 'uventrant:navigate';

export function navigate(to) {
  if (typeof window === 'undefined') return;
  if (window.location.pathname + window.location.search !== to) {
    window.history.pushState({}, '', to);
    window.dispatchEvent(new Event(NAVIGATE_EVENT));
  }
  window.scrollTo(0, 0);
}

export function usePathname() {
  const [pathname, setPathname] = useState(() =>
    typeof window !== 'undefined' ? window.location.pathname : '/'
  );

  useEffect(() => {
    const handleLocationChange = () => {
      setPathname(window.location.pathname);
    };

    window.addEventListener('popstate', handleLocationChange);
    window.addEventListener(NAVIGATE_EVENT, handleLocationChange);
    return () => {
      window.removeEventListener('popstate', handleLocationChange);
      window.removeEventListener(NAVIGATE_EVENT, handleLocationChange);
    };
  }, []);

  return pathname;
}
