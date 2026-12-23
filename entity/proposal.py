
from decimal import Decimal


class Proposal:
    """Represents a freelancer's proposal for a job."""

    def __init__(
        self,
        proposal_id: int = None,
        job_id: int = None,
        freelancer_id: int = None,
        proposed_amount: Decimal = Decimal("0.00"),
        cover_letter: str = "",
        skill_match_score: Decimal = Decimal("0.00"),
        status: str = "Pending",
        submitted_at=None
    ):
        self.__proposal_id = proposal_id
        self.__job_id = job_id
        self.__freelancer_id = freelancer_id
        self.__proposed_amount = proposed_amount
        self.__cover_letter = cover_letter
        self.__skill_match_score = skill_match_score
        self.__status = status
        self.__submitted_at = submitted_at

    # Getters and setters

    def get_proposal_id(self):
        return self.__proposal_id

    def set_proposal_id(self, value):
        self.__proposal_id = value

    def get_job_id(self):
        return self.__job_id

    def set_job_id(self, value):
        self.__job_id = value

    def get_freelancer_id(self):
        return self.__freelancer_id

    def set_freelancer_id(self, value):
        self.__freelancer_id = value

    def get_proposed_amount(self):
        return self.__proposed_amount

    def set_proposed_amount(self, value):
        self.__proposed_amount = value

    def get_cover_letter(self):
        return self.__cover_letter

    def set_cover_letter(self, value):
        self.__cover_letter = value

    def get_skill_match_score(self):
        return self.__skill_match_score

    def set_skill_match_score(self, value):
        self.__skill_match_score = value

    def get_status(self):
        return self.__status

    def set_status(self, value):
        self.__status = value

    def get_submitted_at(self):
        return self.__submitted_at

    def set_submitted_at(self, value):
        self.__submitted_at = value

    # Python properties

    @property
    def proposal_id(self):
        return self.__proposal_id

    @proposal_id.setter
    def proposal_id(self, value):
        self.__proposal_id = value

    @property
    def job_id(self):
        return self.__job_id

    @job_id.setter
    def job_id(self, value):
        self.__job_id = value

    @property
    def freelancer_id(self):
        return self.__freelancer_id

    @freelancer_id.setter
    def freelancer_id(self, value):
        self.__freelancer_id = value

    @property
    def proposed_amount(self):
        return self.__proposed_amount

    @proposed_amount.setter
    def proposed_amount(self, value):
        self.__proposed_amount = value

    @property
    def cover_letter(self):
        return self.__cover_letter

    @cover_letter.setter
    def cover_letter(self, value):
        self.__cover_letter = value

    @property
    def skill_match_score(self):
        return self.__skill_match_score

    @skill_match_score.setter
    def skill_match_score(self, value):
        self.__skill_match_score = value

    @property
    def status(self):
        return self.__status

    @status.setter
    def status(self, value):
        self.__status = value

    @property
    def submitted_at(self):
        return self.__submitted_at

    @submitted_at.setter
    def submitted_at(self, value):
        self.__submitted_at = value

    def __str__(self):
        return (
            f"Proposal ID: {self.__proposal_id}\n"
            f"Job ID: {self.__job_id}\n"
            f"Freelancer ID: {self.__freelancer_id}\n"
            f"Proposed Amount: {self.__proposed_amount}\n"
            f"Cover Letter: {self.__cover_letter}\n"
            f"Skill Match Score: {self.__skill_match_score}\n"
            f"Status: {self.__status}\n"
            f"Submitted At: {self.__submitted_at}"
        )
