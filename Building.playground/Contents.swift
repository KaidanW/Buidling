import Cocoa

protocol Building {
    var rooms: Int { get set }
    var cost: Int { get set }
    var agent: String { get set }
    
    func salesSummary()
}

struct House: Building {
    var rooms: Int
    var cost: Int
    var agent: String

    func salesSummary() {
        print(" House for sale by \(agent): \(rooms) rooms, priced at $\(cost).")
    }
}

struct Office: Building {
    var rooms: Int
    var cost: Int
    var agent: String

    func salesSummary() {
        print("Office space listed by \(agent): \(rooms) rooms, priced at $\(cost).")
    }
}


let myHouse = House(rooms: 3, cost: 450_000, agent: "Frankie Elias")
let myOffice = Office(rooms: 8, cost: 1_000_000, agent: "Hudson Woodie")

myHouse.salesSummary()

myOffice.salesSummary()

