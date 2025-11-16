# Assignment 5: Developing a Class-Based Ride Sharing System

- Course: MSCS-632 – Advanced Programming Languages  
- Assignment: 5 – Developing a Class-Based Ride Sharing System
- Student : Suresh Ghimire

This project implements a simple Ride Sharing System in two different languages:

- `RideSharingApp.cpp` – C++ implementation
- `RideSharingApp.st` – GNU Smalltalk implementation

Both versions are designed to demonstrate correct usage of core object-oriented programming principles, especially:

- **Encapsulation** – keeping data (fields) private and exposing behavior through methods.
- **Inheritance** – creating specialized ride types that extend a common base `Ride` class.
- **Polymorphism** – using a collection of different ride types (`StandardRide`, `PremiumRide`) and invoking shared methods such as `calcFare` and `rideDetails` through the base type.

---

## Object-Oriented Design Summary

### 1. Ride Hierarchy

- `Ride` (base class)
  - Stores core details: `rideID`, `pickupLocation`, `dropoffLocation`, `distance`, and fare-related behavior.
  - Provides methods such as `calcFare` and `rideDetails`.

- `StandardRide` (derived from `Ride`)
  - Overrides `calcFare` to compute a standard per-mile fare.

- `PremiumRide` (derived from `Ride`)
  - Overrides `calcFare` to add a higher per-mile rate and/or a fixed base fee.

Polymorphism is demonstrated by storing `StandardRide` and `PremiumRide` objects in a single collection of `Ride` references and calling `rideDetails` and `calcFare` without knowing the concrete type in advance.

### 2. Driver Class

- Attributes typically include `driverID`, `name`, `rating`, and an internal list of assigned rides.
- Methods such as `addRide(...)` and `getDriverInfo()` manipulate and display driver information.
- The ride list is kept private and exposed only through methods, demonstrating encapsulation.

### 3. Rider Class

- Attributes include `riderID`, `name`, and an internal list of requested rides.
- Methods such as `requestRide(...)` and `viewRides()` allow the rider to interact with rides and view ride history.
- Again, the list of rides is encapsulated and accessed only via defined methods.

Both the C++ and Smalltalk implementations follow this same structure so that the differences between the two languages can be compared while keeping the object model consistent.

---

## Files

- `RideSharingApp.cpp` – C++ implementation of the ride sharing system.
- `RideSharingApp.st` – GNU Smalltalk implementation of the ride sharing system.
- `RideApp` / `RideApp.exe` – Compiled C++ binary (after building).

---

## Prerequisites

### For C++

- A C++17-capable compiler (for example, `g++` from the `g++` or `build-essential` packages on Linux or WSL).

### For Smalltalk

- GNU Smalltalk (`gst`) installed.
- On Windows, this is typically run inside WSL (for example, Ubuntu on WSL).

---

## Building and Running the C++ Version

From the directory containing `RideSharingApp.cpp`:

```bash
g++ -std=c++17 RideSharingApp.cpp -o RideApp
./RideApp
```

This will:

- Compile the C++ source into an executable named `RideApp`.
- Run the program and print ride, driver, and rider information to the console.

---

## Running the Smalltalk Version (GNU Smalltalk)

From the same directory, on a Linux-based machine or WSL on Windows:

```bash
sudo gst RideSharingApp.st
```

This will:

- Load the Smalltalk classes (`Ride`, `StandardRide`, `PremiumRide`, `Driver`, `Rider`).
- Execute the script section at the bottom of `RideSharingApp.st`.
- Print driver information, rider ride history, and polymorphic ride details to the terminal.

---

## Notes

- Ensure you are in the directory where the source files reside before running the commands.
- If `gst` is not found, verify that GNU Smalltalk is installed and available on your `PATH` inside your Linux or WSL environment.
