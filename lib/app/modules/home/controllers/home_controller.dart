import 'package:get/get.dart';

class HomeController extends GetxController {
  var totalOrders = 0.obs;
  var totalCustomers = 0.obs;

  var completedOrders = 3.obs;
  var pendingOrders = 2.obs;

  int get totalOrdersCount => completedOrders.value + pendingOrders.value;

  double get completedPercentage =>
      totalOrdersCount == 0 ? 0 : completedOrders.value / totalOrdersCount;

  @override
  void onInit() {
    super.onInit();
    // Dummy initial values - later connect to Firestore
    totalOrders.value = 5;
    totalCustomers.value = 2;
  }

  void incrementOrders() => totalOrders++;
  void incrementCustomers() => totalCustomers++;
}
