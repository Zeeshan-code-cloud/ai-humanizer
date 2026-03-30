import 'package:ai_humanizer/features/history_view/controller/history_controller.dart';
import 'package:ai_humanizer/features/home_view/export.dart';
import 'package:ai_humanizer/utils/app_assets.dart';
import 'package:sizer/sizer.dart';

import '../../core/services/storage_services/local_storage_services.dart';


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
                  child: Obx(() {
                    if(controller.historyList.isEmpty){
                      return Column(
                        children: [
                          Image.asset(AppAssets.emptyBox, fit: BoxFit.contain,),
                          SizedBox(height: 4.w,),
                          AppText("No history found", fontSize: 20,fontWeight: FontWeight.w600,color: Colors.black54,)
                        ],
                      );
                    }
                    return ListView.builder(
                        physics: NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemCount: controller.historyList.length,
                        itemBuilder: (context, index){
                          final item = controller.historyList[index];
                          return HistoryCard(
                            dotColor: item.dotColor,
                            title: item.title,
                            description: item.output,
                            date: item.date,
                            onCopy: controller.onCopy,
                            onDelete: (){
                              LocalStorageService().deleteItem(index);
                            },
                          );
                        });
                  }
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
