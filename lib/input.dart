import 'package:flutter/material.dart';


class input extends StatefulWidget {
  const input({super.key});

  @override
  State<input> createState() => _inputState();
}

class _inputState extends State<input> {
  @override
  Widget build(BuildContext context) {
    TextEditingController phoneController = TextEditingController();
    TextEditingController passwordController = TextEditingController();
    return Scaffold(
    appBar: AppBar(
    title:Text('Facebook',
    style:TextStyle(
      color: Colors.white,
      fontSize: 35,
      fontWeight: FontWeight.bold
    ),
    ) ,
    backgroundColor: Colors.blue,

    ),
    body:SafeArea(
    child: SingleChildScrollView(
    child: Column(
    mainAxisAlignment: MainAxisAlignment.start,
    children: [
    SizedBox(height:10,),
      CircleAvatar(
        radius: 70,
        backgroundImage: NetworkImage(
          "https://imgs.search.brave.com/1P5B8zC1WL7RpiW8PYRt1LzBTQv8gaH-sLrEo9pUqd0/rs:fit:860:0:0:0/g:ce/aHR0cHM6Ly9pLnBp/bmltZy5jb20vb3Jp/Z2luYWxzL2RiLzE5/LzMzL2RiMTkzMzJh/MjNhNDRmNzcyYzVh/MTg1NWE4YWFiZjcw/LmpwZw"
    ),
      ),

    SizedBox(height:10,),
    Padding(
    padding: const EdgeInsets.symmetric(horizontal:10,vertical: 20),
    child: TextField(
    controller: phoneController,
    keyboardType:TextInputType.phone,
    maxLength:11,
    cursorColor:Colors.deepOrange,

    decoration: InputDecoration(
    prefixIcon: Icon(Icons.phone),
    suffixIcon:Icon(Icons.check),
    border: OutlineInputBorder(
    borderRadius: BorderRadius.circular(20),
    ),

    enabledBorder: OutlineInputBorder(
    borderRadius: BorderRadius.circular(20),
    borderSide: BorderSide(color: Colors.black),
    ),

    focusedBorder: OutlineInputBorder(
    borderRadius: BorderRadius.circular(20),
    borderSide: BorderSide(color: Colors.blueAccent),
    ),

    filled: true,
    fillColor: Colors.grey.shade100,
    contentPadding: EdgeInsets.all(20),


    hintText: 'Enter number',
    hintStyle: TextStyle(
    fontSize: 20,
    color: Colors.blueAccent,

    ),
    helperText:'+8801****',
    helperStyle: TextStyle(
    fontSize: 10,
    color: Colors.blue,
    ),
    labelText: "Phone Number:",
    labelStyle: TextStyle(
    fontSize: 10,
    color: Colors.blue,
    )

    )

    ),
    ),

    // SizedBox(height:10,),
    Padding(
    padding: const EdgeInsets.symmetric(horizontal:10,vertical: 20),
    child: TextField(
    controller: passwordController,
    obscureText:true,
    keyboardType:TextInputType.name,
    maxLength:100,
    cursorColor:Colors.black,

    decoration: InputDecoration(
    prefixIcon: Icon(Icons.lock),
    suffixIcon:Icon(Icons.remove_red_eye),
    border: OutlineInputBorder(
    borderRadius: BorderRadius.circular(20),
    ),

    enabledBorder: OutlineInputBorder(
    borderRadius: BorderRadius.circular(20),
    borderSide: BorderSide(color: Colors.black),
    ),

    focusedBorder: OutlineInputBorder(
    borderRadius: BorderRadius.circular(20),
    borderSide: BorderSide(color: Colors.black),
    ),

    filled: true,
    fillColor: Colors.grey.shade100,
    contentPadding: EdgeInsets.all(20),


    hintText: 'Enter Password',
    hintStyle: TextStyle(
    fontSize: 20,
    color: Colors.blueAccent,

    ),

    labelText: "Password:",
    labelStyle: TextStyle(
    fontSize: 10,
    color: Colors.blue,
    )

    )

    ),
    ),

    SizedBox(
    width: double.infinity,
    child: ElevatedButton(onPressed: (){
    print(phoneController.text);
    print(passwordController.text);
    phoneController.clear();
    passwordController.clear();

    if(passwordController.text.length<8){
    print("Password must be minimum 8 character");

    }
    },
    style: ElevatedButton.styleFrom(
    backgroundColor: Colors.blue, // 🔵 Button color
    foregroundColor: Colors.white, // ⚪ Text color
    padding: EdgeInsets.symmetric(vertical: 15),
    ),
    child:Text("Login")),
    )

    ],


    ),
    ),
    ),


    );
    }
    }
