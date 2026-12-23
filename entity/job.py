
from decimal import Decimal


class Job:
    """Represents a job posted by a client."""

    def __init__(
        self,
        job_id: int = None,
        client_id: int = None,
        title: str = "",
        description: str = "",
        budget: Decimal = Decimal("0.00"),
        status: str = "Open",
        posted_at=None,
        deadline=None
    ):
        self.__job_id = job_id
        self.__client_id = client_id
        self.__title = title
        self.__description = description
        self.__budget = budget
        self.__status = status
        self.__posted_at = posted_at
        self.__deadline = deadline

    # Getters and setters

    def get_job_id(self):
        return self.__job_id

    def set_job_id(self, value):
        self.__job_id = value

    def get_client_id(self):
        return self.__client_id

    def set_client_id(self, value):
        self.__client_id = value

    def get_title(self):
        return self.__title

    def set_title(self, value):
        self.__title = value

    def get_description(self):
        return self.__description

    def set_description(self, value):
        self.__description = value

    def get_budget(self):
        return self.__budget

    def set_budget(self, value):
        self.__budget = value

    def get_status(self):
        return self.__status

    def set_status(self, value):
        self.__status = value

    def get_posted_at(self):
        return self.__posted_at

    def set_posted_at(self, value):
        self.__posted_at = value

    def get_deadline(self):
        return self.__deadline

    def set_deadline(self, value):
        self.__deadline = value

    # Python properties

    @property
    def job_id(self):
        return self.__job_id

    @job_id.setter
    def job_id(self, value):
        self.__job_id = value

    @property
    def client_id(self):
        return self.__client_id

    @client_id.setter
    def client_id(self, value):
        self.__client_id = value

    @property
    def title(self):
        return self.__title

    @title.setter
    def title(self, value):
        self.__title = value

    @property
    def description(self):
        return self.__description

    @description.setter
    def description(self, value):
        self.__description = value

    @property
    def budget(self):
        return self.__budget

    @budget.setter
    def budget(self, value):
        self.__budget = value

    @property
    def status(self):
        return self.__status

    @status.setter
    def status(self, value):
        self.__status = value

    @property
    def posted_at(self):
        return self.__posted_at

    @posted_at.setter
    def posted_at(self, value):
        self.__posted_at = value

    @property
    def deadline(self):
        return self.__deadline

    @deadline.setter
    def deadline(self, value):
        self.__deadline = value

    def __str__(self):
        return (
            f"Job ID: {self.__job_id}\n"
            f"Client ID: {self.__client_id}\n"
            f"Title: {self.__title}\n"
            f"Description: {self.__description}\n"
            f"Budget: {self.__budget}\n"
            f"Status: {self.__status}\n"
            f"Posted At: {self.__posted_at}\n"
            f"Deadline: {self.__deadline}"
        )
