import "package:sizer/sizer.dart";
import 'export.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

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
                Padding(
                  padding: EdgeInsets.only(left: 1.w, top: 6.w, right: 1.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      AppText(
                        "Ai Humanizer",
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                      ),
                      SvgPicture.asset(AppIcons.filteredIcon),
                    ],
                  ),
                ),
                SizedBox(height: 3.h),
                SizedBox(
                  child: ListView.builder(
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: controller.customToolCards.length,
                    itemBuilder: (context, index) {
                      final item = controller.customToolCards[index];
                      return CustomToolCard(
                        title: item.title,
                        onTap: item.voidCallback,
                        image: item.image,
                      );
                    },
                  ),
                ),
                SizedBox(height: 3.w),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AppText(
                      "Recent Activities",
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                    AppText(
                      "See All",
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                      color: Colors.black38,
                    ),
                  ],
                ),
                SizedBox(height: 4.h,),
                SizedBox(
                  child: ListView.builder(
                      physics: NeverScrollableScrollPhysics(),

                      shrinkWrap: true,
                    itemCount: controller.HistoryCardModel.length,
                      itemBuilder: (context, index){
                      final item = controller.HistoryCardModel[index];
                    return HistoryCard(
                      dotColor: item.dotColor,
                      title: item.title,
                      description: item.description,
                      date: item.date,
                      onCopy: controller.onCopy,
                      onDelete: controller.on_Delete,
                    );
                  }),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
