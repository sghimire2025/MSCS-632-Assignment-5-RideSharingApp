
" 1. RIDE CLASS (Base Class)"
Object subclass: Ride [
    | rideID pickupLocation dropoffLocation distance fare |
    
    "Accessors"
    rideID [ ^rideID ]
    rideID: aString [ rideID := aString ]
    
    pickupLocation [ ^pickupLocation ]
    pickupLocation: aString [ pickupLocation := aString ]
    
    dropoffLocation [ ^dropoffLocation ]
    dropoffLocation: aString [ dropoffLocation := aString ]
    
    distance [ ^distance ]
    distance: aNumber [ distance := aNumber ]
    
    fare [ ^fare ]
    fare: aNumber [ fare := aNumber ]
    
    "Method to calculate fare based on distance (to be overridden)"
    calculateFare [
        "Base implementation: $2 per km"
        fare := distance * 2.0.
        ^fare
    ]
    
    "Method to display ride information"
    rideDetails [
        ^'Ride ID: ', rideID asString, 
         ' | Pickup: ', pickupLocation, 
         ' | Dropoff: ', dropoffLocation, 
         ' | Distance: ', distance asString, ' km',
         ' | Fare: $', fare asString
    ]
]

" 2. SPECIFIC RIDE SUBCLASSES"

"StandardRide - Standard pricing"
Ride subclass: StandardRide [
    
    "Override fare() method - Standard rate: $2 per km"
    calculateFare [
        fare := distance * 2.0.
        ^fare
    ]
    
    rideDetails [
        ^'[STANDARD RIDE] ', super rideDetails
    ]
]

"PremiumRide - Premium pricing"
Ride subclass: PremiumRide [
    
    "Override fare() method - Premium rate: $3.5 per km"
    calculateFare [
        fare := distance * 3.5.
        ^fare
    ]
    
    rideDetails [
        ^'[PREMIUM RIDE] ', super rideDetails
    ]
]

" 3. DRIVER CLASS"
Object subclass: Driver [
    | driverID name rating assignedRides |
    
    "Create new driver with initialized collection"
    Driver class >> newWithID: id name: aName rating: aRating [
        | driver |
        driver := self basicNew.
        driver initializeWithID: id name: aName rating: aRating.
        ^driver
    ]
    
    initializeWithID: id name: aName rating: aRating [
        driverID := id.
        name := aName.
        rating := aRating.
        assignedRides := OrderedCollection new.
    ]
    
    "Accessors"
    driverID [ ^driverID ]
    name [ ^name ]
    rating [ ^rating ]
    
    "Method to add a ride to the driver's list"
    addRide: aRide [
        assignedRides add: aRide.
        ^'Ride ', aRide rideID, ' assigned to driver ', name
    ]
    
    "Method to display driver details"
    getDriverInfo [
        | info ratingStr |
        ratingStr := (rating asInteger asString), '.', ((rating - rating asInteger) * 10) asInteger asString.
        info := 'Driver ID: ', driverID asString, 
                ' | Name: ', name, 
                ' | Rating: ', ratingStr, ' stars',
                ' | Completed Rides: ', assignedRides size asString.
        ^info
    ]
    
    "Method to get all assigned rides"
    getAssignedRides [
        ^assignedRides copy "Return a copy to maintain encapsulation"
    ]
    
    "Display all assigned rides"
    displayRides [
        Transcript show: '--- Rides completed by ', name, ' ---'; cr.
        (assignedRides size = 0)
            ifTrue: [Transcript show: '  No rides assigned yet.'; cr]
            ifFalse: [
                assignedRides do: [:ride |
                    Transcript show: '  ', ride rideDetails; cr.
                ].
            ].
    ]
]

"4. RIDER CLASS"
Object subclass: Rider [
    | riderID name requestedRides |
    
    "Create new rider with initialized collection"
    Rider class >> newWithID: id name: aName [
        | rider |
        rider := self basicNew.
        rider initializeWithID: id name: aName.
        ^rider
    ]
    
    initializeWithID: id name: aName [
        riderID := id.
        name := aName.
        requestedRides := OrderedCollection new.
    ]
    
    "Accessors"
    riderID [ ^riderID ]
    name [ ^name ]
    
    "Method to add a ride to the rider's requested list"
    requestRide: aRide [
        requestedRides add: aRide.
        ^'Ride ', aRide rideID, ' requested by ', name
    ]
    
    "Method to display ride history"
    viewRides [
        Transcript show: '--- Ride History for ', name, ' ---'; cr.
        (requestedRides size = 0)
            ifTrue: [Transcript show: '  No rides requested yet.'; cr]
            ifFalse: [
                requestedRides do: [:ride |
                    Transcript show: '  ', ride rideDetails; cr.
                ].
            ].
    ]
    
    "Method to get requested rides"
    getRequestedRides [
        ^requestedRides copy "Return a copy to maintain encapsulation"
    ]
]

