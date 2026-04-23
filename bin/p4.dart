import 'dart:math';

void main(List<String> arguments) {
  Cup cup = Cup(200);
  Human human = Human("крутой", 28);
  print(human.drink(cup, 120));
  print(human.drink(cup, 100));
  Closet closet = Closet([], []);
  closet.strAdd("hello");
  closet.uniAdd([2, 3]);
  closet.uniOut();
  closet.strOut();
  closet.strDel(0);
  Grif grif = Grif([], [], 20);
  grif.addLeft(Pancake(5));
  grif.addLeft(Pancake(13));
  grif.addRight(Pancake(4));
  print(
    "Конвертируем 200 рублей в доллары: ${MoneyUtils.convert(200, Currency.ruble, Currency.dollar)}",
  );
  Garage<int> garage = Garage([]);
  garage.add(20);
  garage.display();
  CustomMath cm1 = CustomMath(7);
  CustomMath cm2 = CustomMath(88);
  print("88 * 7: ${(cm2 * cm1).value}");
  print("7 + 88: ${(cm1 + cm2).value}");
  print("7 - 88: ${(cm1 - cm2).value}");
  print("7 / 88: ${(cm1 / cm2).value}");
  Car car = Car(CarState.Parked, "бмв");
  car.outCar();
  car.changeState(CarState.Crashed);
  car.outCar();
  print(BaseUtil.ConvertFromBase("2ac", 16, 10));
  AreaFinder af = AreaFinder([Square(5), Rectangle(2, 4), Circle(2)]);
  af.findMax().out();
  KitchenTable kt = KitchenTable([
    Fork("Металлическая", 4),
    Fork("Золотая", 2),
    Spoon("Деревянная", false),
    Knife("Железный", "Пластик", "очень острый"),
  ]);
  kt.outTools();
  kt.removeTool(3);
  kt.outTools();
  kt.placeTool(Spoon("Металлическая", true));
  kt.outTools();
}

class Cup {
  double level;
  Cup(this.level);
  double sip(double amnt) {
    if (level <= 0) {
      return -1;
    }
    if (level < amnt) {
      level = 0;
    } else {
      level -= amnt;
    }
    return level;
  }
}

class Human {
  int age;
  String name;
  Human(this.name, this.age);
  String drink(Cup cup, double amnt) {
    double out = cup.sip(amnt);
    if (out == -1) {
      return "В кружке ничего нет!";
    } else if (out == 0) {
      return "Я выпил всё что осталось в кружке!";
    } else {
      return "В кружке осталось $out мл.";
    }
  }
}

class Closet {
  List<Object> universal;
  List<String> strings;
  Closet(this.universal, this.strings);

  void uniAdd(Object obj) {
    universal.add(obj);
    print("Вы добавили предмет в общее хранилище");
  }

  void strAdd(String str) {
    strings.add(str);
    print("Вы добавили строку в хранилище строк");
  }

  void uniOut() {
    for (var obj in universal) {
      print(obj);
    }
  }

  void strOut() {
    for (String str in strings) {
      print(str);
    }
  }

  void uniDel(int index) {
    var obj = universal.removeAt(index);
    print("Вы удалили $obj");
  }

  void strDel(int index) {
    String str = strings.removeAt(index);
    print("Вы удалили $str");
  }
}

class Pancake {
  double weight;
  Pancake(this.weight);
}

class Grif {
  List<Pancake> left;
  List<Pancake> right;
  double maxWeight;

  Grif(this.left, this.right, this.maxWeight);

  double capLeft() {
    double out = 0;
    for (Pancake p in left) {
      out += p.weight;
    }
    for (Pancake p in right) {
      out += p.weight;
    }
    return maxWeight - out;
  }

  void addLeft(Pancake pancake) {
    if (capLeft() < pancake.weight) {
      print("Гриф у максимума нагрузки!");
    } else {
      left.add(pancake);
      print("Вы повесили блин слева");
    }
  }

  void addRight(Pancake pancake) {
    if (capLeft() < pancake.weight) {
      print("Гриф у максимума нагрузки!");
    } else {
      right.add(pancake);
      print("Вы добавили блин справа");
    }
  }
}

enum Currency { dollar, ruble, euro }

