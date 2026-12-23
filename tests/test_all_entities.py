
from decimal import Decimal

from entity.client import Client
from entity.freelancer import Freelancer
from entity.skill import Skill
from entity.freelancer_skill import FreelancerSkill
from entity.job import Job
from entity.job_skill import JobSkill
from entity.proposal import Proposal
from entity.contract import Contract
from entity.review import Review


def test_all_entities():

    client = Client(1, "Sanjay Kumar", "sanjay@example.com")
    freelancer = Freelancer(
        1, "Ananya Rao", "ananya@example.com",
        experience_years=4,
        hourly_rate=Decimal("1500.00")
    )
    skill = Skill(1, "Python", "Python development")

    freelancer_skill = FreelancerSkill(
        1, 1, "Advanced", 4
    )

    job = Job(
        1, 1, "Python Developer",
        "Develop a Python application",
        Decimal("50000.00")
    )

    job_skill = JobSkill(1, 1, "Advanced")

    proposal = Proposal(
        1, 1, 1,
        Decimal("48000.00"),
        "Experienced Python developer",
        Decimal("95.00")
    )

    contract = Contract(
        1, 1,
        Decimal("48000.00")
    )

    review = Review(
        1, 1, 5,
        "Excellent work"
    )

    entities = [
        client,
        freelancer,
        skill,
        freelancer_skill,
        job,
        job_skill,
        proposal,
        contract,
        review
    ]

    print("GIG WORKFORCE MARKETPLACE")
    print("COMBINED ENTITY VALIDATION")
    print("=" * 45)

    for entity in entities:
        print(f"\n{entity.__class__.__name__}")
        print(entity)

    # Basic validation assertions
    assert client.full_name == "Sanjay Kumar"
    assert freelancer.hourly_rate == Decimal("1500.00")
    assert skill.skill_name == "Python"
    assert freelancer_skill.proficiency_level == "Advanced"
    assert job.budget == Decimal("50000.00")
    assert job_skill.required_level == "Advanced"
    assert proposal.skill_match_score == Decimal("95.00")
    assert contract.agreed_amount == Decimal("48000.00")
    assert review.rating == 5

    print("\n" + "=" * 45)
    print("ALL 9 ENTITY CLASSES VALIDATED SUCCESSFULLY!")
    print("All imports, object creation and assertions passed.")


if __name__ == "__main__":
    test_all_entities()
