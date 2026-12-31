# CODE & QUERY | Day 04/30 — Python Operators

## Overview

Day 4 focuses on using operators to perform calculations, compare values, evaluate conditions, and manipulate binary data.

## Topics covered

- Arithmetic operators: `+`, `-`, `*`, `/`, `//`, `%`, `**`
- Comparison operators: `==`, `!=`, `>`, `<`, `>=`, `<=`
- Logical operators: `and`, `or`, `not`
- Bitwise operators: `&`, `|`, `^`
- Operator precedence, mathematical expressions, and rounding

## Programs

| No. | File | Purpose |
| --- | --- | --- |
| 01 | `01_arithmetic_calculator.py` | Demonstrate arithmetic operations |
| 02 | `02_rectangle_calculator.py` | Calculate rectangle area and perimeter |
| 03 | `03_circle_area.py` | Calculate circle area |
| 04 | `04_simple_interest.py` | Calculate simple interest and total amount |
| 05 | `05_comparison_logical_operators.py` | Demonstrate comparison and logical operators |
| 06 | `06_bitwise_operators.py` | Demonstrate bitwise AND, OR and XOR |

## 01 — Arithmetic Calculator

```python
a = 25
b = 5

print("Addition:", a + b)
print("Subtraction:", a - b)
print("Multiplication:", a * b)
print("Division:", a / b)
print("Floor Division:", a // b)
print("Modulus:", a % b)
print("Exponentiation:", a ** b)
```

**Explanation:** The variables store two integer values. Each operator performs a different operation. True division returns a float; floor division rounds the quotient down; modulus returns the remainder; exponentiation raises the first number to the power of the second. The divisor must not be zero for division or modulus.

**Expected output:**

```text
Addition: 30
Subtraction: 20
Multiplication: 125
Division: 5.0
Floor Division: 5
Modulus: 0
Exponentiation: 9765625
```

## 02 — Rectangle Calculator

```python
length = 15
width = 10

area = length * width
perimeter = 2 * (length + width)

print("Length:", length)
print("Width:", width)
print("Area:", area)
print("Perimeter:", perimeter)
```

**Explanation:** Area is length × width. Perimeter is twice the sum of length and width. Parentheses ensure addition is performed before multiplication. Unlike the Day 2 rectangle exercise, the focus here is arithmetic and operator precedence.

**Expected output:**

```text
Length: 15
Width: 10
Area: 150
Perimeter: 50
```

## 03 — Area of a Circle

```python
import math

radius = 7
area = math.pi * radius ** 2

print("Radius:", radius)
print("Area:", round(area, 2))
```

**Explanation:** The built-in `math` module provides the constant `math.pi`. The expression `radius ** 2` squares the radius, and multiplication by π gives the area. The `round()` function rounds the displayed value to two decimal places.

**Expected output:**

```text
Radius: 7
Area: 153.94
```

## 04 — Simple Interest

```python
principal = 10000
rate = 5
time = 2

simple_interest = (principal * rate * time) / 100
total_amount = principal + simple_interest

print("Principal:", principal)
print("Interest Rate:", rate)
print("Time in Years:", time)
print("Simple Interest:", simple_interest)
print("Total Amount:", total_amount)
```

**Explanation:** Simple interest uses the formula P × R × T / 100, where P is the principal, R is the annual percentage rate, and T is time in years. Adding the interest to the principal gives the total amount. These are illustrative values for arithmetic practice.

**Expected output:**

```text
Principal: 10000
Interest Rate: 5
Time in Years: 2
Simple Interest: 1000.0
Total Amount: 11000.0
```

## 05 — Comparison and Logical Operators

```python
a = 10
b = 20

print("Equal:", a == b)
print("Not Equal:", a != b)
print("Greater Than:", a > b)
print("Less Than:", a < b)
print("Greater Than or Equal:", a >= b)
print("Less Than or Equal:", a <= b)

age = 22
has_id = True

print("AND:", age >= 18 and has_id)
print("OR:", age >= 25 or has_id)
print("NOT:", not has_id)
```

**Explanation:** Comparison operators evaluate relationships and return Boolean values. In these Boolean expressions, `and` requires both conditions to be true, `or` requires at least one, and `not` reverses the Boolean value. The assignment operator `=` is different from the equality operator `==`.

**Expected output:**

```text
Equal: False
Not Equal: True
Greater Than: False
Less Than: True
Greater Than or Equal: False
Less Than or Equal: True
AND: True
OR: True
NOT: False
```

## 06 — Bitwise Operators

```python
a = 12
b = 10

print("A in Binary:", bin(a))
print("B in Binary:", bin(b))

print("Bitwise AND:", a & b)
print("Bitwise OR:", a | b)
print("Bitwise XOR:", a ^ b)
```

**Explanation:** The `bin()` function displays an integer in binary. Bitwise operators work on corresponding binary bits. AND produces 1 when both bits are 1; OR produces 1 when either bit is 1; XOR produces 1 when the bits differ.

```text
A   = 1100 (12)
B   = 1010 (10)
AND = 1000 (8)
OR  = 1110 (14)
XOR = 0110 (6)
```

**Expected output:**

```text
A in Binary: 0b1100
B in Binary: 0b1010
Bitwise AND: 8
Bitwise OR: 14
Bitwise XOR: 6
```

Bitwise operators are especially useful in embedded systems, digital electronics, register manipulation and bit masking.

## How to run

1. Open the Python repository in VS Code.
2. Open the `DAY-04` folder.
3. Open a program and select **Run Python File**, or open the terminal in that folder and run:

   ```bash
   python 01_arithmetic_calculator.py
   ```

4. Replace the filename with any other program from the list.

All six programs can run independently. No third-party packages are required.

## Learning outcomes

By completing these exercises, I practise arithmetic expressions, operator precedence, Boolean conditions, and binary-level operations, giving me a foundation for decision-making, calculations and embedded-system programming.

---
Part of my 30-day multidisciplinary learning journey — **CODE & QUERY**.
