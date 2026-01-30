'use client';
import { useState } from 'react';
import ColCard from '@/components/ColCard'
import { columns } from '@/data/controls'

export default function Page(){
  const [ownerFilter, setOwnerFilter] = useState<'All' | 'IT' | 'Product'>('All');
  
  return(
    <main className='min-h-screen'>
      <div className='max-w-full overflow-x-auto p-6'>
        {/* Filter Controls */}
        <div className='flex justify-end items-center mb-6'>
          <div className='flex items-center gap-3'>
            <span className='text-sm font-medium text-slate-700'>Filter:</span>
            {['All', 'IT', 'Product'].map(option => (
              <label key={option} className='flex items-center gap-1 cursor-pointer'>
                <input 
                  type='radio' 
                  name='ownerFilter' 
                  value={option}
                  checked={ownerFilter === option}
                  onChange={(e) => setOwnerFilter(e.target.value as 'All' | 'IT' | 'Product')}
                  className='w-3 h-3'
                />
                <span className='text-sm'>{option}</span>
              </label>
            ))}
          </div>
        </div>
        
        {/* Dashboard Columns */}
        <div className='flex flex-nowrap gap-4'>
          {columns.map(col=>(<div key={col.id} className='flex-shrink-0'><ColCard title={col.title} columnId={col.id} ownerFilter={ownerFilter}/></div>))}
        </div>
        
        <div className='mt-6 text-xs text-slate-500'>Tip: Click <span className='font-medium'>Automatic Security Updates</span> under <span className='font-medium'>Network & System Security</span> to view the drafted control page.</div>
      </div>
    </main>
  );
}