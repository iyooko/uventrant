import React from 'react';
import * as LucideIcons from 'lucide-react';

const SubjectsGrid = ({ subjects = [] }) => {
  return (
    <div className="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 xl:grid-cols-5 gap-4 mt-8">
      {subjects.map((subject, index) => {
        const IconComponent = LucideIcons[subject.icon] || LucideIcons.Book;
        
        return (
          <div key={index} className="bg-white rounded-3xl p-6 shadow-sm border border-slate-100 flex flex-col gap-4">
            <div className="flex justify-between items-start">
              <div 
                className="w-12 h-12 rounded-2xl flex items-center justify-center text-white"
                style={{ backgroundColor: subject.color }}
              >
                <IconComponent size={24} />
              </div>
              <span className="text-2xl font-bold text-slate-800">{subject.percentage}%</span>
            </div>
            
            <div>
              <h3 className="font-bold text-slate-800 text-lg">{subject.name}</h3>
              <div className="w-full h-2 bg-slate-100 rounded-full mt-2 overflow-hidden">
                <div 
                  className="h-full rounded-full transition-all duration-500"
                  style={{ 
                    width: `${subject.percentage}%`,
                    backgroundColor: subject.color 
                  }}
                />
              </div>
            </div>
            
            <div className="pt-2 border-t border-slate-50">
              <p className="text-xs text-slate-400 uppercase font-semibold tracking-wider">Focus</p>
              <div className="flex justify-between items-center mt-1">
                <span className="text-sm font-medium text-slate-700">{subject.focusTopic}</span>
                <span className="text-xs bg-slate-100 text-slate-500 px-2 py-0.5 rounded-full">
                  {subject.conceptCount != null
                    ? `${subject.conceptCount} concepts`
                    : `${subject.topicCount} topics`}
                </span>
              </div>
            </div>
          </div>
        );
      })}
    </div>
  );
};

export default SubjectsGrid;
