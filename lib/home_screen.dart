import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:session_1/title_widget.dart';

import 'Home_grideWidget.dart';
import 'category.dart';
import 'login_page.dart';

class HomeScreen extends StatelessWidget {
  static const String routeName = 'homeScreen';

  List<TheCategory> categorylist = [];

  HomeScreen() {
    createCategory();
  }

  void createCategory() {
    for (int i = 0; i < 1000; i++) {
      categorylist.add(
        TheCategory(
          name: 'category num $i',
          image: 'assets/car.jpg',
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Hello Flutter"),
        backgroundColor: Colors.blue,
      ),

      body: Column(
        children: [
          ElevatedButton(
            onPressed: () {
              //ده لما
              Navigator.popUntil(context, (route) => route.settings.name==LoginPage.routeName);
            },
            child: Text('go to login '),
          ),
          //طيب لو عاوز البوش يحصل وميرجعش تاني زي get of كدخ ال هو روح الاسكرينه ومش عاوز ترجع تاني
ElevatedButton(onPressed: (){
  Navigator.of(context).pushReplacementNamed(LoginPage.routeName);
}, child: Text('go with out رجوع'))
          // لازم نحط ListView جوه Expanded لما تكون مع Column
          // عشان تاخد المساحة الباقية من الشاشة
          // ولو معملناش كده هيطلع Error في الHeight
         , Expanded(
            child: ListView.builder(
              itemCount: categorylist.length,
              itemBuilder: (context, index) {
                return HomeGridewidget(
                  title: categorylist[index].name,
                  image: categorylist[index].image,
                );
              },
            ),
          ),

          /*SingleChildScrollView(
            child: Column(
              children: categorylist.map((TheCategory category) {
                return HomeGridewidget(
                  title: category.name,
                  image: category.image,
                );
              }).toList(),
            ),
          ),*/

          // هنا بنبعت الفانكشن كبراميتر عشان كده مش بنكتب القوسين بنوعها
          // الفانكشن ال هي تو ماب دي احنا عاملينها عشان نحول الليسته من اوجيكت ل ويدجيت

          // categorylist.map(MapToCategory).toList(),
        ],
      ),
    );
  }

/*HomeGridewidget MapToCategory(TheCategory category){
    return HomeGridewidget(
      title: category.name,
      image: category.image,
    );
  }*/
}

// الارو فانكشن هي سطر واحد وفيها => وهي اختصار ل الانينمس فانكشن
