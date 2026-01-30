import { useQuery, useMutation, useQueryClient } from '@tanstack/react-query';
import { supabaseBrowser } from '../supabase-browser';

export type ControlStatus = {
  slug: string;
  readiness: number;
  owner: string;
};

export type ControlData = {
  slug: string;
  title?: string;
  drata_control_no?: string;
  description?: string;
  additional_info?: string;
  current_status?: string;
  next_steps?: string;
  readiness: number;
  owner?: string;
  updated_at?: string;
  updated_by?: string;
};

// Hook to fetch control status for multiple controls (used by ColCard)
export function useControlStatus(slugs: string[]) {
  return useQuery({
    queryKey: ['controlStatus', slugs.sort()],
    queryFn: async (): Promise<ControlStatus[]> => {
      if (slugs.length === 0) return [];
      
      const supabase = supabaseBrowser();
      const { data, error } = await supabase
        .from('control_status')
        .select('slug, readiness, owner')
        .in('slug', slugs);

      if (error) {
        console.error('Error fetching control status:', error);
        throw error;
      }

      return data || [];
    },
    enabled: slugs.length > 0,
    staleTime: 5 * 60 * 1000, // 5 minutes
  });
}

// Hook to fetch detailed control data for a single control (used by ControlEditor)
export function useControlData(slug: string) {
  return useQuery({
    queryKey: ['controlData', slug],
    queryFn: async (): Promise<ControlData | null> => {
      const supabase = supabaseBrowser();
      const { data, error } = await supabase
        .from('control_status')
        .select('*')
        .eq('slug', slug)
        .single();

      if (error) {
        if (error.code === 'PGRST116') {
          // No data found for this control
          return null;
        }
        console.error('Error fetching control data:', error);
        throw error;
      }

      return data;
    },
    enabled: !!slug,
    staleTime: 5 * 60 * 1000, // 5 minutes
  });
}

// Hook to update control data
export function useUpdateControl() {
  const queryClient = useQueryClient();

  return useMutation({
    mutationFn: async ({ 
      slug, 
      updates 
    }: { 
      slug: string; 
      updates: Partial<ControlData> 
    }) => {
      const supabase = supabaseBrowser();
      const { error } = await supabase
        .from('control_status')
        .update(updates)
        .eq('slug', slug);

      if (error) {
        console.error('Error updating control:', error);
        throw error;
      }
    },
    onSuccess: (_, { slug }) => {
      // Invalidate and refetch related queries
      queryClient.invalidateQueries({ queryKey: ['controlData', slug] });
      queryClient.invalidateQueries({ queryKey: ['controlStatus'] });
    },
  });
}

// Hook to get current user
export function useCurrentUser() {
  return useQuery({
    queryKey: ['currentUser'],
    queryFn: async () => {
      const supabase = supabaseBrowser();
      const { data: userData } = await supabase.auth.getUser();
      return userData.user;
    },
    staleTime: 10 * 60 * 1000, // 10 minutes
  });
}
