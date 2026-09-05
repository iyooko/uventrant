import React, { useState } from 'react';
import { Star } from 'lucide-react';

const StudyTip = () => {
  const [visible, setVisible] = useState(true);

  if (!visible) return null;

  return (
    <div className="mt-12 p-4 rounded-2xl bg-amber-50/80 border border-amber-100 flex flex-col sm:flex-row sm:items-center justify-between gap-3 shadow-xs">
      <div className="flex items-center gap-3">
        <div className="w-8 h-8 rounded-lg bg-amber-100 flex items-center justify-center text-amber-600 shrink-0">
          <Star size={18} fill="currentColor" />
        </div>
        <div>
          <span className="text-xs font-bold text-amber-800 uppercase tracking-wider block">Study Tip of the Day</span>
          <p className="text-sm text-amber-900 mt-0.5">Focus on spacing your review sessions—30 minutes a day is more effective than 4 hours on weekends!</p>
        </div>
      </div>
      <button 
        onClick={() => setVisible(false)}
        className="self-end sm:self-auto px-4 py-1.5 bg-amber-600 hover:bg-amber-700 text-white rounded-xl text-xs font-semibold transition-colors shadow-xs shrink-0"
      >
        I understand
      </button>
    </div>
  );
};

export default StudyTip;
