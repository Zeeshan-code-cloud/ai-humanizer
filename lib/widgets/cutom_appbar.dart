import 'package:ai_humanizer/features/home_view/export.dart';

class Custom_Appbar extends StatelessWidget {
  String title;
   Custom_Appbar({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0.0,

      leading: GestureDetector(
        onTap: (){
          Get.back();
        },
        child: Center(
          child: Container(
            height: 32,
            width: 32,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.black,

            ),
            child: Icon(Icons.arrow_back, color: Colors.white,),
          ),
        ),
      ),
      centerTitle: true,
      title: AppText(title,fontSize: 20,fontWeight: FontWeight.w700,color: Colors.black,),
    );
  }
}
