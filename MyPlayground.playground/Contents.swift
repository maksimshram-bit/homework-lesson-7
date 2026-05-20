import Foundation

//MARK: - Exersice 1

class Shape {
    var color: String
    
    init(color: String) {
        self.color = color
    }
    
    func calculateArea() -> Double {
        return 0.0
    }
}

class Circle: Shape {
    var radius: Double
    
    init(color: String, radius: Double) {
        self.radius = radius
        super.init(color: color)
    }
    
    override func calculateArea() -> Double {
        return Double.pi * radius * radius
    }
}

class Rectangle: Shape {
    var width: Double
    var height: Double
    
    init(color: String, width: Double, height: Double) {
        self.width = width
        self.height = height
        super.init(color: color)
    }
    
    override func calculateArea() -> Double {
        return width * height
    }
}

       
class Triangle: Shape {
    var base: Double
    var height: Double
    
    init(color: String, base: Double, height: Double) {
        self.base = base
        self.height = height
        super.init(color: color)
    }
    
    override func calculateArea() -> Double {
        return 0.5 * base * height
    }
}

let shapes: [Shape] = [Circle(color: "Blue", radius: 3), Rectangle(color: "Red", width: 7, height: 9), Triangle(color: "Green", base: 3, height: 4)]

for shape in shapes {
    print("Цвет: \(shape.color), Площадь: \(shape.calculateArea())")
}

//MARK: - Exersice 2

struct Contact {
    var firstName: String
    var lastName: String
    var phoneNumber: String
    var email: String?
}

func searchContact(contacts: [Contact], searchString: String) -> [Contact] {
    return contacts.filter { contact in
        let fullName = "\(contact.firstName) \(contact.lastName)"
        return
        fullName.lowercased().contains(searchString.lowercased())
    }
}

let contacts = [Contact(firstName: "Max", lastName: "Filimonov", phoneNumber: "+375446584748", email: "Max@gmail.com"), Contact(firstName: "Petr", lastName: "Petrov", phoneNumber: "+375256373839", email: "Petr@gmail.com"), Contact(firstName: "Dasha", lastName: "Akrapovich", phoneNumber: "+375444957483", email: "Dasha@gmail.com")]

let searchString = "Max"
let foundContacts = searchContact(contacts: contacts, searchString: searchString)

for contact in foundContacts {
    print("Имя: \(contact.firstName), Фамилия: \(contact.lastName), Телефон: \(contact.phoneNumber), Email: \(contact.email ?? "Нет данных")")
}
