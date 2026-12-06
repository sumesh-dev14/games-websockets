ALTER TABLE "commentary" ALTER COLUMN "tags" SET DATA TYPE jsonb USING "tags"::jsonb;--> statement-breakpoint
DO $$
BEGIN
	IF EXISTS (SELECT 1 FROM "matches" WHERE "end_time" IS NULL) THEN
		RAISE EXCEPTION 'Cannot require matches.end_time while rows contain NULL; set an end time for those matches and rerun the migration';
	END IF;
END
$$;--> statement-breakpoint
ALTER TABLE "matches" ALTER COLUMN "end_time" SET NOT NULL;