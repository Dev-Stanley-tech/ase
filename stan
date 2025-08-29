Base class
class Superhero:
    def __init__(self, name, power, origin, level):
        self.name = name
        self.power = power
        self.origin = origin
        self.level = level

    def introduce(self):
        return f"I am {self.name} from {self.origin}, and I have the power of {self.power}!"

    def use_power(self):
        return f"{self.name} uses {self.power}!"

# Subclass with inheritance
class Speedster(Superhero):
    def __init__(self, name, origin, level, max_speed):
        super().__init__(name, "Super Speed", origin, level)
        self.max_speed = max_speed

    def use_power(self):
        return f"{self.name} runs at {self.max_speed} km/h — you can't even see them!"

# Encapsulation Example (using a private attribute)
class TechHero(Superhero):
    def __init__(self, name, origin, level, gadgets):
        super().__init__(name, "Tech Genius", origin, level)
        self.__gadgets = gadgets  # private attribute

    def reveal_gadgets(self):
        return f"{self.name}'s gadgets: {', '.join(self.__gadgets)}"

# Example usage
hero1 = Superhero("Solaris", "Solar Blast", "Mars", 5)
hero2 = Speedster("FlashNova", "Earth", 7, 3500)
hero3 = TechHero("ByteKnight", "Cyber City", 6, ["Drone", "Invisibility Cloak", "EMP Grenade"])

print(hero1.introduce())
print(hero2.use_power())
print(hero3.reveal_gadgets())
# Base class
class Vehicle:
    def move(self):
        return "The vehicle moves..."

# Subclasses with polymorphic behavior
class Car(Vehicle):
    def move(self):
        return "Driving "

class Plane(Vehicle):
    def move(self):
        return "Flying "

class Boat(Vehicle):
    def move(self):
        return "Sailing "

# Polymorphism in action
vehicles = [Car(), Plane(), Boat()]

for v in vehicles:
    print(v.move())
