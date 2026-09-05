const ReadinessCard = ({ name = "Alex", percentage = 0, change = 0 }) => {
  const isPositive = change >= 0;

  return (
    <div className="relative overflow-hidden bg-gradient-to-br from-indigo-600 to-purple-700 rounded-3xl p-8 text-white shadow-xl shadow-indigo-200/50">
      <div className="relative z-10">
        <div className="flex justify-between items-start mb-4">
          <span className="text-indigo-100 font-medium uppercase tracking-wider text-sm">Entrance Readiness</span>
          <span className={`px-3 py-1 rounded-full text-xs font-bold flex items-center gap-1 ${isPositive ? 'bg-emerald-400/20 text-emerald-300' : 'bg-red-400/20 text-red-300'}`}>
            {isPositive ? '↑' : '↓'} {Math.abs(change)}% from last week
          </span>
        </div>

        <div className="flex items-baseline gap-2 mb-2">
          <span className="text-6xl font-bold">{percentage}%</span>
          <span className="text-indigo-200 text-lg">Ready</span>
        </div>

        <p className="text-indigo-100 max-w-[240px]">
          You're doing great, {name}! Complete 3 more mock tests to hit your goal.
        </p>
      </div>

      {/* Simple Sparkline SVG */}
      <div className="absolute bottom-0 left-0 w-full h-24 overflow-hidden pointer-events-none opacity-40">
        <svg viewBox="0 0 100 40" preserveAspectRatio="none" className="w-full h-full">
          <path
            d="M0 35 Q 10 32, 20 36 T 40 25 T 60 28 T 80 15 T 100 20 L 100 40 L 0 40 Z"
            fill="url(#gradient)"
            fillOpacity="0.3"
          />
          <path
            d="M0 35 Q 10 32, 20 36 T 40 25 T 60 28 T 80 15 T 100 20"
            fill="none"
            stroke="white"
            strokeWidth="2"
            strokeLinecap="round"
          />
          <defs>
            <linearGradient id="gradient" x1="0%" y1="0%" x2="0%" y2="100%">
              <stop offset="0%" stopColor="white" />
              <stop offset="100%" stopColor="transparent" />
            </linearGradient>
          </defs>
        </svg>
      </div>
    </div>
  );
};

export default ReadinessCard;
