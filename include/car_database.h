#ifndef CAR_DATABASE_H
#define CAR_DATABASE_H

#include <ctype.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define MAX_LENGTH 25

struct car {
    int year;
    double price;
    char model[MAX_LENGTH];
    char type[MAX_LENGTH];
    int carId;
    struct car *nextCar;
};

typedef struct car Car;

void addNewCar(struct car **headLL);
void printAll(struct car *headLL);
void printOne(struct car *headLL, int whichOne);
int lookForCarId(struct car *headLL, int key);
int lookForCarModelType(struct car *headLL, char key[100]);
void sortCarId(struct car **headLL);
void loadCarData(struct car **headLL, char fileName[MAX_LENGTH]);
int countCars(Car *headLL);
void noMoreCars(Car **headLL);
void oneLessCar(Car **headLL, int whichOne);

#endif /* CAR_DATABASE_H */
