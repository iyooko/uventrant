import { 
  Home, 
  Map, 
  BookOpen, 
  PlayCircle, 
  SquarePen, 
  GraduationCap, 
  Award, 
  BarChart3, 
  Bookmark, 
  Settings, 
  LogOut 
} from 'lucide-react';

const SidebarItem = ({ icon: Icon, label, active = false }) => (
  <a
    href="#"
    className={`flex items-center gap-3 px-3 py-2 rounded-lg transition-all duration-200 ${
      active 
        ? 'bg-indigo-50 text-indigo-700 font-medium' 
        : 'text-slate-500 hover:bg-slate-50 hover:text-slate-900'
    }`}
  >
    <Icon size={18} className={active ? 'text-indigo-600' : 'text-slate-400'} />
    <span className="text-sm tracking-tight">{label}</span>
  </a>
);

const Sidebar = () => {
  const navItems = [
    { icon: Home, label: 'Home', active: true },
    { icon: Map, label: 'My Path' },
    { icon: BookOpen, label: 'Subjects' },
    { icon: PlayCircle, label: 'Lessons' },
    { icon: SquarePen, label: 'Practice' },
    { icon: GraduationCap, label: 'Entrance Exam' },
    { icon: Award, label: 'Mastery' },
    { icon: BarChart3, label: 'Progress' },
    { icon: Bookmark, label: 'Bookmarks' },
  ];

  return (
    <aside className="w-64 h-screen bg-white border-r border-slate-200 flex flex-col fixed left-0 top-0 z-50">
      <div className="p-8">
        <div className="flex items-center gap-2">
          <div className="w-8 h-8 bg-indigo-600 rounded-lg flex items-center justify-center">
            <span className="text-white font-bold text-xl">U</span>
          </div>
          <h1 className="text-xl font-bold tracking-tight text-slate-900">
            UV entrant
          </h1>
        </div>
      </div>

      <nav className="flex-1 px-4 space-y-0.5 overflow-y-auto custom-scrollbar">
        {navItems.map((item) => (
          <SidebarItem key={item.label} {...item} />
        ))}
      </nav>

      <div className="p-4 mt-auto border-t border-slate-100">
        <SidebarItem icon={Settings} label="Settings" />
        <SidebarItem icon={LogOut} label="Logout" />
      </div>
    </aside>
  );
};

export default Sidebar;
