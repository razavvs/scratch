class NamedShape {
    var numberOfSides: Int = 0
    var name: String

    init(name: String) {
        self.name = name
    }

    func simpleDescription() -> String {
        return "A square with the name: \(self.name)."
    }
}

class Circle: NamedShape {
	var radius: Double
	let pi = 3.141592653589793238462643383279502884197

	init(name: String, radius: Double) {
		self.radius = radius
		super.init(name: name) 
	}

	func area() -> Double {
		return pi * self.radius * self.radius 
	}

	override func simpleDescription() -> String {
		let areaRounded = (self.area() * 100).rounded() / 100 

		let res = 
		"""
		This is a Circle named \(self.name). \
		It's radius is \(self.radius), leading it to have an area of \(areaRounded)
		"""

		return res
	}
}


let circle = Circle(name: "rz", radius: 6)
let message = circle.simpleDescription()
// print(message)

let optionalSquare: Circle? = Circle(name: "optional circle", radius: 2.5)
let rad = optionalSquare?.radius ?? 1
print(rad)


