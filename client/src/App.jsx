import DashboardLayout from './components/layout/DashboardLayout';
import Header from './components/dashboard/Header';
import ReadinessCard from './components/dashboard/ReadinessCard';
import SubjectsGrid from './components/dashboard/SubjectsGrid';
import LearningPath from './components/dashboard/LearningPath';
import QuickHelp from './components/dashboard/QuickHelp';
import StudyTip from './components/dashboard/StudyTip';
import ExploreSearchPage from './pages/ExploreSearchPage';
import ConceptDetailPage from './pages/ConceptDetailPage';
import { usePathname } from './lib/navigation';
import { useState, useEffect } from 'react';

function App() {
  const pathname = usePathname();
  const [subjects, setSubjects] = useState([
    { name: 'Mathematics', icon: 'Calculator', percentage: 85, color: '#6366f1', focusTopic: 'Calculus', topicCount: 12 },
    { name: 'Physics', icon: 'Zap', percentage: 72, color: '#f59e0b', focusTopic: 'Thermodynamics', topicCount: 8 },
    { name: 'Chemistry', icon: 'FlaskConical', percentage: 64, color: '#10b981', focusTopic: 'Organic Chem', topicCount: 15 },
    { name: 'Biology', icon: 'Dna', percentage: 91, color: '#ec4899', focusTopic: 'Genetics', topicCount: 10 },
    { name: 'English', icon: 'BookOpen', percentage: 76, color: '#e11d48', focusTopic: 'Reading & Grammar', topicCount: 8 },
  ]);

  useEffect(() => {
    let cancelled = false;
    fetch('http://localhost:5000/api/subjects/progress')
      .then((res) => {
        if (!res.ok) throw new Error(`HTTP ${res.status}`);
        return res.json();
      })
      .then((data) => {
        if (cancelled || !Array.isArray(data)) return;
        setSubjects((prev) =>
          prev.map((s) => {
            const match = data.find((d) => d.name === s.name);
            return match ? { ...s, conceptCount: match.conceptCount } : s;
          })
        );
      })
      .catch(() => {
        // Backend down: keep the fallback subjects array untouched.
      });
    return () => { cancelled = true; };
  }, []);

  const exploreDetailMatch = pathname.match(/^\/explore\/([^/]+)\/?$/);
  const isExploreSearch = pathname === '/explore' || pathname === '/explore/';

  if (exploreDetailMatch) {
    return (
      <DashboardLayout>
        <ConceptDetailPage conceptId={decodeURIComponent(exploreDetailMatch[1])} />
      </DashboardLayout>
    );
  }

  if (isExploreSearch) {
    return (
      <DashboardLayout>
        <ExploreSearchPage />
      </DashboardLayout>
    );
  }

  const user = {
    name: "Alex",
    percentage: 78,
    change: 12
  };

  const learningSteps = [
    { title: 'Foundations', description: 'Mastering the basics of algebra and geometry.', status: 'Completed' },
    { title: 'Core Concepts', description: 'Deep dive into functions and trigonometry.', status: 'In Progress' },
    { title: 'Advanced Prep', description: 'Intensive mock exams and review sessions.', status: 'Upcoming' },
    { title: 'Final Review', description: 'Comprehensive review of all high-yield topics.', status: 'Upcoming' },
  ];

  return (
    <DashboardLayout>
      <Header name={user.name} />
      
      <div className="grid grid-cols-1 lg:grid-cols-3 gap-8">
        <div className="lg:col-span-2">
          <ReadinessCard 
            name={user.name} 
            percentage={user.percentage} 
            change={user.change} 
          />
        </div>
        
        <div className="space-y-6">
          <div className="p-6 rounded-3xl border border-slate-100 bg-white shadow-sm flex flex-col justify-center items-center text-center">
            <div className="w-16 h-16 bg-indigo-50 rounded-full flex items-center justify-center text-indigo-600 mb-4">
              <span className="text-2xl font-bold">3</span>
            </div>
            <h3 className="font-bold text-slate-800 mb-1">Upcoming Tasks</h3>
            <p className="text-sm text-slate-500">You have 3 practice sets scheduled for today.</p>
            <button className="mt-4 px-6 py-2 bg-indigo-600 text-white rounded-xl font-semibold text-sm hover:bg-indigo-700 transition-colors">
              View Schedule
            </button>
          </div>
          <QuickHelp />
        </div>
      </div>

      <SubjectsGrid subjects={subjects} />
      
      <LearningPath steps={learningSteps} activeGrade={11} />

      <div className="grid grid-cols-1 md:grid-cols-3 gap-6 mt-12">
        {[1, 2, 3].map((i) => (
          <div key={i} className="p-6 rounded-3xl border border-slate-100 bg-white hover:border-indigo-100 transition-colors shadow-sm">
            <div className="w-10 h-10 bg-indigo-100 rounded-lg flex items-center justify-center mb-4 text-indigo-600 font-bold">
              {i}
            </div>
            <h3 className="font-semibold text-slate-800">Resource {i}</h3>
            <p className="text-sm text-slate-500 mt-2">
              Access high-quality study materials and practice questions.
            </p>
          </div>
        ))}
      </div>

      <StudyTip />
    </DashboardLayout>
  );
}

export default App;
