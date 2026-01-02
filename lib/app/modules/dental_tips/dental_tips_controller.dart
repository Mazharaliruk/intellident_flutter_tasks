import 'package:get/get.dart';
import '../../../data/models/dental_tip.dart';
import '../../../data/services/dental_tips_service.dart';

/// Controller for managing dental tips list and details
class DentalTipsController extends GetxController {
  // Observable list of dental tips
  final RxList<DentalTip> dentalTips = <DentalTip>[].obs;
  
  // Loading state
  final RxBool isLoading = true.obs;
  
  // Error state
  final RxString errorMessage = ''.obs;
  
  // Selected category filter
  final RxString selectedCategory = 'All'.obs;
  
  @override
  void onInit() {
    super.onInit();
    loadDentalTips();
  }
  
  /// Load dental tips from local JSON
  Future<void> loadDentalTips() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      
      // Simulate network delay for better UX
      await Future.delayed(const Duration(milliseconds: 500));
      
      // Load tips from service
      final tips = await DentalTipsService.loadDentalTips();
      
      dentalTips.value = tips;
      isLoading.value = false;
    } catch (e) {
      errorMessage.value = 'Failed to load dental tips: $e';
      isLoading.value = false;
    }
  }
  
  /// Get filtered tips based on selected category
  List<DentalTip> get filteredTips {
    if (selectedCategory.value == 'All') {
      return dentalTips;
    }
    return DentalTipsService.filterByCategory(
      dentalTips,
      selectedCategory.value,
    );
  }
  
  /// Get all available categories
  List<String> get categories {
    final cats = DentalTipsService.getCategories(dentalTips);
    return ['All', ...cats];
  }
  
  /// Update selected category
  void setCategory(String category) {
    selectedCategory.value = category;
  }
  
  /// Refresh dental tips
  Future<void> refreshTips() async {
    await loadDentalTips();
  }
}
