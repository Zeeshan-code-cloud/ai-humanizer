import 'package:ai_humanizer/features/home_view/export.dart';
import 'package:ai_humanizer/features/setting_view/controller/setting_controller.dart';
import 'package:sizer/sizer.dart';


class SettingView extends GetView<SettingController> {
  const SettingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 4.w),
            child: Column(
              children: [
                Row(children: [AppText("Setting", fontSize: 18,fontWeight: FontWeight.w800,color: Colors.black,)]),
             SizedBox(height: 4.w,),
                buildGetProCard(onTap: controller.onSubscribtion),
                SizedBox(height: 4.w,),
                SizedBox(
                  child: ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: controller.settingTiles.length,
                      itemBuilder: (context, index){
                    final item = controller.settingTiles[index];
                    return buildActionCard(
                      color: item.iconColor.withOpacity(0.2),
                        icon: item.icon, title: item.title, onPressed: item.onpressed);
                  }),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildActionCard({
    required Widget icon,
    required String title,
    required VoidCallback onPressed,
    required Color color,
  }) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        margin:  EdgeInsets.only(top: 2.w),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: const Color(0xFFF5F5F5),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Row(
          children: [
            /// 🔹 Left Icon Circle
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: color
              ),
              child: icon
            ),

            const SizedBox(width: 12),

            /// 🔹 Title
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),

            /// 🔹 Arrow Icon
            const Icon(
              Icons.arrow_forward_ios,
              size: 18,
              color: Colors.black54,
            ),
          ],
        ),
      ),
    );
  }
  
  Widget buildGetProCard({
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          gradient: const LinearGradient(
            colors: [
              Color(0xFF4FCB9B),
              Color(0xFF4AAFA9),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Stack(
          children: [
            /// 🔹 Background Circle Effect
            Positioned(
              right: -40,
              top: -40,
              child: Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.08),
                ),
              ),
            ),

            /// 🔹 Content
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// Title
                const Text(
                  "Get Pro",
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 6),

                const Text(
                  "Get access to all features",
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white70,
                  ),
                ),

                const SizedBox(height: 16),

                /// Features
                _buildFeature("Unlimited AI Humanization"),
                _buildFeature("Unlimited Text Input"),
                _buildFeature("Advanced Grammar Fixes"),
                _buildFeature("Smart AI Detection"),

                const SizedBox(height: 24),

                /// Button
                GestureDetector(
                  onTap: onTap,
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: const Center(
                      child: Text(
                        "Get Pro",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF4AAFA9),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            /// 🔹 Right Icon (Diamond)
            const Positioned(
              right: 10,
              top: 20,
              child: Icon(
                Icons.diamond_outlined,
                size: 80,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeature(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          SvgPicture.asset(AppIcons.premium),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 15,
              ),
            ),
          ),
        ],
      ),
    );
  }

}
