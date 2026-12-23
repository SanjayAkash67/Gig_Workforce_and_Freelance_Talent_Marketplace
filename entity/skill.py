
class Skill:
    """Represents a technical or professional skill."""

    def __init__(
        self,
        skill_id: int = None,
        skill_name: str = "",
        description: str = ""
    ):
        self.__skill_id = skill_id
        self.__skill_name = skill_name
        self.__description = description

    # Getters and setters

    def get_skill_id(self):
        return self.__skill_id

    def set_skill_id(self, value):
        self.__skill_id = value

    def get_skill_name(self):
        return self.__skill_name

    def set_skill_name(self, value):
        self.__skill_name = value

    def get_description(self):
        return self.__description

    def set_description(self, value):
        self.__description = value

    # Python properties

    @property
    def skill_id(self):
        return self.__skill_id

    @skill_id.setter
    def skill_id(self, value):
        self.__skill_id = value

    @property
    def skill_name(self):
        return self.__skill_name

    @skill_name.setter
    def skill_name(self, value):
        self.__skill_name = value

    @property
    def description(self):
        return self.__description

    @description.setter
    def description(self, value):
        self.__description = value

    def __str__(self):
        return (
            f"Skill ID: {self.__skill_id}\n"
            f"Skill Name: {self.__skill_name}\n"
            f"Description: {self.__description}"
        )
