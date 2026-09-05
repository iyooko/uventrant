import React from 'react';
import { CheckCircle2, ChevronRight } from 'lucide-react';

const LearningPath = ({ steps = [], activeGrade = 10 }) => {
  const grades = [9, 10, 11, 12];

  return (
    <div className="mt-12 bg-white rounded-3xl p-8 shadow-sm border border-slate-100">
      <div className="flex flex-col md:flex-row md:items-center justify-between gap-4 mb-8">
        <h2 className="text-xl font-bold text-slate-800">Learning Path</h2>
        <div className="flex gap-2 p-1 bg-slate-100 rounded-xl self-start md:self-auto">
          {grades.map((grade) => (
            <button
              key={grade}
              className={`px-4 py-1.5 rounded-lg text-sm font-semibold transition-all ${
                activeGrade === grade
                  ? 'bg-white text-indigo-600 shadow-sm'
                  : 'text-slate-500 hover:text-slate-700'
              }`}
            >
              Grade {grade}
            </button>
          ))}
        </div>
      </div>

      <div className="flex items-center gap-4 overflow-x-auto pb-4 scrollbar-hide">
        {steps.map((step, index) => (
          <React.Fragment key={index}>
            <div className="flex-shrink-0 w-64 p-5 rounded-2xl border border-slate-100 bg-slate-50/50">
              <div className="flex justify-between items-start mb-3">
                <span className={`text-[10px] uppercase font-bold tracking-widest px-2 py-0.5 rounded-md ${
                  step.status === 'Completed' ? 'bg-emerald-100 text-emerald-600' :
                  step.status === 'In Progress' ? 'bg-indigo-100 text-indigo-600' :
                  'bg-slate-200 text-slate-500'
                }`}>
                  {step.status}
                </span>
                {step.status === 'Completed' && <CheckCircle2 size={16} className="text-emerald-500" />}
              </div>
              <h4 className="font-bold text-slate-800 mb-1">{step.title}</h4>
              <p className="text-xs text-slate-500 leading-relaxed">{step.description}</p>
            </div>
            {index < steps.length - 1 && (
              <ChevronRight className="flex-shrink-0 text-slate-300" size={20} />
            )}
          </React.Fragment>
        ))}
      </div>
    </div>
  );
};

export default LearningPath;
