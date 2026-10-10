CXX ?= g++
AR ?= ar
CXXFLAGS ?= -std=c++17 -O2 -Wall -Wextra -Wpedantic
ARFLAGS = rcs

.PHONY: all clean

all: calculator

calculator: main.o libcalculator.a
	$(CXX) $(CXXFLAGS) -o $@ main.o libcalculator.a

libcalculator.a: calculator.o
	$(AR) $(ARFLAGS) $@ $^

main.o: main.cpp calculator.h
	$(CXX) $(CXXFLAGS) -c -o $@ main.cpp

calculator.o: calculator.cpp calculator.h
	$(CXX) $(CXXFLAGS) -c -o $@ calculator.cpp

clean:
	$(RM) calculator main.o calculator.o libcalculator.a
