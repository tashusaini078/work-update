import 'package:flutter/material.dart';

class otppage extends StatefulWidget {
  const otppage({super.key});

  @override
  State<otppage> createState() => _otppageState();
}

class _otppageState extends State<otppage> {
  TextEditingController digit1=TextEditingController();
  TextEditingController digit2=TextEditingController();
  TextEditingController digit3=TextEditingController();
  TextEditingController digit4=TextEditingController();

  final f1=FocusNode();
  final f2=FocusNode();
  final f3=FocusNode();
  final f4=FocusNode();

  Widget otpBox(TextEditingController controller,cf,nf,pf) {
    return Container(
      width: 50,
      margin: EdgeInsets.all(5),
      child: TextField(
        controller: controller,
        focusNode: cf,
        keyboardType: TextInputType.number,
        textAlign: TextAlign.center,
        maxLength: 1,
        style: TextStyle(color: Colors.white),
        decoration: InputDecoration(
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(5),
            borderSide: BorderSide(color: Colors.white,width: 2)
          ),
        ),
        onChanged: (value){
          if(value.length==1) {
            FocusScope.of(context).requestFocus(nf);
          }
          if(value.isEmpty){
            FocusScope.of(context).requestFocus(pf);



          }
        }
      ),
    );
  }

        @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Color(0xFF1B2577),
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 300),
            Text("Enter otp",style: TextStyle(color: Colors.white,fontSize:20,fontWeight: FontWeight.bold),),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                otpBox(digit1,f1,f2,null),
                SizedBox(width: 10),
                otpBox(digit2,f2,f3,f1),
                SizedBox(width: 10),
                otpBox(digit3,f3,f4,f2),
                SizedBox(width: 10),
                otpBox(digit4,f4,null,f3),

                ],
            ),
            SizedBox(height: 20),
            ElevatedButton(onPressed: (){},
              style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
              child: Text("submit",style: TextStyle(color: Colors.white,fontSize: 20, fontWeight: FontWeight.bold),),

            )
          ],
        ),
      ),
      );

  }
}
