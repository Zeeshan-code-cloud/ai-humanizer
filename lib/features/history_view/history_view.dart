import 'package:ai_humanizer/features/history_view/controller/history_controller.dart';
import 'package:ai_humanizer/features/home_view/export.dart';
import 'package:sizer/sizer.dart';


class HistoryView extends GetView<HistoryController> {
  const HistoryView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 4.w),
          child: Column(
            children: [
              Row(children: [
                AppText("History View", fontSize: 18,fontWeight: FontWeight.w700,color: Colors.black,),

              ]),
              SizedBox(height: 4.h,),
              Expanded(
                child: SizedBox(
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
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
