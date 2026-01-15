import 'dart:math';
import 'dart:io';
void main(){
  //Exercise 1 – Basic Syntax & Data Type
  int age = 21;
  double heigh = 1.6;
  bool isMale = true;
  String name =  'Do Minh Chien';
  String role = 'college student';

  //Exercise 2 – Collections & Operators by Mixing List and Set to Map into a Student Mark Report
  List<int> studentMark = [7,8,8,9,9];
  Set<int> studentCode = {1,2,3,4,5};
  Map<int,int> studentMarkReport = Map.fromIterables(studentCode.map( (code)=>  code ?? studentCode.last), studentMark);
  print(studentMarkReport);

  //Exercise 3 – Control Flow & Functions by Calculator function
  calculator();

  //Exercise 4 – Intro to OOP
  People dmc = People(name, age, heigh, isMale, role);
  dmc.greetting();
  dmc.happyBirthDay();

  printUserData();
}

  //Exercise 5 – Async, Future, Null Safety & Streams
Future<String> fetchUserData() {
  return Future.delayed(const Duration(seconds: 2), () => 'Do Minh Chien');
}

Future<void> printUserData() async {
  print("Đang tải dữ liệu người dùng...");
  try {
    String userName = await fetchUserData();
    print("Tên người dùng: $userName");
  } catch (e) {
    print("Đã xảy ra lỗi: $e");
  }
}

// Bạn có thể gọi hàm này trong main() để xem kết quả
// await printUserData(); // (Phải thêm 'async' vào hàm main để dùng await ở đây)


void calculator(){
  var choice;
  while(true){
    print(''' Enter your choice:
    1 = Phep cong
    2 = Phep tru
    3 = Phep nhan
    4 = Phep chia phan nguyen
    0 = exist
    ''');
    choice = stdin.readLineSync();
    switch (choice){
      case '1':
        var a,b;
        print('enter number a:');
        a = int.parse(stdin.readLineSync()!);
        print('enter number b:');
        b = int.parse(stdin.readLineSync()!);
        print('Ket qua:${a+b}');
        break;
      case '2':
        var a,b;
        print('enter number a:');
        a = int.parse(stdin.readLineSync()!);
        print('enter number b:');
        b = int.parse(stdin.readLineSync()!);
        print('Ket qua: ${a-b}');
        break;
      case '3':
        var a,b;
        print('enter number a:');
        a = int.parse(stdin.readLineSync()!);
        print('enter number b:');
        b = int.parse(stdin.readLineSync()!);
        print('Ket qua: ${a*b}');
        break;
      case '4':
        var a,b;
        print('enter number a:');
        a = int.parse(stdin.readLineSync()!);
        print('enter number b:');
        b = int.parse(stdin.readLineSync()!);
        print('Ket qua: ${a/b}');
        break;
      case '0':
        return;
      default:
        print('Invalid choice');

    }
  }
}

class People{
  String _name;
  int _age;
  double _heigh;
  bool _isMale;
  String _role;
  People(this._name,this._age,this._heigh,this._isMale,this._role);
  void greetting()=> print('my name is $_name. i am $_age years olds. i am a $_role. i am a ${_age>=18 ? 'adult':'teenage'}');
  void happyBirthDay() {
    this._age++;
    print(this._age);
  }
}
void addStudent(Map<int, String> studentMap,int key, String studentName){
  studentMap[key] = studentName;
}
void deleteStudent(Map<int, String> studentMap,int key){
  studentMap.remove(key);
}

void printList(List<int> list){
  for(int i in list){
    print(i);
  }
}

int countNum({List<int>? list = const [1,2],int searchValue = 1}){
  return list!.where((a)=>a==searchValue).length;
}

List<int> genRandomList(int n){
  List<int> nums = [];
  for(int i = 0;i < n; i++){
    nums.add(Random().nextInt(100));
  }
  return nums;
}
