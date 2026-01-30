'use client';
import { useEffect,useState } from 'react';
import Link from 'next/link';
import { supabaseBrowser } from '@/lib/supabase-browser';
export default function AuthButton(){
  const supabase=supabaseBrowser();
  const [email,setEmail]=useState<string|null>(null);
  useEffect(()=>{supabase.auth.getUser().then(({data})=>setEmail(data.user?.email??null))},[]);
  const signOut=async()=>{await supabase.auth.signOut();window.location.reload();};
  return email? (<div className='text-sm flex items-center gap-3'><span className='text-slate-600 hidden sm:inline'>Signed in as {email}</span><button onClick={signOut} className='underline'>Sign out</button></div>) : (<Link href='/auth' className='text-sm underline'>Sign in</Link>);
}