"5. SYSTEM FUNCTIONALITY & DEMONSTRATION "

| ride1 ride2 ride3 ride4 ride5 driver1 driver2 rider1 rider2 rides |

Transcript show: ''; cr.

"Create different types of rides"
Transcript show: '>>> Creating rides of different types...'; cr; cr.

ride1 := StandardRide new.
ride1 rideID: 'R001'.
ride1 pickupLocation: 'Downtown Mall'.
ride1 dropoffLocation: 'International Airport'.
ride1 distance: 15.
ride1 calculateFare.

ride2 := PremiumRide new.
ride2 rideID: 'R002'.
ride2 pickupLocation: 'Grand Hotel Plaza'.
ride2 dropoffLocation: 'Convention Center'.
ride2 distance: 8.
ride2 calculateFare.

ride3 := StandardRide new.
ride3 rideID: 'R003'.
ride3 pickupLocation: 'City Mall'.
ride3 dropoffLocation: 'State University'.
ride3 distance: 12.
ride3 calculateFare.

ride4 := PremiumRide new.
ride4 rideID: 'R004'.
ride4 pickupLocation: 'Business District'.
ride4 dropoffLocation: 'Beach Resort Hotel'.
ride4 distance: 25.
ride4 calculateFare.

ride5 := StandardRide new.
ride5 rideID: 'R005'.
ride5 pickupLocation: 'Train Station'.
ride5 dropoffLocation: 'City Center'.
ride5 distance: 6.
ride5 calculateFare.

"Create drivers using custom constructor"
Transcript show: '>>> Creating drivers...'; cr; cr.

driver1 := Driver newWithID: 'D001' name: 'John Smith' rating: 4.8.
driver2 := Driver newWithID: 'D002' name: 'Sarah Johnson' rating: 4.9.

"Assign rides to drivers"
Transcript show: '>>> Assigning rides to drivers...'; cr.
Transcript show: (driver1 addRide: ride1); cr.
Transcript show: (driver1 addRide: ride3); cr.
Transcript show: (driver1 addRide: ride5); cr.
Transcript show: (driver2 addRide: ride2); cr.
Transcript show: (driver2 addRide: ride4); cr.
Transcript show: ''; cr.

"Create riders using custom constructor"
Transcript show: '>>> Creating riders...'; cr; cr.

rider1 := Rider newWithID: 'U001' name: 'Alice Brown'.
rider2 := Rider newWithID: 'U002' name: 'Bob Wilson'.

"Riders request rides"
Transcript show: '>>> Riders requesting rides...'; cr.
Transcript show: (rider1 requestRide: ride1); cr.
Transcript show: (rider1 requestRide: ride4); cr.
Transcript show: (rider2 requestRide: ride2); cr.
Transcript show: (rider2 requestRide: ride3); cr.
Transcript show: (rider2 requestRide: ride5); cr.
Transcript show: ''; cr.

"DEMONSTRATE POLYMORPHISM"
Transcript show: ''; cr.

"Store rides of different types in a collection"
rides := OrderedCollection new.
rides add: ride1.
rides add: ride2.
rides add: ride3.
rides add: ride4.
rides add: ride5.

"Invoke fare() and rideDetails() polymorphically"
Transcript show: 'Invoking overridden methods on mixed ride types:'; cr; cr.

rides do: [:ride |
    Transcript show: ride rideDetails; cr.
].

Transcript show: ''; cr.
Transcript show: '→ Notice: StandardRide charges $2/km, PremiumRide charges $3.5/km'; cr.
Transcript show: '→ Same method call (calculateFare), different behavior!'; cr.


Transcript show: ''; cr.

Transcript show: driver1 getDriverInfo; cr.
driver1 displayRides.
Transcript show: ''; cr.

Transcript show: driver2 getDriverInfo; cr.
driver2 displayRides.

Transcript show: ''; cr.
Transcript show: '→ assignedRides is private and only accessible via methods'; cr.


Transcript show: ''; cr.

rider1 viewRides.
Transcript show: ''; cr.
rider2 viewRides.

Transcript show: ''; cr.
