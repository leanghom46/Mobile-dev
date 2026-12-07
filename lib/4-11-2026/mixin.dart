void main(){
  var dog = Dog();
  dog.breathe(); // Breathing
  dog.bark(); // Barking

  var snake = Snake();
  snake.display();
}

// Creating a Bark mixin
mixin Bark{
  void bark() => print('Barking');
}

mixin Fly{
  void fly() => print('Flying');
}

mixin Crawl{
  void crawl() => print('Crawling');
}

//Creating an Animal class
class Animal{
  void breathe(){
    print("Breathing");
  }
}

// Bark is the mixin with the method that Dog can implement
class Dog extends Animal with Bark{}

// Fly is the mixin with the method that bat cna implement
class Bat extends Animal with Fly{}

class Snake extends Animal with Crawl, Fly{
  // Invoking the methods within the display
  void display(){
    print(".........Snake.......");
    breathe();
    crawl();
  }
}