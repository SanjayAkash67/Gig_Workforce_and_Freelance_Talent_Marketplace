
from decimal import Decimal
from entity.contract import Contract

# Parameterized constructor
contract = Contract(
    contract_id=1,
    proposal_id=1,
    agreed_amount=Decimal("48000.00"),
    status="Offered",
    offered_at="2026-12-23",
    payment_status="Pending",
    paid_amount=Decimal("0.00"),
    commission_rate=Decimal("10.00"),
    commission_amount=Decimal("0.00")
)

print("Original Contract Details")
print(contract)

# Getter test
print("\nGetter Test:", contract.get_agreed_amount())

# Setter test
contract.set_status("Active")

# Property setter tests
contract.agreed_amount = Decimal("50000.00")
contract.payment_status = "Paid"
contract.paid_amount = Decimal("50000.00")
contract.commission_amount = Decimal("5000.00")

print("\nUpdated Contract Details")
print(contract)

# Default constructor test
new_contract = Contract()

print("\nDefault Constructor Test")
print(new_contract)

