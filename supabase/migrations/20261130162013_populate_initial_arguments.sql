-- =============================================
-- ThymeLine: Populate Root Ingredients
-- =============================================

INSERT INTO public.ingredients
	(category_id, ingredient_name)
SELECT
	c.category_id,
	v.ingredient_name
FROM (
	VALUES
        ('Vegetables', 'Onion'),
        ('Vegetables', 'Potato'),
        ('Vegetables', 'Carrot'),
        ('Vegetables', 'Garlic'),
        ('Meat and Poultry', 'Chicken'),
        ('Grains', 'Rice')
) AS v(category_name, ingredient_name) 
LEFT JOIN public.ingredient_categories AS c 
	ON v.category_name = c.category_name;

-- =============================================
-- ThymeLine: Populate Child Ingredients
-- =============================================
INSERT INTO public.ingredients
    (category_id, ingredient_name, parent_ingredient_id)
SELECT
    p.category_id,
    v.ingredient_name,
    p.ingredient_id
FROM (
    VALUES
        ('Onion', 'Yellow onion'),
        ('Onion', 'Red onion'),
        ('Onion', 'White onion'),
        ('Onion', 'Sweet onion'),

        ('Potato', 'Russet potato'),
        ('Potato', 'Red potato'),
        ('Potato', 'Yukon Gold potato'),

        ('Chicken', 'Chicken breast'),
        ('Chicken', 'Chicken thigh'),
        ('Chicken', 'Chicken wing'),
        ('Chicken', 'Ground chicken'),

        ('Rice', 'Jasmine rice'),
        ('Rice', 'Basmati rice'),
        ('Rice', 'Arborio rice')
) AS v(parent_name, ingredient_name) LEFT JOIN public.ingredients AS p ON v.parent_name = p.ingredient_name AND p.root_ingredient_id IS NOT NULL;