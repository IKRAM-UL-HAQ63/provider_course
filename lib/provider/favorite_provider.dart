import 'package:flutter/foundation.dart';

 class FavoriteProvider with ChangeNotifier{
   List<int> _selectedItem = [];
   List<int> get selectedItem => _selectedItem;


   void toggleFavorite(int index){
     if(_selectedItem.contains(index)){
       _selectedItem.remove(index);
     }else{
       _selectedItem.add(index);
     }
     notifyListeners();
   }
 }