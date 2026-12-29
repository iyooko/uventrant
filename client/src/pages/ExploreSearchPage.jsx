import { useState, useEffect, useRef } from 'react';
import { Search, X, ChevronRight, Compass, AlertCircle, Loader2 } from 'lucide-react';
import Link from '../components/common/Link';

const API_BASE = 'http://localhost:5000';

const ExploreSearchPage = () => {
  const [query, setQuery] = useState('');
  const [results, setResults] = useState([]);
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState(null);
  const [hasSearched, setHasSearched] = useState(false);
  const [retryCount, setRetryCount] = useState(0);
  const inputRef = useRef(null);

  const trimmedQuery = query.trim();
  const isTooShort = trimmedQuery.length < 2;

  useEffect(() => {
    if (isTooShort) {
      return;
    }

    const controller = new AbortController();
    const timer = setTimeout(async () => {
      setLoading(true);
      setError(null);
      try {
        const res = await fetch(
          `${API_BASE}/api/concepts/search?q=${encodeURIComponent(trimmedQuery)}`,
          { signal: controller.signal }
        );
        if (!res.ok) {
          let message = `Request failed (${res.status})`;
          try {
            const errData = await res.json();
            if (errData?.message) message = errData.message;
          } catch {
            // ignore JSON parse error on error response
          }
          throw new Error(message);
        }
        const data = await res.json();
        setResults(Array.isArray(data) ? data : []);
        setHasSearched(true);
      } catch (err) {
        if (err.name === 'AbortError') return;
        setError(err.message || 'Unable to search concepts right now.');
        setResults([]);
        setHasSearched(true);
      } finally {
        if (!controller.signal.aborted) {
          setLoading(false);
        }
      }
    }, 250);

    return () => {
      clearTimeout(timer);
      controller.abort();
    };
  }, [trimmedQuery, isTooShort, retryCount]);

  const handleQueryChange = (e) => {
    const next = e.target.value;
    setQuery(next);
    if (next.trim().length < 2) {
      setResults([]);
      setLoading(false);
      setError(null);
      setHasSearched(false);
    }
  };

  const handleClear = () => {
    setQuery('');
    setResults([]);
    setError(null);
    setHasSearched(false);
    inputRef.current?.focus();
  };

  return (
    <div className="max-w-3xl mx-auto">
      <header className="mb-6 sm:mb-8">
        <div className="inline-flex items-center gap-2 px-3 py-1 rounded-full bg-indigo-50 text-indigo-700 text-xs font-semibold mb-3">
          <Compass size={14} aria-hidden="true" />
          <span>Knowledge Graph</span>
        </div>
        <h1 className="text-2xl sm:text-3xl font-bold text-slate-900 tracking-tight">
          Concept Explorer
        </h1>
        <p className="text-sm sm:text-base text-slate-500 mt-1.5">
          Search curriculum concepts to inspect where they appear and what you need to learn first.
        </p>
      </header>

      <section aria-label="Search concepts" className="mb-6">
        <label
          htmlFor="concept-search"
          className="block text-sm font-semibold text-slate-700 mb-2"
        >
          Search by concept name
        </label>
        <div className="relative">
          <Search
            size={18}
            aria-hidden="true"
            className="absolute left-4 top-1/2 -translate-y-1/2 text-slate-400 pointer-events-none"
          />
          <input
            ref={inputRef}
            id="concept-search"
            type="search"
            value={query}
            onChange={handleQueryChange}
            onKeyDown={(e) => {
              if (e.key === 'Escape' && query) {
                e.preventDefault();
                handleClear();
              }
            }}
            placeholder="e.g. Force, Atom, Quadratic equation..."
            autoComplete="off"
            aria-describedby="concept-search-hint"
            className="w-full pl-11 pr-11 py-3 sm:py-3.5 bg-slate-50 border border-slate-200 rounded-2xl text-slate-900 placeholder:text-slate-400 text-sm sm:text-base transition-colors focus:bg-white focus:border-indigo-500 focus:outline-none focus:ring-2 focus:ring-indigo-500/20"
          />
          {query && (
            <button
              type="button"
              onClick={handleClear}
              aria-label="Clear search"
              className="absolute right-3 top-1/2 -translate-y-1/2 p-1.5 rounded-lg text-slate-400 hover:text-slate-700 hover:bg-slate-200/60 focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-indigo-500"
            >
              <X size={16} aria-hidden="true" />
            </button>
          )}
        </div>
        <p id="concept-search-hint" className="text-xs text-slate-400 mt-2">
          Type at least 2 characters to search. Up to 5 closest matches are shown.
        </p>
      </section>

      <div aria-live="polite" className="space-y-3">
        {loading && (
          <div className="flex items-center gap-3 p-5 rounded-2xl border border-slate-100 bg-slate-50/70 text-slate-600 text-sm">
            <Loader2 size={18} className="animate-spin text-indigo-600" aria-hidden="true" />
            <span>Searching concepts...</span>
          </div>
        )}

        {!loading && error && (
          <div
            role="alert"
            className="p-5 rounded-2xl border border-red-200 bg-red-50 text-red-800 flex flex-col sm:flex-row sm:items-center justify-between gap-4"
          >
            <div className="flex items-start gap-3">
              <AlertCircle size={20} className="text-red-600 shrink-0 mt-0.5" aria-hidden="true" />
              <div>
                <p className="font-semibold text-sm">Could not load concepts</p>
                <p className="text-xs sm:text-sm text-red-700 mt-0.5">{error}</p>
              </div>
            </div>
            <button
              type="button"
              onClick={() => setRetryCount((c) => c + 1)}
              className="self-start sm:self-auto px-4 py-2 rounded-xl bg-white border border-red-200 text-red-700 text-xs font-semibold hover:bg-red-100 transition-colors focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-red-500"
            >
              Try again
            </button>
          </div>
        )}

        {!loading && !error && isTooShort && (
          <div className="p-8 rounded-2xl border border-dashed border-slate-200 bg-slate-50/40 text-center">
            <p className="text-sm font-medium text-slate-600">
              {trimmedQuery.length === 0
                ? 'Start typing above to explore concepts.'
                : 'Keep typing — enter at least 2 characters to search.'}
            </p>
          </div>
        )}

        {!loading && !error && !isTooShort && hasSearched && results.length === 0 && (
          <div className="p-8 rounded-2xl border border-slate-100 bg-slate-50/60 text-center">
            <p className="text-sm font-semibold text-slate-700">
              No concepts found for &ldquo;{trimmedQuery}&rdquo;
            </p>
            <p className="text-xs sm:text-sm text-slate-500 mt-1">
              Try a shorter keyword or check your spelling.
            </p>
          </div>
        )}

        {!loading && !error && results.length > 0 && (
          <ul className="space-y-3" aria-label="Search results">
            {results.map((concept) => (
              <li key={concept.id}>
                <Link
                  to={`/explore/${concept.id}`}
                  className="group flex items-center justify-between gap-4 p-4 sm:p-5 rounded-2xl border border-slate-100 bg-slate-50/50 hover:bg-indigo-50/40 hover:border-indigo-200 transition-all focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-indigo-500"
                >
                  <div className="min-w-0 flex-1">
                    <h2 className="font-bold text-slate-900 group-hover:text-indigo-700 transition-colors text-base truncate">
                      {concept.name}
                    </h2>
                    <p
                      className={`text-sm mt-1 truncate ${
                        concept.description ? 'text-slate-500' : 'text-slate-400 italic'
                      }`}
                    >
                      {concept.description || 'No description available.'}
                    </p>
                  </div>
                  <ChevronRight
                    size={18}
                    aria-hidden="true"
                    className="shrink-0 text-slate-300 group-hover:text-indigo-600 group-hover:translate-x-0.5 transition-all"
                  />
                </Link>
              </li>
            ))}
          </ul>
        )}
      </div>
    </div>
  );
};

export default ExploreSearchPage;
