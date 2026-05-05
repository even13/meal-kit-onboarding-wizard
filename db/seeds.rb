DietaryOption.upsert_all(
  [
    { name: "Vegetarian",  slug: "vegetarian",  position: 1 },
    { name: "Vegan",       slug: "vegan",        position: 2 },
    { name: "Pescatarian", slug: "pescatarian",  position: 3 },
    { name: "Gluten-free", slug: "gluten_free",  position: 4 },
    { name: "Dairy-free",  slug: "dairy_free",   position: 5 },
    { name: "Nut-free",    slug: "nut_free",     position: 6 }
  ],
  unique_by: :slug,
  update_only: %i[name position]
)
