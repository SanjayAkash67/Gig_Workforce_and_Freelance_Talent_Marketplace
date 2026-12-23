
from decimal import Decimal


class Freelancer:
    """Represents a freelancer registered on the marketplace."""

    def __init__(
        self,
        freelancer_id: int = None,
        full_name: str = "",
        email: str = "",
        phone: str = "",
        experience_years: int = 0,
        hourly_rate: Decimal = Decimal("0.00"),
        created_at=None
    ):
        self.__freelancer_id = freelancer_id
        self.__full_name = full_name
        self.__email = email
        self.__phone = phone
        self.__experience_years = experience_years
        self.__hourly_rate = hourly_rate
        self.__created_at = created_at

    # Getters and setters

    def get_freelancer_id(self):
        return self.__freelancer_id

    def set_freelancer_id(self, value):
        self.__freelancer_id = value

    def get_full_name(self):
        return self.__full_name

    def set_full_name(self, value):
        self.__full_name = value

    def get_email(self):
        return self.__email

    def set_email(self, value):
        self.__email = value

    def get_phone(self):
        return self.__phone

    def set_phone(self, value):
        self.__phone = value

    def get_experience_years(self):
        return self.__experience_years

    def set_experience_years(self, value):
        self.__experience_years = value

    def get_hourly_rate(self):
        return self.__hourly_rate

    def set_hourly_rate(self, value):
        self.__hourly_rate = value

    def get_created_at(self):
        return self.__created_at

    def set_created_at(self, value):
        self.__created_at = value

    # Python properties

    @property
    def freelancer_id(self):
        return self.__freelancer_id

    @freelancer_id.setter
    def freelancer_id(self, value):
        self.__freelancer_id = value

    @property
    def full_name(self):
        return self.__full_name

    @full_name.setter
    def full_name(self, value):
        self.__full_name = value

    @property
    def email(self):
        return self.__email

    @email.setter
    def email(self, value):
        self.__email = value

    @property
    def phone(self):
        return self.__phone

    @phone.setter
    def phone(self, value):
        self.__phone = value

    @property
    def experience_years(self):
        return self.__experience_years

    @experience_years.setter
    def experience_years(self, value):
        self.__experience_years = value

    @property
    def hourly_rate(self):
        return self.__hourly_rate

    @hourly_rate.setter
    def hourly_rate(self, value):
        self.__hourly_rate = value

    @property
    def created_at(self):
        return self.__created_at

    @created_at.setter
    def created_at(self, value):
        self.__created_at = value

    def __str__(self):
        return (
            f"Freelancer ID: {self.__freelancer_id}\n"
            f"Name: {self.__full_name}\n"
            f"Email: {self.__email}\n"
            f"Phone: {self.__phone}\n"
            f"Experience: {self.__experience_years} years\n"
            f"Hourly Rate: {self.__hourly_rate}\n"
            f"Created At: {self.__created_at}"
        )
