
from entity.review import Review

# Parameterized constructor
review = Review(
    review_id=1,
    contract_id=1,
    rating=5,
    comments="Excellent work. Delivered the project on time.",
    reviewed_at="2026-12-23"
)

print("Original Review Details")
print(review)

# Getter test
print("\nGetter Test:", review.get_rating())

# Setter test
review.set_rating(4)

# Property setter tests
review.comments = "Very good work and communication."
review.reviewed_at = "2026-12-24"

print("\nUpdated Review Details")
print(review)

# Default constructor test
new_review = Review()

print("\nDefault Constructor Test")
print(new_review)
