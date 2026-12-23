
from entity.client import Client

# Parameterized constructor
client = Client(
    client_id=1,
    full_name="Sanjay Kumar",
    email="sanjay@example.com",
    phone="9876543210",
    company_name="Tech Solutions"
)

print("Original Client Details")
print(client)

# Test getter
print("\nGetter Test:", client.get_full_name())

# Test setter
client.set_full_name("Sanjay Akash")

# Test property setter
client.company_name = "Hexaware Technologies"

print("\nUpdated Client Details")
print(client)

# Test default constructor
new_client = Client()
print("\nDefault Constructor Test")
print(new_client)
