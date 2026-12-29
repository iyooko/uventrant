const TIER_STYLES = {
  SOURCE_EXPLICIT: 'bg-emerald-50 text-emerald-700 border-emerald-200',
  SOURCE_SUPPORTED: 'bg-indigo-50 text-indigo-700 border-indigo-200',
  PEDAGOGICAL_INFERENCE: 'bg-amber-50 text-amber-800 border-amber-200',
  UNRESOLVED: 'bg-slate-100 text-slate-600 border-slate-200',
};

const EvidenceBadge = ({ tier }) => {
  if (!tier) return null;
  const style = TIER_STYLES[tier] || TIER_STYLES.UNRESOLVED;

  return (
    <span
      className={`inline-flex items-center px-2 py-0.5 rounded-full text-[11px] font-semibold tracking-tight border ${style}`}
    >
      {tier}
    </span>
  );
};

export default EvidenceBadge;
