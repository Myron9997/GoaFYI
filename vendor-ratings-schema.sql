-- Vendor Ratings and Reviews Table
-- This table stores ratings and reviews for vendors

CREATE TABLE public.vendor_ratings (
    id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
    vendor_id UUID REFERENCES public.vendors(id) ON DELETE CASCADE NOT NULL,
    reviewer_id UUID REFERENCES public.users(id) ON DELETE CASCADE NOT NULL,
    rating INTEGER NOT NULL CHECK (rating >= 1 AND rating <= 5),
    review_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    
    -- Ensure one rating per user per vendor
    UNIQUE(vendor_id, reviewer_id)
);

-- Create indexes for better performance
CREATE INDEX idx_vendor_ratings_vendor_id ON public.vendor_ratings(vendor_id);
CREATE INDEX idx_vendor_ratings_reviewer_id ON public.vendor_ratings(reviewer_id);
CREATE INDEX idx_vendor_ratings_rating ON public.vendor_ratings(rating);
CREATE INDEX idx_vendor_ratings_created_at ON public.vendor_ratings(created_at);

-- Create a function to get average rating for a vendor
CREATE OR REPLACE FUNCTION get_vendor_average_rating(vendor_uuid UUID)
RETURNS DECIMAL(3,2) AS $$
BEGIN
    RETURN (
        SELECT ROUND(AVG(rating)::DECIMAL, 2)
        FROM public.vendor_ratings 
        WHERE vendor_id = vendor_uuid
    );
END;
$$ LANGUAGE plpgsql;

-- Create a function to get rating count for a vendor
CREATE OR REPLACE FUNCTION get_vendor_rating_count(vendor_uuid UUID)
RETURNS INTEGER AS $$
BEGIN
    RETURN (
        SELECT COUNT(*)::INTEGER 
        FROM public.vendor_ratings 
        WHERE vendor_id = vendor_uuid
    );
END;
$$ LANGUAGE plpgsql;

-- Create a function to get rating distribution for a vendor
CREATE OR REPLACE FUNCTION get_vendor_rating_distribution(vendor_uuid UUID)
RETURNS TABLE(rating INTEGER, count BIGINT) AS $$
BEGIN
    RETURN QUERY
    SELECT 
        r.rating,
        COUNT(*) as count
    FROM public.vendor_ratings r
    WHERE r.vendor_id = vendor_uuid
    GROUP BY r.rating
    ORDER BY r.rating DESC;
END;
$$ LANGUAGE plpgsql;

-- Enable RLS
ALTER TABLE public.vendor_ratings ENABLE ROW LEVEL SECURITY;

-- RLS Policies for vendor_ratings
CREATE POLICY "Anyone can view ratings" ON public.vendor_ratings
    FOR SELECT USING (true);

CREATE POLICY "Authenticated users can create ratings" ON public.vendor_ratings
    FOR INSERT WITH CHECK (auth.uid() = reviewer_id);

CREATE POLICY "Users can update their own ratings" ON public.vendor_ratings
    FOR UPDATE USING (auth.uid() = reviewer_id);

CREATE POLICY "Users can delete their own ratings" ON public.vendor_ratings
    FOR DELETE USING (auth.uid() = reviewer_id);

-- Create trigger for updated_at
CREATE TRIGGER update_vendor_ratings_updated_at BEFORE UPDATE ON public.vendor_ratings
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
