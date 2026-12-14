-- Every task must have an owner. V5 left owner_id nullable only for tasks created before Stage 4;
-- those have all been given an owner, so the database can now enforce it.
-- This fails (and Flyway rolls it back) if any task still has no owner.
ALTER TABLE tasks ALTER COLUMN owner_id SET NOT NULL;
