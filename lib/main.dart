import 'package:flutter/material.dart';

void main() {
  String name = "Kayrat Nurtas";
  int age = 40;
  double height = 1.75;
  bool isFamous = true;
  print(name);
  print(age);
  print(height);
  print(isFamous);
  // int count = 0;
  // while (count <= 10) {
  //   print("Счетчик $count");
  // все эти варианты идентичны
  // count = count + 1;
  // count += 1;
  //   count++;
  // }

  // int c = 0;
  // while (c <= 10) {
  //   print("Счетчик $c");
  //   c++;
  // }

  // int counterDo = 10;
  // do {
  //   print("Счетчик $counterDo");
  //   counterDo++;
  // } while (counterDo < 10);

  // выводим число, но если =7, то выведем текст
  // for (int counterFor = 0; counterFor < 10; counterFor++) {
  //   if (counterFor == 7) {
  //     print("Lucky Number Slevin!");
  //   } else {
  //     print("Счетчик $counterFor");
  // print("Back Luck!");
  //   }
  // }

  // for (int i = 0; i < 10; i++) {
  //   for (int j = 0; j < 10; j++) {
  //     print("$i$j");
  //   }
  // }

  // List<int> ages = [5, 7, 30, 41, 60, 72];
  // int total = 0;

  // for (var age in ages) {
  //   total = total + age;
  // }

  // print("Нам всего $total лет");

  // int favorite = 5;
  // int sum = 0;
  // int counter = 0;
  // for (int i = 0; i <= 10; i++) {
  //   int miltiply = favorite*i;
  //   sum+=miltiply;
  //   print("$favorite * $i = ${miltiply}; sum = $sum;");
  //   counter++;
  // }

  // print("avg=${sum~/counter}");
  // int counter = 0;
  // for (; counter <= 10; counter++) {
  //   int miltiply = favorite*counter;
  //   sum+=miltiply;
  //   print("$favorite * $counter = ${miltiply}; sum = $sum;");
  // }
  // print("avg=${sum~/counter}");
  print("I'm $name, and I'm $age years old");

  Map<String, int> prices = {"Хлеб": 290, "Молоко": 900, "Яйца": 690};
  for (var item in prices.entries) {
    print("${item.key} - ${item.value}");
  }
  print(prices.entries);
  print(prices.keys);
  print(prices.values);

  for (var item in prices.keys) {
    print("${item}");
    // print("${item.key} - ${item.value}");
  }

  for (var item in prices.values) {
    print("${item}");
  }

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Пользователь',
            style: TextStyle(color: Colors.white),
          ),
          leading: const Icon(Icons.account_circle, color: Colors.white),
          backgroundColor: const Color.fromARGB(255, 26, 71, 150),
          actions: const [
            Icon(Icons.search, color: Colors.white),
            SizedBox(width: 10),
            Icon(Icons.more_vert, color: Colors.white),
            SizedBox(width: 10),
            Icon(Icons.settings, color: Colors.white),
            SizedBox(width: 10),
          ],
          centerTitle: true,
          // elevation: 4.0,
        ),
        // body: Center(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ClipOval(
                child: Image.asset(
                  'assets/681-536x354.jpg',
                  width: 300,
                  height: 300,
                  fit: BoxFit.cover,
                ),
              ),
              // обычный текст с настройкой стиля
              Text(
                'Kairat Zholdybayev',
                style: TextStyle(
                  fontSize: 35,
                  fontFamily: 'Roboto',
                  fontStyle: FontStyle.normal,
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 0, 0, 0),
                ),
                textAlign: TextAlign.center,
              ),

              // иконка из библиотеки Material Icons
              // child: Icon(
              //   Icons.home,
              //   size: 250,
              //   color: Color.fromARGB(255, 58, 97, 166),
              // ),

              // изображение из сети
              // child: Image(
              //   image: NetworkImage('https://picsum.photos/200/300'),
              //   width: 300,
              //   height: 300,
              //   fit: BoxFit.cover,
              // ),
              // child: Image.network(
              //   'https://picsum.photos/200/300',
              //   width: 300,
              //   height: 300,
              //   fit: BoxFit.cover,
              // ),
              // child:

              // кнопка
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      print("Elevated Button Pressed");
                    },
                    child: Text("+Добавить в друзья"),
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(40, 55),
                      textStyle: const TextStyle(fontSize: 17),
                      backgroundColor: Color.fromARGB(255, 26, 71, 150),
                      foregroundColor: Colors.white,
                    ),
                  ),
                  const SizedBox(width: 15),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(40, 55),
                      textStyle: const TextStyle(fontSize: 17),
                      backgroundColor: Color.fromARGB(255, 26, 71, 150),
                      foregroundColor: Colors.white,
                    ),
                    child: Text("Написать"),
                    // onPressed: null,
                    onPressed: () {
                      print("Elevated Button Pressed");
                    },
                  ),
                ],
              ),

              // иконка кнопка
              // child: IconButton(
              //   icon: Icon(Icons.save),
              //   iconSize: 50,
              //   color: Color.fromARGB(255, 58, 97, 166),
              //   onPressed: null,
              //   // onPressed: () {
              //   //   print("Сохранено");
              //   // },
              // ),
            ],
          ),
        ),
      ),
    );
  }
}
