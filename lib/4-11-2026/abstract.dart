import 'dart:ffi';

abstract class Person {
    void walk();// Abstract Method
    void talk();
    void nonAbstractMethod(){
        print("Non Abstract Method here");
    }// Abstract Method
}

class Jay implements Person {
    
   
    @override
    void walk(){
        print('Jay can walk');
    }
    @override
    void talk(){
        print('Jay can talk');
    }

  @override
  void nonAbstractMethod() {
    // TODO: implement nonAbstractMethod
    print(('Non Abstract Method here'));
  }
}





void main(){
    var jay = Jay();
  jay.talk();
  jay.walk();
  jay.nonAbstractMethod();
}