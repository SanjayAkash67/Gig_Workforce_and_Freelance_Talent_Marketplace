
class JobSkill:
    """Represents a skill required for a particular job."""

    def __init__(
        self,
        job_id: int = None,
        skill_id: int = None,
        required_level: str = "Beginner"
    ):
        self.__job_id = job_id
        self.__skill_id = skill_id
        self.__required_level = required_level

    # Getters and setters

    def get_job_id(self):
        return self.__job_id

    def set_job_id(self, value):
        self.__job_id = value

    def get_skill_id(self):
        return self.__skill_id

    def set_skill_id(self, value):
        self.__skill_id = value

    def get_required_level(self):
        return self.__required_level

    def set_required_level(self, value):
        self.__required_level = value

    # Python properties

    @property
    def job_id(self):
        return self.__job_id

    @job_id.setter
    def job_id(self, value):
        self.__job_id = value

    @property
    def skill_id(self):
        return self.__skill_id

    @skill_id.setter
    def skill_id(self, value):
        self.__skill_id = value

    @property
    def required_level(self):
        return self.__required_level

    @required_level.setter
    def required_level(self, value):
        self.__required_level = value

    def __str__(self):
        return (
            f"Job ID: {self.__job_id}\n"
            f"Skill ID: {self.__skill_id}\n"
            f"Required Level: {self.__required_level}"
        )
