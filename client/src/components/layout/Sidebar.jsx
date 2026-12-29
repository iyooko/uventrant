import { 
  Home, 
  Compass,
  Map, 
  BookOpen, 
  PlayCircle, 
  SquarePen, 
  GraduationCap, 
  Award, 
  BarChart3, 
  Bookmark, 
  Settings, 
  LogOut,
  X
} from 'lucide-react';
import Link from '../common/Link';
import { usePathname } from '../../lib/navigation';

const SidebarItem = ({ icon: Icon, label, to, active = false, onNavigate }) => {
  const classes = `flex items-center gap-3 px-3 py-2 rounded-lg transition-all duration-200 focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-indigo-500 ${
    active 
      ? 'bg-indigo-50 text-indigo-700 font-medium' 
      : 'text-slate-500 hover:bg-slate-50 hover:text-slate-900'
  }`;

  const content = (
    <>
      <Icon size={18} aria-hidden="true" className={active ? 'text-indigo-600' : 'text-slate-400'} />
      <span className="text-sm tracking-tight">{label}</span>
    </>
  );

  if (to) {
    return (
      <Link
        to={to}
        onClick={onNavigate}
        aria-current={active ? 'page' : undefined}
        className={classes}
      >
        {content}
      </Link>
    );
  }

  return (
    <a
      href="#"
      onClick={(e) => {
        e.preventDefault();
        if (onNavigate) onNavigate();
      }}
      className={classes}
    >
      {content}
    </a>
  );
};

const Sidebar = ({ open = false, onClose }) => {
  const pathname = usePathname();
  const isHome = pathname === '/';
  const isExplore = pathname === '/explore' || pathname.startsWith('/explore/');

  const navItems = [
    { icon: Home, label: 'Home', to: '/', active: isHome },
    { icon: Compass, label: 'Concept Explorer', to: '/explore', active: isExplore },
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
    <aside
      aria-label="Primary navigation"
      className={`w-64 h-screen bg-white border-r border-slate-200 flex flex-col fixed left-0 top-0 z-50 transition-transform duration-200 ease-out lg:translate-x-0 ${
        open ? 'translate-x-0' : '-translate-x-full'
      }`}
    >
      <div className="p-6 lg:p-8 flex items-center justify-between">
        <Link
          to="/"
          onClick={onClose}
          className="flex items-center gap-2 rounded-lg focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-indigo-500"
        >
          <div className="w-8 h-8 bg-indigo-600 rounded-lg flex items-center justify-center">
            <span className="text-white font-bold text-xl">U</span>
          </div>
          <h1 className="text-xl font-bold tracking-tight text-slate-900">
            UV entrant
          </h1>
        </Link>

        <button
          type="button"
          onClick={onClose}
          aria-label="Close navigation"
          className="lg:hidden p-1.5 rounded-lg text-slate-500 hover:bg-slate-100 hover:text-slate-900 focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-indigo-500"
        >
          <X size={20} aria-hidden="true" />
        </button>
      </div>

      <nav className="flex-1 px-4 space-y-0.5 overflow-y-auto custom-scrollbar">
        {navItems.map((item) => (
          <SidebarItem key={item.label} {...item} onNavigate={onClose} />
        ))}
      </nav>

      <div className="p-4 mt-auto border-t border-slate-100">
        <SidebarItem icon={Settings} label="Settings" onNavigate={onClose} />
        <SidebarItem icon={LogOut} label="Logout" onNavigate={onClose} />
      </div>
    </aside>
  );
};

export default Sidebar;
