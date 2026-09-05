import React, { useState } from 'react';
import { ChevronDown, HelpCircle } from 'lucide-react';

const FAQ_ITEMS = [
  {
    question: "What is UVentrant?",
    answer: "UVentrant is your personalized university entrance exam preparation dashboard that tracks your readiness."
  },
  {
    question: "How does the learning path work?",
    answer: "The learning path adapts based on your subject performance, highlighting focus topics you should master next."
  },
  {
    question: "How is my Readiness Score computed?",
    answer: "It is calculated as a weighted average of your progress across all active entrance subjects."
  }
];

const QuickHelp = () => {
  const [openIndex, setOpenIndex] = useState(null);

  const toggleItem = (index) => {
    setOpenIndex(openIndex === index ? null : index);
  };

  return (
    <div className="p-6 rounded-3xl border border-slate-100 bg-white shadow-sm flex flex-col gap-4">
      <div className="flex items-center gap-2 pb-2 border-b border-slate-50">
        <HelpCircle className="text-indigo-600" size={20} />
        <h3 className="font-bold text-slate-800">Quick Help</h3>
      </div>
      <div className="space-y-3">
        {FAQ_ITEMS.map((item, index) => {
          const isOpen = openIndex === index;
          return (
            <div key={index} className="border-b border-slate-50 last:border-0 pb-2 last:pb-0">
              <button
                onClick={() => toggleItem(index)}
                className="w-full flex items-center justify-between text-left font-semibold text-sm text-slate-700 hover:text-indigo-600 transition-colors py-1"
              >
                <span>{item.question}</span>
                <ChevronDown
                  size={16}
                  className={`text-slate-400 transition-transform duration-200 ${isOpen ? 'rotate-180 text-indigo-600' : ''}`}
                />
              </button>
              <div
                className={`overflow-hidden transition-all duration-200 ${
                  isOpen ? 'max-h-24 opacity-100 mt-1' : 'max-h-0 opacity-0'
                }`}
              >
                <p className="text-xs text-slate-500 leading-relaxed">
                  {item.answer}
                </p>
              </div>
            </div>
          );
        })}
      </div>
    </div>
  );
};

export default QuickHelp;
