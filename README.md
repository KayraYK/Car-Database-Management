# Car Database Management

A modular, menu-driven CLI inventory management system written in C99. Vehicle records are stored in a dynamically allocated singly linked list with CSV file loading, search, ascending ID sorting, unique ID generation, and safe memory cleanup.

## Features

- **Add vehicles interactively** with automatic unique ID generation (derived from model ASCII values and type length, with collision resolution)
- **Batch load from file** (`inputFile.txt`) using comma-separated records
- **Display records** (full inventory list or single record by 1-based position)
- **Search inventory** by numeric car ID or model name
- **Count and sort** records in ascending order by car ID
- **Delete records** individually by position or clear the entire linked list with confirmation and dynamic memory deallocation

## Project Structure

```text
.
├── include/
│   └── car_database.h      # Car struct definition and function declarations
├── src/
│   ├── main.c              # Interactive CLI menu loop
│   ├── addNewCar.c         # Add record and generate unique ID
│   ├── loadCarData.c       # Parse records from inputFile.txt
│   ├── printAll.c          # Print all records
│   ├── printOne.c          # Print record at a given position
│   ├── lookForCarId.c      # Search by car ID
│   ├── lookForCarModelType.c # Search by model
│   ├── countCars.c         # Count total nodes
│   ├── sortCarId.c         # In-place linked-list sort by car ID
│   ├── oneLessCar.c        # Remove a single node by position
│   └── noMoreCars.c        # Free all nodes with confirmation
├── inputFile.txt           # Sample vehicle dataset
└── Makefile                # Build configuration (-std=c99 -Wall)
```

## Build & Run

Requires `gcc` (or `clang`) and `make`.

```bash
make
./bin/carBase
```

To remove build artifacts:

```bash
make clean
```

## Input File Format

`inputFile.txt` stores one vehicle per line in the format `carId,model,type,year,price`:

```text
634,Subaru,Forester,2018,45000.00
238,BMW,1 series,2013,50099.99
1257,Mercedes-Benz,190 E,1992,48000.00
```
