-- SQL script to add the new 'owner' field and update readiness constraint
-- This will add the owner column and modify the readiness constraint to allow 0-3

-- Add the owner column to the control_status table
ALTER TABLE control_status 
ADD COLUMN IF NOT EXISTS owner VARCHAR(50);

-- Drop the existing readiness constraint (if it exists)
ALTER TABLE control_status 
DROP CONSTRAINT IF EXISTS control_status_readiness_range;

-- Add a new constraint that allows readiness values 0-3
ALTER TABLE control_status 
ADD CONSTRAINT control_status_readiness_range 
CHECK (readiness >= 0 AND readiness <= 3);

-- Update existing records to have a default owner value (optional)
-- You can uncomment the line below if you want to set a default owner for existing records
-- UPDATE control_status SET owner = 'IT' WHERE owner IS NULL;

-- Add a comment to document the owner field values
COMMENT ON COLUMN control_status.owner IS 'Owner of the control: IT, Product, or Both';

-- Add a comment to document the readiness field values
COMMENT ON COLUMN control_status.readiness IS 'Readiness level: 0=Not Started, 1=Not Ready, 2=In Progress, 3=Ready';
