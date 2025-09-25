
import 'dart:io';
void main(){
List<int> numbers = [];
  int sum = 0;
  int count = 0;
  int evenCount = 0;
  int oddCount = 0;
  int? maxNum;
  int? minNum;

  print("Enter numbers (enter 0 to stop):");

  while (true) {
    String? input = stdin.readLineSync();
    if (input == null || input.isEmpty) continue;

    int num = int.parse(input); 
       if (num == 0) break; // stop when user enters 0

    numbers.add(num);
    sum += num;
    count++;

    // max and min
    if (maxNum == null || num > maxNum) {
      maxNum = num;
    }
    if (minNum == null || num < minNum) {
      minNum = num;
    }

    // even/odd check
    if (num % 2 == 0) {
      evenCount++;
    } else {
      oddCount++;
    }
  }

  if (count > 0) {
    double average = sum / count;

    print("\n--- Number Analysis ---");
    print("Count: $count");
    print("Sum: $sum");
    print("Average: ${average.toStringAsFixed(2)}");
    print("Maximum: $maxNum");
    print("Minimum: $minNum");
    print("Even numbers: $evenCount");
    print("Odd numbers: $oddCount");
  } else {
    print("No numbers entered!");
  }

}

