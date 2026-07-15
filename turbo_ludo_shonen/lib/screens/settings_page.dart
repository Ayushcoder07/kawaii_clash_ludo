import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/design_system.dart';
import '../state/ludo_state.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<LudoGameState>(context);

    return Scaffold(
      backgroundColor: ShonenColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: ShonenColors.mangaBlack),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "SETTINGS",
          style: ShonenTextStyles.headlineLg(),
        ),
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(4),
          child: Container(
            color: ShonenColors.mangaBlack,
            height: 4,
          ),
        ),
      ),
      body: CustomPaint(
        painter: HalftonePainter(),
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Audio Focus section
              const SizedBox(height: 12),
              _buildCategoryTitle("AUDIO FOCUS", ShonenColors.primary),
              const SizedBox(height: 8),
              ShonenContainer(
                backgroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: ShonenColors.primary,
                            borderRadius: BorderRadius.circular(4),
                            border: Border.all(color: ShonenColors.mangaBlack, width: 2),
                          ),
                          child: const Icon(Icons.volume_up, color: Colors.white),
                        ),
                        const SizedBox(width: 16),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "GAME",
                              style: ShonenTextStyles.labelBold(),
                            ),
                            Text(
                              "SOUND",
                              style: ShonenTextStyles.labelBold(),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Switch(
                      value: state.isSoundEnabled,
                      activeThumbColor: ShonenColors.primary,
                      onChanged: (val) {
                        state.toggleSound(val);
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Alerts Section
              _buildCategoryTitle("ALERTS", ShonenColors.secondary),
              const SizedBox(height: 8),
              ShonenContainer(
                backgroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: ShonenColors.secondary,
                            borderRadius: BorderRadius.circular(4),
                            border: Border.all(color: ShonenColors.mangaBlack, width: 2),
                          ),
                          child: const Icon(Icons.notifications, color: Colors.white),
                        ),
                        const SizedBox(width: 16),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "APP",
                              style: ShonenTextStyles.labelBold(),
                            ),
                            Text(
                              "NOTIFICATIONS",
                              style: ShonenTextStyles.labelBold(),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Switch(
                      value: state.isNotificationsEnabled,
                      activeThumbColor: ShonenColors.secondary,
                      onChanged: (val) {
                        state.toggleNotifications(val);
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Rate App Action button
              ShonenContainer(
                backgroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                child: InkWell(
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        backgroundColor: ShonenColors.tertiary,
                        content: Text(
                          "THANK YOU FOR THE RATING!",
                          style: ShonenTextStyles.labelBold(color: Colors.white),
                        ),
                      ),
                    );
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.star, color: ShonenColors.primary, size: 28),
                          const SizedBox(width: 16),
                          Text(
                            "RATE THIS APP",
                            style: ShonenTextStyles.labelBold(),
                          ),
                        ],
                      ),
                      const Icon(Icons.arrow_forward_ios, color: ShonenColors.mangaBlack, size: 20),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryTitle(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: color,
        border: Border.all(color: ShonenColors.mangaBlack, width: 2),
      ),
      child: Text(
        text,
        style: ShonenTextStyles.labelBold(color: Colors.white),
      ),
    );
  }
}