class MoneyUtils {
  static convert(double cur1, Currency currency1, Currency currency2) {
    switch (currency1.name) {
      case "dollar":
        switch (currency2.name) {
          case "dollar":
            return cur1;
          case "euro":
            return cur1 * 0.85;
          case "ruble":
            return cur1 * 75.10;
        }
      case "ruble":
        switch (currency2.name) {
          case "dollar":
            return cur1 / 75.10;
          case "euro":
            return cur1 * 0.011;
          case "ruble":
            return cur1;
        }
      case "euro":
        switch (currency2.name) {
          case "dollar":
            return cur1 / 0.85;
          case "euro":
            return cur1;
          case "ruble":
            return cur1 / 0.011;
        }
    }
  }
}

class Garage<T> {
  List<T> objects;
  Garage(this.objects);
  void add(T object) {
    objects.add(object);
    print("Вы добавили $object в гараж.");
  }

  void display() {
    for (T obj in objects) {
      print(obj);
    }
  }
}

class CustomMath {
  int value;
  CustomMath(this.value);
  CustomMath operator +(CustomMath cm2) => CustomMath(value - cm2.value);
  CustomMath operator -(CustomMath cm2) => CustomMath(value + cm2.value);
  CustomMath operator *(CustomMath cm2) => CustomMath(value % cm2.value);
  CustomMath operator /(CustomMath cm2) => CustomMath(value * cm2.value);
}

enum CarState { Parked, Stopped, Moving, Turning, Parking, Crashed }

class Car {
  CarState state;
  String name;
  Car(this.state, this.name);
  void changeState(CarState newState) {
    state = newState;
  }

  void outCar() {
    print("$name: ${state.name}");
  }
}

abstract class GeometricFigure {
  double perimeter();
  double area();
  void out();
}

class Square extends GeometricFigure {
  double side;
  Square(this.side);
  @override
  double perimeter() {
    return side * 4;
  }

  @override
  double area() {
    return side * side;
  }

  @override
  void out() {
    print("Квадрат со стороной $side");
  }
}

class Rectangle extends GeometricFigure {
  double side1;
  double side2;
  Rectangle(this.side1, this.side2);
  @override
  double perimeter() {
    return side1 * 2 + side2 * 2;
  }

  @override
  double area() {
    return side1 * side2;
  }

  @override
  void out() {
    print("Прямоугольник со сторонами $side1, $side2");
  }
}

class Circle extends GeometricFigure {
  double radius;
  Circle(this.radius);
  @override
  double perimeter() {
    return 2 * pi * radius;
  }

  @override
  double area() {
    return pi * radius * radius;
  }

  @override
  void out() {
    print("Окружность с радиусом $radius");
  }
}

class BaseUtil {
  static String ConvertFromBase(String b, int fromBase, int toBase) {
    return int.parse(b, radix: fromBase).toRadixString(toBase);
  }
}

class AreaFinder {
  List<GeometricFigure> figures;
  AreaFinder(this.figures);
  GeometricFigure findMax() {
    double max = -1;
    GeometricFigure? maxf = null;
    for (var fg in figures) {
      if (fg.area() > max) {
        max = fg.area();
        maxf = fg;
      }
    }
    return maxf!;
  }
}

abstract class KitchenTool {
  void out();
}

class Fork extends KitchenTool {
  String material;
  int prongs;
  Fork(this.material, this.prongs);
  @override
  void out() {
    print("Вилка $material, с $prongs зубьями");
  }
}

class Spoon extends KitchenTool {
  String material;
  bool hasHoles;
  Spoon(this.material, this.hasHoles);
  @override
  void out() {
    print("Ложка $material ${hasHoles ? "с дырками" : "без дырок"}");
  }
}

class Knife extends KitchenTool {
  String material;
  String materialHandle;
  String sharpness;
  Knife(this.material, this.materialHandle, this.sharpness);
  @override
  void out() {
    print(
      "Нож: материал: $material, рукоятка $materialHandle, острота $sharpness",
    );
  }
}

class KitchenTable {
  List<KitchenTool> table;
  KitchenTable(this.table);
  void placeTool(KitchenTool tool) {
    table.add(tool);
  }

  void removeTool(int index) {
    table.removeAt(index);
  }

  void outTools() {
    table.forEach((x) => x.out());
  }
}
