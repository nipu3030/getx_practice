import 'package:get/get.dart';

class CountController extends GetxController{
  RxInt count = 0.obs;

  //events
 void increment(){
   count.value++;
 }

 void decrement(){
   if(count.value>0){
     count.value--;
   }
 }


}
