
from entity.freelancer_skill import FreelancerSkill

# Parameterized constructor
freelancer_skill = FreelancerSkill(
    freelancer_id=1,
    skill_id=1,
    proficiency_level="Advanced",
    years_of_experience=5
)

print("Original Freelancer Skill Details")
print(freelancer_skill)

# Getter test
print("\nGetter Test:", freelancer_skill.get_proficiency_level())

# Setter test
freelancer_skill.set_proficiency_level("Expert")

# Property setter test
freelancer_skill.years_of_experience = 6

print("\nUpdated Freelancer Skill Details")
print(freelancer_skill)

# Default constructor test
new_freelancer_skill = FreelancerSkill()

print("\nDefault Constructor Test")
print(new_freelancer_skill)
