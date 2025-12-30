import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class UserViewModel extends GetxController{

  final ImagePicker picker = ImagePicker();

   Rx<XFile?> finalPhoto = Rx<XFile?>(null);

  Future takePhoto()async{
    final XFile? photo = await picker.pickImage(source: ImageSource.camera);
    if(photo != null){
      finalPhoto.value = photo;
    }
    else{
      print("photo not clicked");
    }
  }

}