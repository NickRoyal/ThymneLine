-- =============================================
-- ThymeLine: Ingredient Hierarchy
-- =============================================

ALTER TABLE public.ingredients
ADD COLUMN parent_ingredient_id BIGINT;

-- Identify ingredients eligible to be parents
ALTER TABLE public.ingredients
ADD COLUMN root_ingredient_id BIGINT
	GENERATED ALWAYS AS (
		CASE
			WHEN parent_ingredient_id is NULL
			THEN ingredient_id
			ELSE NULL
		END
	) STORED;

-- Establish a unique reference for eligible parents
ALTER TABLE public.ingredients
ADD CONSTRAINT uq_root_ingredient_category
	UNIQUE(root_ingredient_id, category_id);

-- Enforce direct parent-child relationships
-- within the same ingredient category
ALTER TABLE public.ingredients
ADD CONSTRAINT fk_parent_ingredient
	FOREIGN KEY (parent_ingredient_id, category_id)
	REFERENCES public.ingredients (root_ingredient_id, category_id)
	ON DELETE RESTRICT;

-- Index the parent foreign key
CREATE INDEX idx_ingredients_parent_ingredient_id
	ON public.ingredients (parent_ingredient_id);
