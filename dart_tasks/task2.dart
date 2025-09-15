import 'dart:io';
void main(){
  List<int> numbers = [];
  print('Write your name : ');
  String? name = stdin.readLineSync();
  print('Enter your age : ');
  String? input = stdin.readLineSync();
  int age = int.parse(input!);
  print('How many number you want to store : ');
  String? num = stdin.readLineSync();
  int size = int.parse(num!);
  for(int i=0; i<size; i++){
    stdout.write('Enter number on index ${i+1} = ');
    String? x = stdin.readLineSync();
    int n = int.parse(x!);
    numbers.add(n);
  }
  print('List is = ${numbers}');
  int evenSum =0 ;
  int oddSum = 0;
  int greaterNum = 0;
  int smallNum = numbers[0];
  for(int i =0; i<size; i++){
    if(numbers[i] % 2 == 0){
      evenSum += numbers[i];
    }else{
      oddSum +=numbers[i];
    }
    if(numbers[i] > greaterNum){
      greaterNum = numbers[i];
    }
    if(numbers[i] < smallNum){
      smallNum = numbers[i];
    }
  }
  print('Sum of even number is = $evenSum');
  print('Sum of odd number is = $oddSum');
  print('Greater number is = $greaterNum');
  print('Small number is = $smallNum');
}
