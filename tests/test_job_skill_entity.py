
from entity.job_skill import JobSkill

# Parameterized constructor
job_skill = JobSkill(
    job_id=1,
    skill_id=1,
    required_level="Advanced"
)

print("Original Job Skill Details")
print(job_skill)

# Getter test
print("\nGetter Test:", job_skill.get_required_level())

# Setter test
job_skill.set_required_level("Expert")

# Property setter test
job_skill.skill_id = 2

print("\nUpdated Job Skill Details")
print(job_skill)

# Default constructor test
new_job_skill = JobSkill()

print("\nDefault Constructor Test")
print(new_job_skill)
