
from decimal import Decimal


class Contract:
    """Represents an agreement between a client and freelancer."""

    def __init__(
        self,
        contract_id: int = None,
        proposal_id: int = None,
        agreed_amount: Decimal = Decimal("0.00"),
        status: str = "Offered",
        offered_at=None,
        started_at=None,
        completed_at=None,
        cancelled_at=None,
        payment_status: str = "Pending",
        paid_amount: Decimal = Decimal("0.00"),
        commission_rate: Decimal = Decimal("0.00"),
        commission_amount: Decimal = Decimal("0.00"),
        paid_at=None
    ):
        self.__contract_id = contract_id
        self.__proposal_id = proposal_id
        self.__agreed_amount = agreed_amount
        self.__status = status
        self.__offered_at = offered_at
        self.__started_at = started_at
        self.__completed_at = completed_at
        self.__cancelled_at = cancelled_at
        self.__payment_status = payment_status
        self.__paid_amount = paid_amount
        self.__commission_rate = commission_rate
        self.__commission_amount = commission_amount
        self.__paid_at = paid_at

    # Getters and setters

    def get_contract_id(self):
        return self.__contract_id

    def set_contract_id(self, value):
        self.__contract_id = value

    def get_proposal_id(self):
        return self.__proposal_id

    def set_proposal_id(self, value):
        self.__proposal_id = value

    def get_agreed_amount(self):
        return self.__agreed_amount

    def set_agreed_amount(self, value):
        self.__agreed_amount = value

    def get_status(self):
        return self.__status

    def set_status(self, value):
        self.__status = value

    def get_offered_at(self):
        return self.__offered_at

    def set_offered_at(self, value):
        self.__offered_at = value

    def get_started_at(self):
        return self.__started_at

    def set_started_at(self, value):
        self.__started_at = value

    def get_completed_at(self):
        return self.__completed_at

    def set_completed_at(self, value):
        self.__completed_at = value

    def get_cancelled_at(self):
        return self.__cancelled_at

    def set_cancelled_at(self, value):
        self.__cancelled_at = value

    def get_payment_status(self):
        return self.__payment_status

    def set_payment_status(self, value):
        self.__payment_status = value

    def get_paid_amount(self):
        return self.__paid_amount

    def set_paid_amount(self, value):
        self.__paid_amount = value

    def get_commission_rate(self):
        return self.__commission_rate

    def set_commission_rate(self, value):
        self.__commission_rate = value

    def get_commission_amount(self):
        return self.__commission_amount

    def set_commission_amount(self, value):
        self.__commission_amount = value

    def get_paid_at(self):
        return self.__paid_at

    def set_paid_at(self, value):
        self.__paid_at = value

    # Python properties

    @property
    def contract_id(self):
        return self.__contract_id

    @contract_id.setter
    def contract_id(self, value):
        self.__contract_id = value

    @property
    def proposal_id(self):
        return self.__proposal_id

    @proposal_id.setter
    def proposal_id(self, value):
        self.__proposal_id = value

    @property
    def agreed_amount(self):
        return self.__agreed_amount

    @agreed_amount.setter
    def agreed_amount(self, value):
        self.__agreed_amount = value

    @property
    def status(self):
        return self.__status

    @status.setter
    def status(self, value):
        self.__status = value

    @property
    def offered_at(self):
        return self.__offered_at

    @offered_at.setter
    def offered_at(self, value):
        self.__offered_at = value

    @property
    def started_at(self):
        return self.__started_at

    @started_at.setter
    def started_at(self, value):
        self.__started_at = value

    @property
    def completed_at(self):
        return self.__completed_at

    @completed_at.setter
    def completed_at(self, value):
        self.__completed_at = value

    @property
    def cancelled_at(self):
        return self.__cancelled_at

    @cancelled_at.setter
    def cancelled_at(self, value):
        self.__cancelled_at = value

    @property
    def payment_status(self):
        return self.__payment_status

    @payment_status.setter
    def payment_status(self, value):
        self.__payment_status = value

    @property
    def paid_amount(self):
        return self.__paid_amount

    @paid_amount.setter
    def paid_amount(self, value):
        self.__paid_amount = value

    @property
    def commission_rate(self):
        return self.__commission_rate

    @commission_rate.setter
    def commission_rate(self, value):
        self.__commission_rate = value

    @property
    def commission_amount(self):
        return self.__commission_amount

    @commission_amount.setter
    def commission_amount(self, value):
        self.__commission_amount = value

    @property
    def paid_at(self):
        return self.__paid_at

    @paid_at.setter
    def paid_at(self, value):
        self.__paid_at = value

    def __str__(self):
        return (
            f"Contract ID: {self.__contract_id}\n"
            f"Proposal ID: {self.__proposal_id}\n"
            f"Agreed Amount: {self.__agreed_amount}\n"
            f"Status: {self.__status}\n"
            f"Offered At: {self.__offered_at}\n"
            f"Started At: {self.__started_at}\n"
            f"Completed At: {self.__completed_at}\n"
            f"Cancelled At: {self.__cancelled_at}\n"
            f"Payment Status: {self.__payment_status}\n"
            f"Paid Amount: {self.__paid_amount}\n"
            f"Commission Rate: {self.__commission_rate}\n"
            f"Commission Amount: {self.__commission_amount}\n"
            f"Paid At: {self.__paid_at}"
        )
