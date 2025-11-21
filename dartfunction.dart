// === 1. Simple Function Definition and Call ===
int add(int a, int b) {
  return a + b;
}

void greet() {
  print("Hello Dart!");
}

// === 2. Optional Positional Parameters ===
void showInfo(String name, [int? age]) {
  print("Name: $name");
  print("Age: ${age ?? 'Unknown'}");
}

// === 3. Optional Named Parameters ===
void register({required String username, int age = 18}) {
  print("Username: $username");
  print("Age: $age");
}

// === 4. Default Parameter Values (Named) ===
void welcome(String name, {String role = "User"}) {
  print("Hello $name, Role: $role");
}

// === 5. Arrow Function (Short Syntax) ===
int square(int x) => x * x;

// === 6. Recursive Function ===
int factorial(int n) {
  if (n == 1) return 1;
  return n * factorial(n - 1);
}

// === 7. Higher-Order Function: Takes a Function as a Parameter ===
void calculate(int a, int b, Function operation) {
  print("Calculate Result: ${operation(a, b)}");
}

int opAdd(int x, int y) => x + y;

// === 8. Higher-Order Function: Returns a Function ===
Function multiplier(int factor) {
  return (int number) => number * factor;
}

// === 9. Typedef (Function Type Alias) ===
typedef MathOp = int Function(int, int);

void compute(MathOp op) {
  print("Compute Result: ${op(10, 20)}");
}

// === 10. Pass-by-Value (Primitive Types) ===
void change(int x) {
  x = 100;
  print("Inside change: x = $x");
}

// === 11. Pass-by-Value-of-the-Reference (Objects/Collections) ===
void modify(List<int> list) {
  print("Inside modify (Before): $list");
  list[0] = 99;
  print("Inside modify (After element modification): $list");
  list = [7, 8, 9];
  print("Inside modify (After local reassign): $list");
}

// Main function to run the tests
void main() {
  print("--- 1. Simple Function Test ---");
  print("5 + 3 = ${add(5, 3)}");
  greet();

  print("\n--- 2. Optional Positional Parameters Test ---");
  showInfo("TestUser");
  showInfo("TestUser", 40);

  print("\n--- 3. Optional Named Parameters Test ---");
  register(username: "user01");
  register(username: "user02", age: 22);

  print("\n--- 4. Default Parameter Values Test ---");
  welcome("Newcomer");
  welcome("Expert", role: "Manager");

  print("\n--- 5. Arrow Function Test ---");
  print("Square of 5: ${square(5)}");

  print("\n--- 6. Recursive Function Test ---");
  print("Factorial of 5: ${factorial(5)}");

  print("\n--- 7. Higher-Order Function (Function as Parameter) Test ---");
  calculate(5, 3, opAdd);

  print("\n--- 8. Higher-Order Function (Function Return) Test ---");
  var doubleIt = multiplier(2);
  print("Double of 10: ${doubleIt(10)}");

  print("\n--- 9. Typedef Test ---");
  compute(add);

  print("\n--- 10. Anonymous Function Test (using List.forEach) ---");
  var dataList = ["ItemA", "ItemB", "ItemC", "ItemD"];
  print("Example of anonymous function");
  dataList.forEach((item) {
    print('${dataList.indexOf(item)}: $item');
  });

  print("\n--- 11. Anonymous Function Stored in Variable Test ---");
  var greeting = () {
    print("Hello!");
  };
  greeting();

  print("\n--- 12. Pass-by-Value Test (Primitive Types) ---");
  int a = 10;
  print("Before change: a = $a");
  change(a);
  print("After change: a = $a (NOT changed)");

  print("\n--- 13. Pass-by-Value-of-the-Reference Test (Objects) ---");
  var nums = [1, 2, 3];
  print("Before modify: nums = $nums");
  modify(nums);
  print("After modify: nums = $nums");
}