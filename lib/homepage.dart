import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:keshva_credit_update/animation.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:keshva_credit_update/login_page.dart';
import 'package:keshva_credit_update/previous.dart';
import 'package:keshva_credit_update/profile_page.dart';
import 'package:keshva_credit_update/userAuth/apiDir/appApi.dart';
import 'package:lottie/lottie.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:dropdown_button2/dropdown_button2.dart';


class homepage extends StatefulWidget {
  const homepage({super.key});
  @override
  State<homepage> createState() => _homepageState();
}

class _homepageState extends State<homepage> {
  bool showMsg =false;
  FocusNode nameFocus =FocusNode();
  FocusNode messageFocus =FocusNode();
  String? selectedDepartment;
  TextEditingController nameController = TextEditingController();
  TextEditingController messageController = TextEditingController();
  @override
  void initState(){
    super.initState();
    showdata();
  }
  void showdata()async{
    final prefs = await SharedPreferences.getInstance();
    String? userName= prefs.getString("userName");
    setState(() {
      nameController.text = userName ?? "";
    });
  }

  void logoutdialog(BuildContext context){

    showDialog(context: context, builder: (context)=>AlertDialog(
      backgroundColor: Color(0xFF1D1D4E),

      title: Text("logout",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 20)),
      content: Text("Are you sure you want to logout?",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 20),),
      actions: [
        TextButton(onPressed: (){
          Navigator.pop(context);
        },
            child: Text("cancel",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 20))
        ),
        TextButton(onPressed: (){
          Navigator.push(context, MaterialPageRoute(builder:(context)=>login_page()));
        }, child: Text("logout",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 20)))

      ],
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0E1235),
      appBar: AppBar(
        backgroundColor: Color(0xFF25255E),
        iconTheme: IconThemeData(
          color: Colors.white,
        ),
        title: Text(
          "Work update",
          style: TextStyle(color: Colors.white, fontSize: 22,fontWeight: FontWeight.bold),
        ),),

        drawer :SizedBox(
          width: 200,
          child: Drawer(
            backgroundColor: Color(0xFF0E1235),

            child: Column(
              children: [
                DrawerHeader(
                    decoration: BoxDecoration(
                      color: Color(0xFF25255E),
                    ),
                child: Align(
                  alignment: Alignment.bottomCenter,
                  child: Column(
                    children: [
                      Lottie.asset("assets/Success.json",width: 100),
                      Text(nameController.text,
                      style: TextStyle(color: Colors.white,fontSize: 22,fontWeight:FontWeight.bold),textAlign: TextAlign.center,),
                    ],
                  ),
                ),
                ),

                SizedBox(height: 15),
                ListTile(
                  leading: Icon(Icons.person,color: Colors.white),
                  onTap: (){
                    Navigator.pop(context);
                    Navigator.push(context, MaterialPageRoute(builder: (context)=> profile()));
                  },
                  title: Text("Profile",style: TextStyle(color: Colors.white)),
                  horizontalTitleGap: 20,
                ),
                Divider(
                  color: Colors.grey,
                  thickness: 1,
                ),

                SizedBox(height: 15),
                    ListTile(
                      leading: Icon(Icons.work,color:Colors.white,),
                      onTap: (){
                        Navigator.pop(context);
                        Navigator.push(context,MaterialPageRoute(builder: (context)=>previous_work()));
                      },
                      title: Text("All update",style: TextStyle(color: Colors.white),),
                      horizontalTitleGap: 20,
                    ),
                Divider(
                  color: Colors.grey,
                  thickness: 1,
                ),

                SizedBox(height: 15),
                ListTile(
                  leading:Icon(Icons.logout,color: Colors.white),
                  title:Text("logout",style: TextStyle(color: Colors.white),),
                  horizontalTitleGap: 20,
                  onTap: () async {
                    final prefs = await SharedPreferences.getInstance();
                    final String? token = prefs.getString("token");
                    await prefs.remove("token");
                    Navigator.pop(context);
                    logoutdialog(context);
                  }),
                Divider(
                  color: Colors.grey,
                  thickness: 1,
                ),
                Spacer(),
              Padding(
                padding: const EdgeInsets.only(bottom: 20),
                child: SizedBox(
                  height: 150,
                  child: Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: BorderSide(color: Colors.white,width: 2)
                    ),
                    color: Color(0xFF0E1235),
                    child: Padding(
                      padding: const EdgeInsets.all(15),
                      child: Center(
                            child : Text("Success is not just about completing tasks, but also about learning and improving with every step we take.",
                            style: TextStyle(color: Colors.white,fontSize: 14),textAlign: TextAlign.left,)
                        ),
                    ),
                  ) ),
              )
               ],
            ),
            ),
        ),

      body: Container(
        margin: EdgeInsets.all(15),
        child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(height: 70),
                Image.asset(
                  "assets/logo2.png",
                  width: 120,
                ),
                Container(
                  margin: EdgeInsets.all(15),
                  child: Card(
                      shape: RoundedRectangleBorder(
                          side: BorderSide(
                            color: Colors.white,
                            width: 2,
                          ),
                          borderRadius: BorderRadius.circular(15)),
                      color: Color(0xFF0E1235),
                      child: Padding(
                        padding:  EdgeInsets.all(20),
                        child: Column(
                          children: [
                            //visible?
                            Text(
                              "Daily Work Update",
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold),
                            ),
                                //: SizedBox(),
                            SizedBox(height: 25),
                            SizedBox(
                                width: 300,
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                      TextField(
                                        controller: nameController,
                                        focusNode: nameFocus,
                                        readOnly: true,
                                        onTap: (){
                                          setState(() {
                                            showMsg = true;
                                          });
                                        },
                                        style: TextStyle(
                                            color: Colors.white, fontSize: 15),
                                        decoration: InputDecoration(
                                            labelText: "Enter Name",
                                            helperText: showMsg ? "This field is only for read" : null,
                                            helperStyle: TextStyle(color: Colors.white),
                                            focusedBorder: OutlineInputBorder(
                                              borderSide: BorderSide(color: Colors.red),
                                            ),

                                            enabledBorder: OutlineInputBorder(
                                                borderRadius:
                                                BorderRadius.circular(15),
                                                borderSide: BorderSide(
                                                    color: Colors.white, width: 2)),
                                            labelStyle: TextStyle(
                                                color: Colors.white,
                                                fontSize: 18,
                                                fontWeight: FontWeight.bold)),
                                      ),
                                    SizedBox(height: 25),

                                    DropdownButtonFormField2<String>(
                                      isExpanded: true,
                                      menuItemStyleData: MenuItemStyleData(
                                        height: 55,
                                      ),
                                        dropdownStyleData :DropdownStyleData(
                                        decoration: BoxDecoration(
                                          color: Color(0xFF25255E),
                                          border: Border.all(color: Colors.white,width: 2),
                                          borderRadius: BorderRadius.circular(12)
                                        )
                                      ),
                                      items: [
                                        DropdownMenuItem(
                                          value: "Development",
                                          child: Column(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                children: [
                                                  Icon(Icons.laptop,color: Colors.white,size: 15),
                                                  SizedBox(width: 15),
                                                  Expanded(child: Text("Development",overflow: TextOverflow.ellipsis,)),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                        DropdownMenuItem(
                                          value: "Calling",
                                          child: Column(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                children: [
                                                  Icon(Icons.call,color: Colors.white,size: 15,),
                                                  SizedBox(width: 15),
                                                  Expanded(child: Text("Calling",overflow: TextOverflow.ellipsis,)),
                                                ],
                                              ),

                                            ],
                                          ),
                                        ),
                                        DropdownMenuItem(
                                          value: "Management",
                                          child: Column(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                children: [
                                                  Icon(Icons.group,color:Colors.white),
                                                  SizedBox(width: 10),
                                                  Expanded(child: Text("Management",overflow: TextOverflow.ellipsis,)),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                      style: TextStyle(
                                          color: Colors.white, fontSize: 15),
                                      decoration: InputDecoration(
                                          labelText: "Department",
                                          labelStyle: TextStyle(
                                              color: Colors.white,
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold),
                                          focusedBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: Colors.red,
                                            )
                                          ),
                                          enabledBorder: OutlineInputBorder(
                                              borderRadius:
                                              BorderRadius.circular(15),
                                                  borderSide: BorderSide(
                                                  color: Colors.white, width: 2))),
                                      onChanged: (value) {
                                        setState(() {
                                          selectedDepartment = value;
                                        });
                                      },
                                    ),
                                    SizedBox(height: 25),
                                    TextField(
                                      controller: messageController,
                                      focusNode: messageFocus,
                                      style: TextStyle(color: Colors.white),
                                      decoration: InputDecoration(
                                          labelText: "work Description",
                                          labelStyle: TextStyle(
                                              color: Colors.white,
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold),
                                          focusedBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: Colors.red,
                                            )
                                          ),
                                          enabledBorder: OutlineInputBorder(
                                              borderRadius:
                                              BorderRadius.circular(15),
                                              borderSide: BorderSide(
                                                  color: Colors.white, width: 2))),
                                    ),
                                    SizedBox(height: 25),
                                    ElevatedButton(
                                      onPressed: () async {
                                        if (nameController.text.isEmpty ||
                                            messageController.text.isEmpty) {
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(SnackBar(
                                            content: Text("enter required detail"),
                                          ));
                                          return;
                                        }
                                          final apiService = api();
                                          await apiService.savedata(
                                            name: nameController.text,
                                            department: selectedDepartment ??
                                                "N/A",
                                            message: messageController.text,
                                          );
                                        final prefs = await SharedPreferences.getInstance();
                                        await prefs.setString("userName", nameController.text);
                                        Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                                builder: (context) => animation()));
                                        print("Name:${nameController.text}");
                                        print(
                                            "selectedDpartment:${selectedDepartment}");
                                        print(
                                            "work Description:${messageController.text}");
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.white,
                                      ),
                                      child: Row(
                                        children: [
                                          SizedBox(width: 50),
                                          Center(child: Icon(Icons.check, color: Colors.black)),
                                          SizedBox(width: 10),
                                          Text(
                                            "Submit",
                                            style: TextStyle(
                                                color: Colors.black,
                                                fontSize: 20,
                                                fontWeight: FontWeight.bold,),
                                            textAlign: TextAlign.center,
                                          )
                                        ],
                                      ),
                                    )
                                  ],
                                ))
                          ],
                        ),
                      )),
                ),
                SizedBox(height: 100),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      onPressed :(){
                        print("instagram clicked");
        },
                      icon:  FaIcon(
                      FontAwesomeIcons.instagram,
                      color: Colors.pink,
                      size: 20,
                    ),),
                    SizedBox(width: 5),
                       IconButton(onPressed:(){
                         print(" Facebook clicked ");
                       },
                      icon: FaIcon(
                      FontAwesomeIcons.facebook,
                      color: Colors.blue,
                      size: 20,
                    ),
                    ) ,],

                ),
                Padding(
                  padding: const EdgeInsets.only(left: 25, right: 25),
                  child: Text(
                    "Reliable financial solutions in India.",
                    textAlign: TextAlign.center,style: TextStyle(color: Colors.white, fontSize: 15),
                  ),
                )
              ],
            )),
      ),
    );
  }
}