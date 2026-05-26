import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:keshva_credit_update/userAuth/apiDir/appApi.dart';
import 'package:shared_preferences/shared_preferences.dart';

class previous_work extends StatefulWidget {
  const previous_work({super.key});

  @override
  State<previous_work> createState() => _previous_workState();
}

class _previous_workState extends State<previous_work> {
  Map<String,dynamic>?previousupdate;
  int count=0;
  String? progress;
  String selectedprogress="all";
  List data =[];
  List filteredlist=[];
  bool isLoading = true;
  String? dateSelector;

  Widget filterprogress(String type ){
    Color selectColor =Colors.grey;
    switch(type){
      case "good":
        selectColor=Color(0xFF4ADE80);
      break;
      case "bad":
        selectColor=Color(0xFFF87171);
        break;
      case "best":
        selectColor=Color(0xFF2DD4BF);
        break;
      case "pending":
        selectColor=Color(0xFFD3B683);
        break;
    }
    return ChoiceChip(
      label :Text(type.toLowerCase()),
      selected: selectedprogress==type,
      backgroundColor: selectColor,
      selectedColor: selectColor,

      onSelected: (value){
        setState(() {
          selectedprogress=type;
        });
        print("$selectedprogress");
        allfilteredprogress();
      },
    );
  }
   void allfilteredprogress(){
    if (selectedprogress == "all")
    {
      filteredlist = data;
    }
      else{
        filteredlist=data.where((item){
          return item["workProgress"].
          toString().
          toLowerCase()==selectedprogress.toLowerCase();
        }
        ).toList();
        print("$filteredlist");

     }
      setState(() {

      });
   }
   void filterdate(){
      if (dateSelector==null) {
       filteredlist=data;
      }
      else {
        filteredlist = data.where((item) {
          String apiDate = item["createdAt"].toString().split("T")[0];
          return apiDate == dateSelector;
        }).toList();
      }
    print("filteredlist:$filteredlist");
      setState(() {

      });
 }  pickdate()async{
    DateTime? getdate=await showDatePicker(
        context: context,
        initialDate:DateTime.now(),
        firstDate: DateTime(2025),
        lastDate: DateTime(2030),

    builder: (context, child) {
      return Center(
          child: Transform.scale(
              scale: 0.75,
              child: Theme(
        data: ThemeData(
          textButtonTheme: TextButtonThemeData(
            style: TextButton.styleFrom(
              foregroundColor: Colors.orange,
            ),
          ),
          colorScheme: ColorScheme.dark(
            primary: Colors.blue,
            onPrimary: Colors.white,
            onSurface: Colors.white,
          ),
        ),
        child: child!,
      )));
    },
    );
    if (getdate!=null){
      String formattedDate = "${getdate.day}/${getdate.month}/${getdate.year}";
      setState(() {
        dateSelector = formattedDate;
        setState(() {});
      });
      filterdate();}}
  @override
  void initState(){
    super.initState();
    previous_update();

  }
 Color getcolor(String progress){
    switch (progress.toLowerCase()){
      case "good":
        return Color(0xFF4ADE80);
      case "bad":
        return Color(0xFFF87171);
      case "best":
        return Color(0xFF2DD4BF);
        default:
          return Color(0xFFBC954E);
    }
}
  Color textcolor(String progress){
    switch (progress.toLowerCase()){
      case "good":
        return Color(0xFF160723);
      case "bad":
        return Colors.black;
      case "best":
        return Color(0xFF0C0D17);
      default:
        return Colors.black;
    }

  }
  Widget getstickert(String progress){
    switch (progress.toLowerCase()){
      case "good":
        return Image.asset("assets/good1.png");
      case "bad":
        return  Image.asset("assets/bad.png");
      case "best":
        return Image.asset("assets/best.png");
      default:
        return Image.asset("assets/pending2.png");
    }}
  void previous_update()async{

      final prefs = await SharedPreferences.getInstance();
    String? token= prefs.getString("token");
    String? userName=prefs.getString("userName");
      if (token == null || userName == null) {
        print("Token ya username missing");
        print("token:$token");
        print("username:$userName");
        return;
      }

    final obj= api();
    final response = await obj.allupdate();
    setState(() {
      previousupdate=response;
      data =response["data"];
      count = response["count"];
      progress=response["progress"];
      isLoading= false;
      filteredlist = data;
    });

  }

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0E1235),
      appBar: AppBar(
        iconTheme:IconThemeData(color: Colors.white),
        backgroundColor: Color(0xFF202657),
        title: Text(" Total updates $count",style: TextStyle(color: Colors.white,fontSize: 20,fontWeight: FontWeight.bold),),

      actions: [
        IconButton(
          icon: Icon(Icons.calendar_today,size: 30),
          onPressed: pickdate,
        )
      ],
        bottom: PreferredSize(
            preferredSize: Size.fromHeight(60),
            child :SingleChildScrollView(
              scrollDirection: Axis.horizontal,
                child: Row(
              children: [
                filterprogress("all"),
                SizedBox(width: 5),
                filterprogress("good"),
                SizedBox(width: 5),
                filterprogress("bad"),
                SizedBox(width: 5),
                filterprogress("best"),
                SizedBox(width: 5),
                filterprogress("pending")
              ],

            )
            )),
      ),
      body: isLoading ?
      Center(child: CircularProgressIndicator())
      : previousupdate==null
      ?Center(child: Text("data not found"))
        : filteredlist.isEmpty
    ? Padding(
      padding: const EdgeInsets.all(8.0),
      child:Align(
        alignment: AlignmentDirectional.topStart,
      child: Text("You did not add any work update on this date",style: TextStyle(color: Colors.white,),)),
    )
    : ListView.builder(
        itemCount: filteredlist.length,
          itemBuilder:(context, index){
          final item =  filteredlist[index];
          final progress=item["workProgress"];
          return SingleChildScrollView(
              child: Container(
                margin: EdgeInsets.all(12),
                child: Card(
                  color: getcolor(progress),
                  child: Stack(
                      clipBehavior: Clip.none,
                  children: [
                      Padding(
                  padding: EdgeInsets.all(15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(height: 5),
                        Text(item["createdAt"],style: TextStyle(color: Colors.white,fontSize: 18,fontWeight: FontWeight.bold,),textAlign: TextAlign.center,
                    ),
                        SizedBox(height:5),
                        Text(item["message"],style: TextStyle(color: Color(0xFF0E1235),fontSize: 20),softWrap: true,
                          ),
                        SizedBox(height: 5), Text(item["workProgress"],style: TextStyle(
                        color: textcolor(item["workProgress"]),fontSize: 20,fontWeight: FontWeight.bold
                           ),
                        )]),
                            ),
                    Positioned(
                      top: -15,
                        right: 8,
                        child: Container(
                      height: 70,
                      width: 70,
                      child: Card(
                        color: Colors.yellow,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(360),
                          side: BorderSide(color: Colors.white,width: 3)
                        ),
                        child: getstickert(progress),
                      ),
                    ))

                    ]),
                 ) ));}
      ));
  }
}
