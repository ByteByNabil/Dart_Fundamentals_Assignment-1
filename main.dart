void main() {
  
  Child child = Child();
  print("Odd numbers: ${child.numbers()}");
  print("Info - name: ${child.info('name')}");
  print("Info - city: ${child.info('city')}");
  print("Info - age: ${child.info('age')}");

  child.x(() => child.numbers());
  child.x(() => child.info('name'));
}

class Parent {
  final List<int> _numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];

  final Map<String, dynamic> _info = {
    'name': 'Kamruddin Nabil',
    'age': 25,
    'city': 'Chittagong',
  };

  List<int> numbers() {
    return _numbers.where((n) => n.isOdd).toList();
  }

  
  dynamic info(String key) {
    return _info[key];
  }
}


class Child extends Parent {
  void x(Function() func) {
    print("Result: ${func()}");
  }
}