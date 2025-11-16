#include <iostream>
#include <vector>
#include <string>

// ---------- Base Ride ----------
class Ride {
protected:
    int rideID;
    std::string pickupLocation;
    std::string dropoffLocation;
    double distance;
    double fare;

public:
    Ride(int id, const std::string& pick, const std::string& drop, double dist)
        : rideID(id), pickupLocation(pick), dropoffLocation(drop),
          distance(dist), fare(0.0) {}

    virtual ~Ride() = default;

    virtual void calculateFare() = 0;   // overridden in subclasses

    virtual void rideDetails() const {
        std::cout << "Ride ID: " << rideID
                  << " | From: " << pickupLocation
                  << " | To: " << dropoffLocation
                  << " | Distance: " << distance
                  << " | Fare: $" << fare << '\n';
    }
};

// ---------- Specific Ride Types ----------
class StandardRide : public Ride {
public:
    StandardRide(int id, const std::string& pick,
                 const std::string& drop, double dist)
        : Ride(id, pick, drop, dist) {}

    void calculateFare() override {
        fare = distance * 1.5;   // simple standard rate
    }
};

class PremiumRide : public Ride {
public:
    PremiumRide(int id, const std::string& pick,
                const std::string& drop, double dist)
        : Ride(id, pick, drop, dist) {}

    void calculateFare() override {
        fare = distance * 3.0;   // more expensive rate
    }
};

// ---------- Driver ----------
class Driver {
private:
    int driverID;
    std::string name;
    double rating;
    std::vector<Ride*> assignedRides;

public:
    Driver(int id, const std::string& n, double r)
        : driverID(id), name(n), rating(r) {}

    void addRide(Ride* ride) {
        assignedRides.push_back(ride);
    }

    void getDriverInfo() const {
        std::cout << "\nDriver ID: " << driverID
                  << " | Name: " << name
                  << " | Rating: " << rating << '\n';

        std::cout << "Assigned Rides:\n";
        for (auto r : assignedRides) {
            r->rideDetails();
        }
    }
};

// ---------- Rider ----------
class Rider {
private:
    int riderID;
    std::string name;
    std::vector<Ride*> requestedRides;

public:
    Rider(int id, const std::string& n)
        : riderID(id), name(n) {}

    void requestRide(Ride* ride) {
        requestedRides.push_back(ride);
    }

    void viewRides() const {
        std::cout << "\nRider ID: " << riderID
                  << " | Name: " << name << '\n';
        std::cout << "Requested Rides:\n";
        for (auto r : requestedRides) {
            r->rideDetails();
        }
    }
};

// ---------- Main ----------
int main() {
    // create rides
    StandardRide r1(1, "Campus", "Mall", 5.0);
    PremiumRide  r2(2, "Airport", "Hotel", 10.0);

    // polymorphic list
    std::vector<Ride*> rides = { &r1, &r2 };
    for (auto r : rides) {
        r->calculateFare();   // polymorphic call
        r->rideDetails();
    }

    // driver and rider
    Driver d1(101, "Alice", 4.9);
    Rider  u1(201, "Suresh");

    d1.addRide(&r1);
    d1.addRide(&r2);

    u1.requestRide(&r1);
    u1.requestRide(&r2);

    d1.getDriverInfo();
    u1.viewRides();

    return 0;
}
