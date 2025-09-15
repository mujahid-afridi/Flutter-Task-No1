import 'dart:io';
void main(){
  print('Enter any integer : ');
  String? num = stdin.readLineSync();
  int size = int.parse(num!);
  for(int i=0; i<size; i++){
    for(int j=0; j<=i; j++){
      stdout.write('${j+1} ');
    }
    print("");
  }
}
