'use client';
import { useEffect, useState } from 'react';
import Link from 'next/link';
import { useControlData, useUpdateControl, useCurrentUser } from '@/lib/hooks/useControlStatus';

type Row = {
  slug: string;
  title: string | null;
  drata_control_no: string | null;
  description: string | null;
  additional_info: string | null;
  current_status: string | null;
  next_steps: string | null;
  readiness: number | null;
  owner: string | null;
  updated_at: string | null;
};

function DataRow({left,children}:{left:string;children:React.ReactNode}){return(<tr className='align-top border-b'><td className='font-medium text-slate-700 whitespace-nowrap p-2 w-56'>{left}</td><td className='p-2'>{children}</td></tr>);}

export default function ControlEditor({slug}:{slug:string}){
  const { data: controlData, isLoading, error } = useControlData(slug);
  const { data: user } = useCurrentUser();
  const updateControl = useUpdateControl();
  
  const [edit, setEdit] = useState(false);
  const [localError, setLocalError] = useState<string | null>(null);
  const [additional, setAdditional] = useState('');
  const [status, setStatus] = useState('');
  const [nextSteps, setNextSteps] = useState('');
  const [readiness, setReadiness] = useState<number>(1);
  const [drataControlNo, setDrataControlNo] = useState('');
  const [description, setDescription] = useState('');
  const [owner, setOwner] = useState<string>('');

  // Update local state when control data changes
  useEffect(() => {
    if (controlData) {
      setAdditional(controlData.additional_info ?? '');
      setStatus(controlData.current_status ?? '');
      setNextSteps(controlData.next_steps ?? '');
      setReadiness(controlData.readiness ?? 1);
      setDrataControlNo(controlData.drata_control_no ?? '');
      setDescription(controlData.description ?? '');
      setOwner(controlData.owner ?? '');
    }
  }, [controlData]);

  const save = async () => {
    setLocalError(null);
    try {
      await updateControl.mutateAsync({
        slug,
        updates: {
          additional_info: additional,
          current_status: status,
          next_steps: nextSteps,
          readiness,
          drata_control_no: drataControlNo,
          description: description,
          owner: owner,
          updated_by: user?.id,
        }
      });
      setEdit(false);
    } catch (err) {
      setLocalError(err instanceof Error ? err.message : 'Failed to save changes');
    }
  };

  if (isLoading) return <p className='p-6'>Loading…</p>;
  if (error) return <p className='p-6 text-red-600'>Error: {error.message}</p>;
  if (!controlData) return <p className='p-6'>No data found for "{slug}".</p>;
  return(<div className='max-w-5xl mx-auto p-6'>
    <Link href='/' className='text-sm underline mb-3 inline-block'>← Back to Dashboard</Link>
    <h1 className='text-2xl font-semibold mb-4'>{controlData.title??slug.replace(/-/g,' ')}</h1>
    <div className='rounded-2xl border shadow bg-white'><table className='w-full text-sm'><tbody>
      <DataRow left='Control Name'>{controlData.title}</DataRow>
      <DataRow left='Drata Control NO.'><input type='text' className='w-full border rounded p-2' value={drataControlNo} onChange={e=>setDrataControlNo(e.target.value)} disabled={!edit} placeholder='Enter Drata Control Number'/></DataRow>
      <DataRow left='Description'><textarea className='w-full border rounded p-2' rows={5} value={description} onChange={e=>setDescription(e.target.value)} disabled={!edit} placeholder='Enter control description'/></DataRow>
      <DataRow left='Additional Information'><textarea className='w-full border rounded p-2' rows={5} value={additional} onChange={e=>setAdditional(e.target.value)} disabled={!edit} placeholder='Notes, references, evidence links, owners, cadence, etc.'/></DataRow>
      <DataRow left='Current Status'><textarea className='w-full border rounded p-2' rows={5} value={status} onChange={e=>setStatus(e.target.value)} disabled={!edit} placeholder='e.g., Enabled on all prod servers via OS auto-update; weekly patch cycle for containers via GitHub Actions.'/></DataRow>
      <DataRow left='Next Steps'><textarea className='w-full border rounded p-2' rows={5} value={nextSteps} onChange={e=>setNextSteps(e.target.value)} disabled={!edit} placeholder='e.g., Expand to workstations; attach evidence of last two patch runs; add Jira automation for failed patches.'/></DataRow>
      <DataRow left='Control Readiness'><div className='flex items-center gap-4'>{[0,1,2,3].map(n=>(<label key={n} className='flex items-center gap-2'><input type='radio' name='readiness' value={n} checked={readiness===n} onChange={()=>setReadiness(n)} disabled={!edit}/><span>{n}</span></label>))}</div></DataRow>
      <DataRow left='Owner'><div className='flex items-center gap-4'>{['IT','Product','Both'].map(option=>(<label key={option} className='flex items-center gap-2'><input type='radio' name='owner' value={option} checked={owner===option} onChange={()=>setOwner(option)} disabled={!edit}/><span>{option}</span></label>))}</div></DataRow>
    </tbody></table></div>
    <div className='mt-4 flex items-center gap-3'>
      {!edit?(<button onClick={()=>setEdit(true)} className='px-4 py-2 rounded bg-black text-white'>Edit</button>):(<>
        <button onClick={save} className='px-4 py-2 rounded bg-black text-white' disabled={updateControl.isPending}>{updateControl.isPending?'Saving…':'Save'}</button>
        <button onClick={()=>{setEdit(false);setAdditional(controlData.additional_info??'');setStatus(controlData.current_status??'');setNextSteps(controlData.next_steps??'');setReadiness(controlData.readiness??1);setDrataControlNo(controlData.drata_control_no??'');setDescription(controlData.description??'');setOwner(controlData.owner??'');}} className='px-4 py-2 rounded border'>Cancel</button>
      </>)}
      <div className='text-xs text-slate-500'>Last updated: {controlData.updated_at? new Date(controlData.updated_at).toLocaleString():'—'}</div>
    </div>
    {localError && <p className='text-red-600 mt-2'>{localError}</p>}
  </div>);
}