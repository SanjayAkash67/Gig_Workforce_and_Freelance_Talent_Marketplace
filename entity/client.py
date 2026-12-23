
class Client:
    """Represents a client registered on the freelance marketplace."""

    def __init__(
        self,
        client_id: int = None,
        full_name: str = "",
        email: str = "",
        phone: str = "",
        company_name: str = "",
        created_at=None
    ):
        self.__client_id = client_id
        self.__full_name = full_name
        self.__email = email
        self.__phone = phone
        self.__company_name = company_name
        self.__created_at = created_at

    # Getters and setters

    def get_client_id(self):
        return self.__client_id

    def set_client_id(self, client_id):
        self.__client_id = client_id

    def get_full_name(self):
        return self.__full_name

    def set_full_name(self, full_name):
        self.__full_name = full_name

    def get_email(self):
        return self.__email

    def set_email(self, email):
        self.__email = email

    def get_phone(self):
        return self.__phone

    def set_phone(self, phone):
        self.__phone = phone

    def get_company_name(self):
        return self.__company_name

    def set_company_name(self, company_name):
        self.__company_name = company_name

    def get_created_at(self):
        return self.__created_at

    def set_created_at(self, created_at):
        self.__created_at = created_at

    # Python properties

    @property
    def client_id(self):
        return self.__client_id

    @client_id.setter
    def client_id(self, value):
        self.__client_id = value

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
    def company_name(self):
        return self.__company_name

    @company_name.setter
    def company_name(self, value):
        self.__company_name = value

    @property
    def created_at(self):
        return self.__created_at

    @created_at.setter
    def created_at(self, value):
        self.__created_at = value

    def __str__(self):
        return (
            f"Client ID: {self.__client_id}\n"
            f"Name: {self.__full_name}\n"
            f"Email: {self.__email}\n"
            f"Phone: {self.__phone}\n"
            f"Company: {self.__company_name}\n"
            f"Created At: {self.__created_at}"
        )
