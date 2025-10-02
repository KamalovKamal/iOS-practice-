// Step 1
let firstName: String = "Kamal"
let lastName: String = "Kamalov"
let birthYear: Int = 2004
let currentYear: Int = 2025
let age: Int = currentYear - birthYear
let isStudent: Bool = true
let height: Double = 1.71
let country: String = "Kazakhstan"


// Step 2
let hobby: String = "ride an ATV"
let numberOfHobbies: Int = 4
let favoriteNumber: Int = 7
let isHobbyCreative: Bool = true
let secondHobby: String = "Playing football"
let thirdHobby: String = "Reading books"

// Step 3
let futureGoals: String = "In the future, I want to travel the world and build my own tech company."


// Step 4
let lifeStory = """
My name is \(firstName) \(lastName). 
I am \(age) years old, born in \(birthYear). 
I am currently a student: \(isStudent). 
My height is \(height)m. I live in \(country)

My main hobby is \(hobby), which is creative: \(isHobbyCreative). 
I also enjoy \(secondHobby) and \(thirdHobby). 
In total, I have \(numberOfHobbies) hobbies, and my favorite number is \(favoriteNumber).

\(futureGoals)
"""

// Step 5
print(lifeStory)
