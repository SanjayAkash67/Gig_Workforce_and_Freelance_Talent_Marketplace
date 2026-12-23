
class Review:
    """Represents a client's review of a completed contract."""

    def __init__(
        self,
        review_id: int = None,
        contract_id: int = None,
        rating: int = 0,
        comments: str = "",
        reviewed_at=None
    ):
        self.__review_id = review_id
        self.__contract_id = contract_id
        self.__rating = rating
        self.__comments = comments
        self.__reviewed_at = reviewed_at

    # Getters and setters

    def get_review_id(self):
        return self.__review_id

    def set_review_id(self, value):
        self.__review_id = value

    def get_contract_id(self):
        return self.__contract_id

    def set_contract_id(self, value):
        self.__contract_id = value

    def get_rating(self):
        return self.__rating

    def set_rating(self, value):
        self.__rating = value

    def get_comments(self):
        return self.__comments

    def set_comments(self, value):
        self.__comments = value

    def get_reviewed_at(self):
        return self.__reviewed_at

    def set_reviewed_at(self, value):
        self.__reviewed_at = value

    # Python properties

    @property
    def review_id(self):
        return self.__review_id

    @review_id.setter
    def review_id(self, value):
        self.__review_id = value

    @property
    def contract_id(self):
        return self.__contract_id

    @contract_id.setter
    def contract_id(self, value):
        self.__contract_id = value

    @property
    def rating(self):
        return self.__rating

    @rating.setter
    def rating(self, value):
        self.__rating = value

    @property
    def comments(self):
        return self.__comments

    @comments.setter
    def comments(self, value):
        self.__comments = value

    @property
    def reviewed_at(self):
        return self.__reviewed_at

    @reviewed_at.setter
    def reviewed_at(self, value):
        self.__reviewed_at = value

    def __str__(self):
        return (
            f"Review ID: {self.__review_id}\n"
            f"Contract ID: {self.__contract_id}\n"
            f"Rating: {self.__rating}/5\n"
            f"Comments: {self.__comments}\n"
            f"Reviewed At: {self.__reviewed_at}"
        )
