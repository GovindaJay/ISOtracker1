'use client';
import Link from 'next/link';
import { useMemo } from 'react';
import { controlsByColumn } from '@/data/controls';
import { useControlStatus } from '@/lib/hooks/useControlStatus';

type ControlWithReadiness = {
  id: string;
  label: string;
  columnId: string;
  readiness: number;
  owner: string;
};

export default function ColCard({title,columnId,ownerFilter}:{title:string;columnId:string;ownerFilter:'All' | 'IT' | 'Product'}){
  const items = controlsByColumn(columnId);
  const slugs = items.map(item => item.id);
  
  const { data: controlStatusData, isLoading, error } = useControlStatus(slugs);

  // Transform the data to include readiness and owner information
  const controlsWithReadiness = useMemo((): ControlWithReadiness[] => {
    if (!controlStatusData) {
      return items.map(item => ({ ...item, readiness: 0, owner: '' }));
    }

    // Create maps of slug to readiness and owner
    const readinessMap = new Map(controlStatusData.map(item => [item.slug, item.readiness]));
    const ownerMap = new Map(controlStatusData.map(item => [item.slug, item.owner]));

    return items.map(item => ({ 
      ...item, 
      readiness: readinessMap.get(item.id) ?? 0,
      owner: ownerMap.get(item.id) ?? ''
    }));
  }, [controlStatusData, items]);

  const getReadinessColor = (readiness: number) => {
    switch (readiness) {
      case 0: return 'bg-gray-300';
      case 1: return 'bg-red-500';
      case 2: return 'bg-yellow-500';
      case 3: return 'bg-green-500';
      default: return 'bg-gray-400';
    }
  };

  const getReadinessTooltip = (readiness: number) => {
    switch (readiness) {
      case 0: return 'Readiness Level 0 - Not Started';
      case 1: return 'Readiness Level 1 - Not Ready';
      case 2: return 'Readiness Level 2 - In Progress';
      case 3: return 'Readiness Level 3 - Ready';
      default: return 'Unknown Readiness Level';
    }
  };

  // Filter controls based on owner filter
  const filteredControls = controlsWithReadiness.filter(control => {
    if (ownerFilter === 'All') return true;
    if (ownerFilter === 'IT') return control.owner === 'IT' || control.owner === 'Both';
    if (ownerFilter === 'Product') return control.owner === 'Product' || control.owner === 'Both';
    return true;
  });

  if (isLoading) {
    return (
      <div className='rounded-2xl shadow p-3 bg-white/70 backdrop-blur border border-slate-200 min-h-[340px] flex flex-col w-64'>
        <h3 className='font-semibold text-slate-800 text-sm mb-2 sticky top-0 bg-white/80 py-1 z-10'>{title}</h3>
        <div className='space-y-1 overflow-auto'>
          {items.map(it => (
            <div key={it.id} className='block w-full text-left text-[13px] px-2 py-1 rounded'>
              <div className='animate-pulse bg-gray-200 h-4 rounded'></div>
            </div>
          ))}
        </div>
      </div>
    );
  }

  return (
    <div className='rounded-2xl shadow p-3 bg-white/70 backdrop-blur border border-slate-200 min-h-[340px] flex flex-col w-64'>
      <h3 className='font-semibold text-slate-800 text-sm mb-2 sticky top-0 bg-white/80 py-1 z-10'>{title}</h3>
      <div className='space-y-1 overflow-auto'>
        {filteredControls.map(control => (
          <Link 
            key={control.id} 
            href={`/control/${control.id}`} 
            className='flex items-center gap-2 w-full text-left text-[13px] px-2 py-1 rounded hover:bg-slate-100 active:bg-slate-200 focus:outline-none focus:ring-1 focus:ring-slate-300'
          >
            <div 
              className={`w-2 h-2 rounded-full flex-shrink-0 ${
                control.readiness === 0 
                  ? 'border border-black bg-transparent' 
                  : getReadinessColor(control.readiness)
              }`}
              title={getReadinessTooltip(control.readiness)}
            ></div>
            <span className='flex-1'>{control.label}</span>
          </Link>
        ))}
      </div>
    </div>
  );
}