import { Bell, ChevronDown, HelpCircle } from 'lucide-react';

const Header = ({ name = "User" }) => {
  return (
    <header className="flex items-center justify-between mb-8">
      <div>
        <h1 className="text-2xl font-bold text-slate-900 flex items-center gap-2">
          Good morning, {name}! <span className="animate-bounce">👋</span>
        </h1>
        <p className="text-slate-500 mt-1">Here's what's happening with your college prep today.</p>
      </div>

      <div className="flex items-center gap-6">
        <button className="flex items-center gap-2 px-4 py-2 bg-slate-100 hover:bg-slate-200 text-slate-700 rounded-full text-sm font-medium transition-colors">
          <HelpCircle size={18} />
          How it works
        </button>

        <div className="relative">
          <button className="p-2 text-slate-400 hover:text-slate-600 transition-colors">
            <Bell size={24} />
          </button>
          <span className="absolute top-1.5 right-1.5 w-2.5 h-2.5 bg-red-500 border-2 border-white rounded-full"></span>
        </div>

        <div className="flex items-center gap-3 pl-6 border-l border-slate-200">
          <div className="text-right">
            <p className="text-sm font-semibold text-slate-900 leading-none">{name}</p>
            <p className="text-xs text-slate-500 mt-1 leading-none">Grade 12 • Science</p>
          </div>
          <div className="w-10 h-10 rounded-full bg-indigo-100 flex items-center justify-center text-indigo-600 font-bold border border-indigo-200">
            {name.charAt(0)}
          </div>
          <ChevronDown size={16} className="text-slate-400" />
        </div>
      </div>
    </header>
  );
};

export default Header;
