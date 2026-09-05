import Sidebar from './Sidebar';

const DashboardLayout = ({ children }) => {
  return (
    <div className="min-h-screen bg-slate-50 flex">
      <Sidebar />
      
      <main className="flex-1 ml-64 p-6 min-h-screen">
        <div className="h-full bg-white rounded-2xl shadow-sm border border-slate-200 p-8">
          {children}
        </div>
      </main>
    </div>
  );
};

export default DashboardLayout;
