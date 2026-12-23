
class FreelancerSkill:
    """Represents a skill associated with a freelancer."""

    def __init__(
        self,
        freelancer_id: int = None,
        skill_id: int = None,
        proficiency_level: str = "Beginner",
        years_of_experience: int = 0
    ):
        self.__freelancer_id = freelancer_id
        self.__skill_id = skill_id
        self.__proficiency_level = proficiency_level
        self.__years_of_experience = years_of_experience

    # Getters and setters

    def get_freelancer_id(self):
        return self.__freelancer_id

    def set_freelancer_id(self, value):
        self.__freelancer_id = value

    def get_skill_id(self):
        return self.__skill_id

    def set_skill_id(self, value):
        self.__skill_id = value

    def get_proficiency_level(self):
        return self.__proficiency_level

    def set_proficiency_level(self, value):
        self.__proficiency_level = value

    def get_years_of_experience(self):
        return self.__years_of_experience

    def set_years_of_experience(self, value):
        self.__years_of_experience = value

    # Python properties

    @property
    def freelancer_id(self):
        return self.__freelancer_id

    @freelancer_id.setter
    def freelancer_id(self, value):
        self.__freelancer_id = value

    @property
    def skill_id(self):
        return self.__skill_id

    @skill_id.setter
    def skill_id(self, value):
        self.__skill_id = value

    @property
    def proficiency_level(self):
        return self.__proficiency_level

    @proficiency_level.setter
    def proficiency_level(self, value):
        self.__proficiency_level = value

    @property
    def years_of_experience(self):
        return self.__years_of_experience

    @years_of_experience.setter
    def years_of_experience(self, value):
        self.__years_of_experience = value

    def __str__(self):
        return (
            f"Freelancer ID: {self.__freelancer_id}\n"
            f"Skill ID: {self.__skill_id}\n"
            f"Proficiency Level: {self.__proficiency_level}\n"
            f"Years of Experience: {self.__years_of_experience}"
        )
