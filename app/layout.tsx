'use client';
import './globals.css'
import type { Metadata } from 'next'
import Link from 'next/link'
import AuthButton from '@/components/AuthButton'
import { QueryClient, QueryClientProvider } from '@tanstack/react-query'
import { ReactQueryDevtools } from '@tanstack/react-query-devtools'
import { useState } from 'react'

export default function RootLayout({children}:{children:React.ReactNode}){
  const [queryClient] = useState(() => new QueryClient({
    defaultOptions: {
      queries: {
        staleTime: 5 * 60 * 1000, // 5 minutes
        gcTime: 10 * 60 * 1000, // 10 minutes (formerly cacheTime)
        retry: 1,
        refetchOnWindowFocus: false,
      },
    },
  }));

  return(
    <html lang='en'>
      <body>
        <QueryClientProvider client={queryClient}>
          <header className='px-6 py-5 border-b bg-white/80 backdrop-blur sticky top-0 z-30'>
            <div className='max-w-7xl mx-auto flex items-center justify-between gap-4'>
              <div><h1 className='text-2xl font-semibold'>ISO 27001 Compliance Dashboard</h1></div>
              <div className='flex items-center gap-6'><Link href='/' className='text-sm text-white bg-blue-600 hover:bg-blue-700 border border-blue-600 hover:border-blue-700 px-3 py-1 rounded transition-colors'>Home</Link><AuthButton/></div>
            </div>
          </header>
          {children}
          <ReactQueryDevtools initialIsOpen={false} />
        </QueryClientProvider>
      </body>
    </html>
  );
}