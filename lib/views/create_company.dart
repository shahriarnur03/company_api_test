import 'package:flutter/material.dart';

class CreateCompany extends StatefulWidget {
  const CreateCompany({super.key});

  @override
  State<CreateCompany> createState() => _CreateCompanyState();
}

class _CreateCompanyState extends State<CreateCompany> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Create Company",
          style: TextStyle(
            color: Colors.white,
            letterSpacing: 1.5,
            fontSize: 25,
          ),
        ),
        backgroundColor: Colors.blueAccent,
      ),
      body: Container(
        margin: EdgeInsets.symmetric(horizontal: 15),
        child: Column(
          children: [
            Container(
              margin: EdgeInsets.symmetric(vertical: 10),
              child: TextField(
                controller: _nameController,
                decoration: InputDecoration(
                  label: Text('Name', style: TextStyle(color: Colors.grey, fontSize: 17),),
                  focusedBorder: OutlineInputBorder(
                  
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    width: 2,
                    color: Colors.blue
                  )
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: Colors.blueAccent)
                )
                ),
                
              ),
            ),
          
            Container(
              margin: EdgeInsets.symmetric(vertical: 10),
              child: TextField(
                controller: _phoneController,
                decoration: InputDecoration(
                  label: Text('Number', style: TextStyle(color: Colors.grey, fontSize: 17),),
                  focusedBorder: OutlineInputBorder(
                  
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    width: 2,
                    color: Colors.blue
                  )
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: Colors.blueAccent)
                )
                ),
                
              ),
            ),
          
            Container(
              margin: EdgeInsets.symmetric(vertical: 10),
              child: TextField(
                controller: _addressController,
                decoration: InputDecoration(
                  label: Text('Address', style: TextStyle(color: Colors.grey, fontSize: 17),),
                  focusedBorder: OutlineInputBorder(
                  
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    width: 2,
                    color: Colors.blue
                  )
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: Colors.blueAccent)
                )
                ),
                
              ),
            ),
          
          Container(
            margin: EdgeInsets.only(top: 15),
            height: 50,
            width: double.infinity,
            child: ElevatedButton(onPressed: (){},
            
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blueAccent
            ),
             child: Text("Submit", style: TextStyle(color: Colors.white, fontSize: 17),)),
          )
          ],
        ),
      ),
    );
  }
}
