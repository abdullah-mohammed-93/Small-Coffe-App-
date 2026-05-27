import 'package:app_test_1/core/constant/image_constant.dart';
import 'package:app_test_1/core/models/category_model.dart';
import 'package:app_test_1/core/models/proudects_model.dart';

class HomeDataSoruce {
  List<CategoryModel> get categories => [
    CategoryModel(id: 0, name: "All Coffee"),
    CategoryModel(id: 1, name: "Machiato"),
    CategoryModel(id: 2, name: "Latte"),
    CategoryModel(id: 3, name: "Americano"),
  ];
  List<ProudctsModel> get products => [
    ProudctsModel(
      id: 1,
      name: "Caffe Mocha",
      image: MyAppImage.five,
      description:
          "A cappuccino is an approximately 150 ml (5 oz) beverage, with 25 ml of espresso coffee and 85ml of fresh milk the fo",
      type: "Deep Foam",
      price: 6.53,
      rate: 4.5,
    ),
    ProudctsModel(
      id: 2,
      name: "Caffe Mocha",
      image: MyAppImage.one,
      description:
          "A cappuccino is an approximately 150 ml (5 oz) beverage, with 25 ml of espresso coffee and 85ml of fresh milk the fo",
      type: "Deep Foam",
      price: 2.53,
      rate: 4.5,
    ),
    ProudctsModel(
      id: 3,
      name: "Caffe Mocha",
      image: MyAppImage.two,
      description:
          "A cappuccino is an approximately 150 ml (5 oz) beverage, with 25 ml of espresso coffee and 85ml of fresh milk the fo",
      type: "Deep Foam",
      price: 8.53,
      rate: 4.5,
    ),
    ProudctsModel(
      id: 4,
      name: "Caffe Mocha",
      image: MyAppImage.three,
      description:
          "A cappuccino is an approximately 150 ml (5 oz) beverage, with 25 ml of espresso coffee and 85ml of fresh milk the fo",
      type: "Deep Foam",
      price: 5.53,
      rate: 4.5,
    ),
    ProudctsModel(
      id: 5,
      name: "Caffe Mocha",
      image: MyAppImage.four,
      description:
          "A cappuccino is an approximately 150 ml (5 oz) beverage, with 25 ml of espresso coffee and 85ml of fresh milk the fo",
      type: "Deep Foam",
      price: 4.53,
      rate: 4.5,
    ),
  ];
}
