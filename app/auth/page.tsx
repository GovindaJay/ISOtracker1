'use client';
import { useState } from 'react';
import { supabaseBrowser } from '@/lib/supabase-browser';
export default function AuthPage(){
  const supabase=supabaseBrowser();
  const [email,setEmail]=useState('');const [password,setPassword]=useState('');
  const [loading,setLoading]=useState(false);const [msg,setMsg]=useState<string|null>(null);
  const signIn=async(e:React.FormEvent)=>{e.preventDefault();setLoading(true);setMsg(null);
    const {error}=await supabase.auth.signInWithPassword({email,password});
    if(error) setMsg(error.message); else window.location.href='/' ; setLoading(false);};
  return(<main className='max-w-md mx-auto p-6'><h1 className='text-2xl font-semibold mb-4'>Sign in</h1>
    <form onSubmit={signIn} className='space-y-3'>
      <input className='w-full border rounded p-2' type='email' placeholder='Email' value={email} onChange={e=>setEmail(e.target.value)} required/>
      <input className='w-full border rounded p-2' type='password' placeholder='Password' value={password} onChange={e=>setPassword(e.target.value)} required/>
      <button className='px-4 py-2 rounded bg-black text-white' disabled={loading}>{loading?'Signing in...':'Sign in'}</button>
    </form>{msg && <p className='text-red-600 mt-3'>{msg}</p>}
    <p className='text-sm text-slate-600 mt-4'>Create yourself in Supabase Auth → Users for local dev.</p></main>);
}