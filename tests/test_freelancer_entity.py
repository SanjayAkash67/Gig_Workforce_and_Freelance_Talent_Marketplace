
from decimal import Decimal
from entity.freelancer import Freelancer

# Parameterized constructor
freelancer = Freelancer(
    freelancer_id=1,
    full_name="Sanjay Kumar",
    email="sanjay@example.com",
    phone="9876543210",
    experience_years=5,
    hourly_rate=Decimal("1500.00")
)

print("Original Freelancer Details")
print(freelancer)

# Getter test
print("\nGetter Test:", freelancer.get_full_name())

# Setter test
freelancer.set_full_name("Sanjay Akash")

# Property setter test
freelancer.hourly_rate = Decimal("1800.00")

print("\nUpdated Freelancer Details")
print(freelancer)

# Default constructor test
new_freelancer = Freelancer()

print("\nDefault Constructor Test")
print(new_freelancer)
