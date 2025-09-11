import 'package:company_api_test/models/company.dart';
import 'package:company_api_test/services/company_service.dart';
import 'package:flutter/material.dart';

class CreateCompany extends StatefulWidget {
  final Company? company;
  const CreateCompany({super.key, this.company});

  @override
  State<CreateCompany> createState() => _CreateCompanyState();
}

class _CreateCompanyState extends State<CreateCompany> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.company != null) {
      _nameController.text = widget.company!.name ?? '';
      _addressController.text = widget.company!.address ?? '';
      _phoneController.text = widget.company!.phoneNumber ?? '';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.company == null ? "Create Company" : "Edit Company",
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
                  hintText: "Enter Company Name",
                  label: Text(
                    'Name',
                    style: TextStyle(color: Colors.grey, fontSize: 17),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(width: 2, color: Colors.blue),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: Colors.blueAccent),
                  ),
                ),
              ),
            ),

            Container(
              margin: EdgeInsets.symmetric(vertical: 10),
              child: TextField(
                controller: _phoneController,
                decoration: InputDecoration(
                  label: Text(
                    'Number',
                    style: TextStyle(color: Colors.grey, fontSize: 17),
                  ),
                  hintText: 'Enter your phone number',
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(width: 2, color: Colors.blue),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: Colors.blueAccent),
                  ),
                ),
              ),
            ),

            Container(
              margin: EdgeInsets.symmetric(vertical: 10),
              child: TextField(
                controller: _addressController,
                decoration: InputDecoration(
                  label: Text(
                    'Address',
                    style: TextStyle(color: Colors.grey, fontSize: 17),
                  ),
                  hintText: 'Enter your address',
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(width: 2, color: Colors.blue),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: Colors.blueAccent),
                  ),
                ),
              ),
            ),

            Container(
              margin: EdgeInsets.only(top: 15),
              height: 50,
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () async {
                  if (widget.company == null) {
                    Company newCompany = Company(
                      logo: 'https://logo.clearbit.com/vistaprint.com',
                      name: _nameController.text.trim(),
                      phoneNumber: _phoneController.text.trim(),
                      address: _addressController.text.trim(),
                    );

                    final isCreated = await CompanyService().createCompany(newCompany);
                    if (isCreated) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Company Added successfully')),
                      );
                      Navigator.pop(context, true);
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Failed to add company')),
                      );
                    }
                  } else {
                    Company updatedCompany = Company(
                      id: widget.company!.id,
                      logo: 'https://logo.clearbit.com/vistaprint.com',
                      name: _nameController.text.trim(),
                      phoneNumber: _phoneController.text.trim(),
                      address: _addressController.text.trim(),
                    );

                    final isUpdated = await CompanyService().updateCompany(updatedCompany);
                    if (isUpdated) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Company updated successfully')),
                      );
                      Navigator.pop(context, true);
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Failed to update company')),
                      );
                    }
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                ),
                child: Text(
                  widget.company == null ? "Submit" : "Update",
                  style: TextStyle(color: Colors.white, fontSize: 17),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
