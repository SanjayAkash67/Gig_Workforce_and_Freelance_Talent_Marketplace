
from decimal import Decimal
from entity.job import Job

# Parameterized constructor
job = Job(
    job_id=1,
    client_id=1,
    title="Python Developer",
    description="Develop a Python-based marketplace application",
    budget=Decimal("50000.00"),
    status="Open",
    posted_at="2026-12-23",
    deadline="2027-01-15"
)

print("Original Job Details")
print(job)

# Getter test
print("\nGetter Test:", job.get_title())

# Setter test
job.set_title("Senior Python Developer")

# Property setter test
job.budget = Decimal("65000.00")
job.status = "InProgress"

print("\nUpdated Job Details")
print(job)

# Default constructor test
new_job = Job()

print("\nDefault Constructor Test")
print(new_job)
