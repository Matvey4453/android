import 'package:flutter/cupertino.dart';
import 'package:first_flutter_flower/design/demension.dart';
import 'package:flutter/material.dart';
import 'package:first_flutter_flower/pages/vehical/vehical_item.dart';

class VehicleList extends StatelessWidget {
  const VehicleList({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(children: <Widget>[
      _list(),
      _uppdateItem(),
    ]);
  }

  // Widget _list(){
  //   return ListView.separated(
  //     itemCount: 15,
  //     physics: const ClampingScrollPhysics(),
  //     padding: EdgeInsets.only(left:16 , right:16,top:16),
  //     separatorBuilder: (BuildContext context,int index){
  //       return const SizedBox(
  //         height: height8,
  //       );
  //     }, 
  //     itemBuilder: (BuildContext context,int index){
  //       return Container(height: 64, color: surfaceColor);
  //     },
  //   );
  // }//вернет лист

  //наработка для того чтобы не расстягивались листы
  Widget _list() {
    return ScrollConfiguration(
      // Вот она, эта спасительная строчка (БЕЗ const в начале!):
      behavior: ScrollBehavior().copyWith(overscroll: false),
      
      child: ListView.separated(
        itemCount: 15,
        physics: const ClampingScrollPhysics(), // Жестко тормозит на краях
        padding: const EdgeInsets.only(left: 16, right: 16, top: 16),
        separatorBuilder: (BuildContext context, int index) {
          return const SizedBox(
            height: height8, // Убедись, что height8 импортирован из dimensions
          );
        },
        itemBuilder: (BuildContext context, int index) {
          return const VehicalItem();
        },
      ),
    );
  }//вернет лист

  Widget _uppdateItem(){
    return Container();
  }

}