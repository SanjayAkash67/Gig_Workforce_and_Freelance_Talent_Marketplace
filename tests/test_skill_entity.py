
from entity.skill import Skill

# Parameterized constructor
skill = Skill(
    skill_id=1,
    skill_name="Python",
    description="Python programming and application development"
)

print("Original Skill Details")
print(skill)

# Getter test
print("\nGetter Test:", skill.get_skill_name())

# Setter test
skill.set_skill_name("Advanced Python")

# Property setter test
skill.description = "Advanced Python development and automation"

print("\nUpdated Skill Details")
print(skill)

# Default constructor test
new_skill = Skill()

print("\nDefault Constructor Test")
print(new_skill)
