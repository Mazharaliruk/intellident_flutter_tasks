import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'theme_controller.dart';

/// Settings screen with theme toggle
class SettingsView extends GetView<ThemeController> {
  const SettingsView({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Appearance section
          _buildSectionHeader('Appearance', context),
          const SizedBox(height: 12),
          _buildThemeCard(context),
          const SizedBox(height: 32),
          
          // About section
          _buildSectionHeader('About', context),
          const SizedBox(height: 12),
          _buildAboutCard(context),
          const SizedBox(height: 32),
          
          // App info section
          _buildSectionHeader('Application', context),
          const SizedBox(height: 12),
          _buildInfoCard(context),
        ],
      ),
    );
  }
  
  /// Build section header
  Widget _buildSectionHeader(String title, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 8),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.primary,
            ),
      ),
    );
  }
  
  /// Build theme toggle card
  Widget _buildThemeCard(BuildContext context) {
    return Card(
      child: Column(
        children: [
          Obx(() => SwitchListTile(
                title: const Text('Dark Mode'),
                subtitle: Text(
                  controller.isDarkMode.value
                      ? 'Dark theme enabled'
                      : 'Light theme enabled',
                ),
                value: controller.isDarkMode.value,
                onChanged: (value) => controller.toggleTheme(),
                secondary: Icon(
                  controller.isDarkMode.value
                      ? Icons.dark_mode
                      : Icons.light_mode,
                  color: Theme.of(context).colorScheme.primary,
                ),
              )),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  child: _buildThemePreview(
                    context,
                    'Light',
                    Colors.white,
                    Colors.black87,
                    !controller.isDarkMode.value,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildThemePreview(
                    context,
                    'Dark',
                    const Color(0xFF1E1E1E),
                    Colors.white,
                    controller.isDarkMode.value,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
  
  /// Build theme preview card
  Widget _buildThemePreview(
    BuildContext context,
    String label,
    Color bgColor,
    Color textColor,
    bool isActive,
  ) {
    return Container(
      height: 100,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isActive
              ? Theme.of(context).colorScheme.primary
              : Colors.grey.withOpacity(0.3),
          width: isActive ? 3 : 1,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            isActive ? Icons.check_circle : Icons.circle_outlined,
            color: isActive
                ? Theme.of(context).colorScheme.primary
                : textColor.withOpacity(0.5),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: TextStyle(
              color: textColor,
              fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
  
  /// Build about card
  Widget _buildAboutCard(BuildContext context) {
    return Card(
      child: Column(
        children: [
          ListTile(
            leading: Icon(
              Icons.info_outline,
              color: Theme.of(context).colorScheme.primary,
            ),
            title: const Text('About IntelliDent AI'),
            subtitle: const Text('Your personal dental health assistant'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              Get.dialog(
                AlertDialog(
                  title: const Text('About IntelliDent AI'),
                  content: const Text(
                    'IntelliDent AI is your personal dental health assistant powered by artificial intelligence. '
                    'Get personalized dental care tips, track your oral health journey, and maintain healthy teeth.',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Get.back(),
                      child: const Text('OK'),
                    ),
                  ],
                ),
              );
            },
          ),
          const Divider(height: 1),
          ListTile(
            leading: Icon(
              Icons.privacy_tip_outlined,
              color: Theme.of(context).colorScheme.primary,
            ),
            title: const Text('Privacy Policy'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              // Navigate to privacy policy
              Get.snackbar(
                'Privacy Policy',
                'Privacy policy page would open here',
                snackPosition: SnackPosition.BOTTOM,
              );
            },
          ),
        ],
      ),
    );
  }
  
  /// Build app info card
  Widget _buildInfoCard(BuildContext context) {
    return Card(
      child: Column(
        children: [
          ListTile(
            leading: Icon(
              Icons.info,
              color: Theme.of(context).colorScheme.primary,
            ),
            title: const Text('Version'),
            subtitle: const Text('1.0.0'),
          ),
          const Divider(height: 1),
          ListTile(
            leading: Icon(
              Icons.code,
              color: Theme.of(context).colorScheme.primary,
            ),
            title: const Text('Built with'),
            subtitle: const Text('Flutter & GetX'),
          ),
          const Divider(height: 1),
          ListTile(
            leading: Icon(
              Icons.business,
              color: Theme.of(context).colorScheme.primary,
            ),
            title: const Text('Developer'),
            subtitle: const Text('IntelliDent AI Team'),
          ),
        ],
      ),
    );
  }
}
