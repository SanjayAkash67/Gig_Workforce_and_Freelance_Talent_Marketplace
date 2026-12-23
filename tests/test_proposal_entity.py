
from decimal import Decimal
from entity.proposal import Proposal

# Parameterized constructor
proposal = Proposal(
    proposal_id=1,
    job_id=1,
    freelancer_id=1,
    proposed_amount=Decimal("48000.00"),
    cover_letter="I have five years of Python development experience.",
    skill_match_score=Decimal("95.00"),
    status="Pending",
    submitted_at="2026-12-23"
)

print("Original Proposal Details")
print(proposal)

# Getter test
print("\nGetter Test:", proposal.get_proposed_amount())

# Setter test
proposal.set_status("Accepted")

# Property setter test
proposal.proposed_amount = Decimal("50000.00")
proposal.skill_match_score = Decimal("98.00")

print("\nUpdated Proposal Details")
print(proposal)

# Default constructor test
new_proposal = Proposal()

print("\nDefault Constructor Test")
print(new_proposal)

