#include "calculator.h"

#include <iostream>

int main()
{
	int a;
	int b;
	std::cout << "Enter two integers: ";
	if (!(std::cin >> a >> b)) {
		std::cerr << "Invalid input\n";
		return 1;
	}

	Calculator calculator;
	std::cout << "Sum: " << calculator.Add(a, b) << '\n';
	std::cout << "Difference: " << calculator.Sub(a, b) << '\n';
	std::cout << "Product: " << calculator.Mul(a, b) << '\n';
}
