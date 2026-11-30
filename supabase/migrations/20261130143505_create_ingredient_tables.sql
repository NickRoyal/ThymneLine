-- =============================================
-- ThymeLine: Ingredient Categories
-- =============================================

CREATE TABLE public.ingredient_categories (
	category_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	category_name TEXT NOT NULL,
	description TEXT,
	created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

	CONSTRAINT category_name_not_empty
		CHECK (TRIM(category_name) <> '')
);

-- Prevent case-sensitive duplicate categories
CREATE UNIQUE INDEX uq_category_name
	ON public.ingredient_categories (LOWER(TRIM(category_name)));

-- =============================================
-- ThymeLine: Ingredients
-- =============================================

CREATE TABLE public.ingredients (
	ingredient_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	category_id BIGINT NOT NULL,
	ingredient_name TEXT NOT NULL,
	description TEXT,
	created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

	CONSTRAINT fk_ingredient_category
		FOREIGN KEY (category_id)
		REFERENCES public.ingredient_categories (category_id)
		ON DELETE RESTRICT,

	CONSTRAINT ingredient_name_not_empty
		CHECK (TRIM(ingredient_name) <> '')
);

-- Prevent case-sensitive duplicate ingredients
CREATE UNIQUE INDEX uq_ingredient_name
	ON public.ingredients (LOWER(TRIM(ingredient_name)));

-- Index the foreign key for efficient lookups
CREATE INDEX idx_ingredients_category_id
	ON public.ingredients (category_id);

-- =============================================
-- Row-Level Security
-- =============================================

ALTER TABLE public.ingredient_categories
	ENABLE ROW LEVEL SECURITY;

ALTER TABLE public.ingredients
	ENABLE ROW LEVEL SECURITY;