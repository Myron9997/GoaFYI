-- Vendor Views Tracking Table
-- This table tracks when viewers visit vendor profiles

CREATE TABLE public.vendor_views (
    id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
    vendor_id UUID REFERENCES public.vendors(id) ON DELETE CASCADE NOT NULL,
    viewer_id UUID REFERENCES public.users(id) ON DELETE CASCADE,
    ip_address INET,
    user_agent TEXT,
    viewed_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Create indexes for better performance
CREATE INDEX idx_vendor_views_vendor_id ON public.vendor_views(vendor_id);
CREATE INDEX idx_vendor_views_viewer_id ON public.vendor_views(viewer_id);
CREATE INDEX idx_vendor_views_viewed_at ON public.vendor_views(viewed_at);
CREATE INDEX idx_vendor_views_vendor_viewer ON public.vendor_views(vendor_id, viewer_id);

-- Create a function to get view count for a vendor
CREATE OR REPLACE FUNCTION get_vendor_view_count(vendor_uuid UUID)
RETURNS INTEGER AS $$
BEGIN
    RETURN (
        SELECT COUNT(*)::INTEGER 
        FROM public.vendor_views 
        WHERE vendor_id = vendor_uuid
    );
END;
$$ LANGUAGE plpgsql;

-- Create a function to get unique view count for a vendor (one view per user)
CREATE OR REPLACE FUNCTION get_vendor_unique_view_count(vendor_uuid UUID)
RETURNS INTEGER AS $$
BEGIN
    RETURN (
        SELECT COUNT(DISTINCT COALESCE(viewer_id, ip_address))::INTEGER 
        FROM public.vendor_views 
        WHERE vendor_id = vendor_uuid
    );
END;
$$ LANGUAGE plpgsql;

-- Enable RLS
ALTER TABLE public.vendor_views ENABLE ROW LEVEL SECURITY;

-- RLS Policies for vendor_views
CREATE POLICY "Anyone can view vendor view counts" ON public.vendor_views
    FOR SELECT USING (true);

CREATE POLICY "Authenticated users can track views" ON public.vendor_views
    FOR INSERT WITH CHECK (auth.uid() IS NOT NULL);

-- Create trigger for updated_at
CREATE TRIGGER update_vendor_views_updated_at BEFORE UPDATE ON public.vendor_views
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
