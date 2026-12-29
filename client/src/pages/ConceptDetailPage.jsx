import { useState, useEffect, useMemo } from 'react';
import {
  ArrowLeft,
  BookOpen,
  GitBranch,
  Layers,
  ChevronRight,
  AlertCircle,
  Loader2,
} from 'lucide-react';
import Link from '../components/common/Link';
import EvidenceBadge from '../components/explore/EvidenceBadge';

const API_BASE = 'http://localhost:5000';

const ConceptDetailPage = ({ conceptId }) => {
  const [showInferred, setShowInferred] = useState(true);
  const [retryCount, setRetryCount] = useState(0);
  const requestKey = `${conceptId}:${retryCount}`;
  const [fetchState, setFetchState] = useState({
    key: '',
    data: null,
    error: null,
    notFound: false,
  });

  useEffect(() => {
    const controller = new AbortController();

    fetch(`${API_BASE}/api/concepts/${encodeURIComponent(conceptId)}/context`, {
      signal: controller.signal,
    })
      .then(async (res) => {
        if (res.status === 404) {
          setFetchState({ key: requestKey, data: null, error: null, notFound: true });
          return;
        }
        if (!res.ok) {
          let message = `Request failed (${res.status})`;
          try {
            const errData = await res.json();
            if (errData?.message) message = errData.message;
          } catch {
            // ignore JSON parse error
          }
          throw new Error(message);
        }
        const json = await res.json();
        setFetchState({ key: requestKey, data: json, error: null, notFound: false });
      })
      .catch((err) => {
        if (err.name === 'AbortError') return;
        setFetchState({
          key: requestKey,
          data: null,
          error: err.message || 'Unable to load concept details.',
          notFound: false,
        });
      });

    return () => controller.abort();
  }, [conceptId, requestKey]);

  const loading = fetchState.key !== requestKey;
  const data = loading ? null : fetchState.data;
  const error = loading ? null : fetchState.error;
  const notFound = loading ? false : fetchState.notFound;

  const filteredPrerequisites = useMemo(() => {
    const list = data?.prerequisites || [];
    if (showInferred) return list;
    return list.filter((item) => item.evidence_tier !== 'PEDAGOGICAL_INFERENCE');
  }, [data, showInferred]);

  const groupedChain = useMemo(() => {
    const list = data?.chain || [];
    const filtered = showInferred
      ? list
      : list.filter((item) => item.evidence_tier !== 'PEDAGOGICAL_INFERENCE');

    const byDepth = new Map();
    for (const item of filtered) {
      const group = byDepth.get(item.depth) || [];
      group.push(item);
      byDepth.set(item.depth, group);
    }

    // Deepest first
    return Array.from(byDepth.entries())
      .sort(([depthA], [depthB]) => depthB - depthA)
      .map(([depth, items]) => ({ depth, items }));
  }, [data, showInferred]);

  const inferredCount = useMemo(() => {
    const chain = data?.chain || [];
    return chain.filter((item) => item.evidence_tier === 'PEDAGOGICAL_INFERENCE').length;
  }, [data]);

  return (
    <div className="max-w-4xl mx-auto">
      <div className="mb-6">
        <Link
          to="/explore"
          className="inline-flex items-center gap-2 text-sm font-semibold text-slate-600 hover:text-indigo-600 transition-colors rounded-lg px-2 py-1 -ml-2 focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-indigo-500"
        >
          <ArrowLeft size={16} aria-hidden="true" />
          <span>Back to Concept Explorer</span>
        </Link>
      </div>

      {loading && (
        <div
          aria-live="polite"
          className="flex items-center gap-3 p-6 rounded-2xl border border-slate-100 bg-slate-50/70 text-slate-600 text-sm"
        >
          <Loader2 size={18} className="animate-spin text-indigo-600" aria-hidden="true" />
          <span>Loading concept context...</span>
        </div>
      )}

      {!loading && notFound && (
        <div className="p-8 rounded-2xl border border-slate-200 bg-slate-50 text-center">
          <h1 className="text-xl font-bold text-slate-900">Concept not found</h1>
          <p className="text-sm text-slate-500 mt-1">
            We couldn&apos;t find a concept with ID &ldquo;{conceptId}&rdquo;.
          </p>
          <Link
            to="/explore"
            className="inline-flex items-center gap-2 mt-4 px-5 py-2.5 rounded-xl bg-indigo-600 text-white text-sm font-semibold hover:bg-indigo-700 transition-colors focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-indigo-500"
          >
            Search concepts
          </Link>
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
              <p className="font-semibold text-sm">Could not load concept</p>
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

      {!loading && !error && !notFound && data?.concept && (
        <div className="space-y-8">
          {/* Concept Header */}
          <header className="pb-6 border-b border-slate-100">
            <h1 className="text-2xl sm:text-3xl font-bold text-slate-900 tracking-tight">
              {data.concept.name}
            </h1>
            <p
              className={`mt-2 text-sm sm:text-base leading-relaxed ${
                data.concept.description ? 'text-slate-600' : 'text-slate-400 italic'
              }`}
            >
              {data.concept.description || 'No description available for this concept yet.'}
            </p>

            {/* Pedagogical inference toggle */}
            <div className="mt-5 flex flex-wrap items-center justify-between gap-3 p-3.5 rounded-2xl bg-slate-50 border border-slate-100">
              <div className="text-xs sm:text-sm text-slate-600">
                <span className="font-semibold text-slate-800">Pedagogical inferences</span>
                <span className="text-slate-500 ml-1.5">
                  ({inferredCount} in path)
                </span>
              </div>
              <label className="inline-flex items-center gap-2.5 cursor-pointer select-none">
                <input
                  type="checkbox"
                  checked={showInferred}
                  onChange={(e) => setShowInferred(e.target.checked)}
                  className="sr-only peer"
                />
                <span
                  aria-hidden="true"
                  className="relative w-10 h-6 bg-slate-300 rounded-full transition-colors peer-checked:bg-indigo-600 peer-focus-visible:ring-2 peer-focus-visible:ring-indigo-500 peer-focus-visible:ring-offset-2 after:content-[''] after:absolute after:top-0.5 after:left-0.5 after:w-5 after:h-5 after:bg-white after:rounded-full after:shadow-sm after:transition-transform peer-checked:after:translate-x-4"
                />
                <span className="text-xs sm:text-sm font-medium text-slate-700">
                  {showInferred ? 'Shown' : 'Hidden'}
                </span>
              </label>
            </div>
          </header>

          {/* Where it appears */}
          <section aria-labelledby="sources-heading">
            <div className="flex items-center gap-2 mb-4">
              <BookOpen size={18} className="text-indigo-600" aria-hidden="true" />
              <h2 id="sources-heading" className="text-lg font-bold text-slate-900">
                Where it appears
              </h2>
            </div>

            {data.sources.length === 0 ? (
              <p className="text-sm text-slate-500 p-4 rounded-2xl border border-slate-100 bg-slate-50/50">
                No textbook occurrences recorded for this concept.
              </p>
            ) : (
              <ul className="grid grid-cols-1 sm:grid-cols-2 gap-3">
                {data.sources.map((src, idx) => (
                  <li
                    key={`${src.grade}-${src.unit_number}-${src.subsection_title}-${idx}`}
                    className="p-4 rounded-2xl border border-slate-100 bg-slate-50/50"
                  >
                    <div className="flex items-center justify-between gap-2 mb-1.5">
                      <span className="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-semibold bg-indigo-50 text-indigo-700">
                        Grade {src.grade}
                      </span>
                      {src.page_number != null && (
                        <span className="text-xs font-medium text-slate-500">
                          Page {src.page_number}
                        </span>
                      )}
                    </div>
                    <p className="text-sm font-semibold text-slate-800">
                      Unit {src.unit_number}: {src.unit_title}
                    </p>
                    <p className="text-xs sm:text-sm text-slate-500 mt-0.5">
                      {src.subsection_title}
                    </p>
                  </li>
                ))}
              </ul>
            )}
          </section>

          {/* You need first (direct prerequisites) */}
          <section aria-labelledby="prereqs-heading">
            <div className="flex items-center gap-2 mb-4">
              <GitBranch size={18} className="text-indigo-600" aria-hidden="true" />
              <h2 id="prereqs-heading" className="text-lg font-bold text-slate-900">
                You need first
              </h2>
            </div>

            {filteredPrerequisites.length === 0 ? (
              <p className="text-sm text-slate-500 p-4 rounded-2xl border border-slate-100 bg-slate-50/50">
                {data.prerequisites.length > 0 && !showInferred
                  ? 'All direct prerequisites are pedagogical inferences (currently hidden).'
                  : 'No direct prerequisites recorded — this is a foundational concept.'}
              </p>
            ) : (
              <ul className="space-y-2.5">
                {filteredPrerequisites.map((item) => (
                  <li key={item.id}>
                    <Link
                      to={`/explore/${item.id}`}
                      className="group flex flex-wrap items-center justify-between gap-3 p-4 rounded-2xl border border-slate-100 bg-slate-50/50 hover:bg-indigo-50/40 hover:border-indigo-200 transition-all focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-indigo-500"
                    >
                      <span className="font-semibold text-slate-800 group-hover:text-indigo-700 transition-colors text-sm sm:text-base">
                        {item.name}
                      </span>
                      <div className="flex items-center gap-2.5">
                        <EvidenceBadge tier={item.evidence_tier} />
                        <ChevronRight
                          size={16}
                          aria-hidden="true"
                          className="text-slate-300 group-hover:text-indigo-600 transition-colors"
                        />
                      </div>
                    </Link>
                  </li>
                ))}
              </ul>
            )}
          </section>

          {/* Full learning path (grouped by depth, deepest first) */}
          <section aria-labelledby="chain-heading">
            <div className="flex items-center gap-2 mb-4">
              <Layers size={18} className="text-indigo-600" aria-hidden="true" />
              <h2 id="chain-heading" className="text-lg font-bold text-slate-900">
                Full learning path
              </h2>
            </div>

            {groupedChain.length === 0 ? (
              <p className="text-sm text-slate-500 p-4 rounded-2xl border border-slate-100 bg-slate-50/50">
                {data.chain.length > 0 && !showInferred
                  ? 'All items in the learning path are pedagogical inferences (currently hidden).'
                  : 'No prerequisite chain recorded for this concept.'}
              </p>
            ) : (
              <div className="space-y-5">
                {groupedChain.map((group) => (
                  <div
                    key={group.depth}
                    className="p-4 sm:p-5 rounded-2xl border border-slate-100 bg-slate-50/40"
                  >
                    <div className="flex items-center justify-between gap-2 mb-3">
                      <h3 className="text-xs font-bold uppercase tracking-wider text-slate-500">
                        Depth {group.depth}
                        {group.depth === 1 ? ' · Direct prerequisites' : ''}
                      </h3>
                      <span className="text-xs text-slate-400">
                        {group.items.length} {group.items.length === 1 ? 'concept' : 'concepts'}
                      </span>
                    </div>
                    <ul className="space-y-2">
                      {group.items.map((item) => (
                        <li key={`${group.depth}-${item.id}`}>
                          <Link
                            to={`/explore/${item.id}`}
                            className="group flex flex-wrap items-center justify-between gap-3 p-3.5 rounded-xl border border-slate-100 bg-white hover:border-indigo-200 hover:bg-indigo-50/30 transition-all focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-indigo-500"
                          >
                            <span className="font-medium text-slate-800 group-hover:text-indigo-700 transition-colors text-sm sm:text-base">
                              {item.name}
                            </span>
                            <div className="flex items-center gap-2.5">
                              <EvidenceBadge tier={item.evidence_tier} />
                              <ChevronRight
                                size={16}
                                aria-hidden="true"
                                className="text-slate-300 group-hover:text-indigo-600 transition-colors"
                              />
                            </div>
                          </Link>
                        </li>
                      ))}
                    </ul>
                  </div>
                ))}
              </div>
            )}
          </section>
        </div>
      )}
    </div>
  );
};

export default ConceptDetailPage;
