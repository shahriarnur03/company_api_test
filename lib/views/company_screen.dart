import 'package:company_api_test/models/company.dart';
import 'package:company_api_test/services/company_service.dart';
import 'package:company_api_test/views/create_company.dart';
import 'package:flutter/material.dart';

class CompanyScreen extends StatefulWidget {
  const CompanyScreen({super.key});

  @override
  State<CompanyScreen> createState() => _CompanyScreenState();
}

class _CompanyScreenState extends State<CompanyScreen> {
  List<Company> companies = [];
  final companyService = CompanyService();

  @override
  void initState() {
    super.initState();
    getAllCompany();
  }

  Future<void> getAllCompany() async {
    final response = await companyService.getAllCompany();
    setState(() {
      companies = response;
    });
  }

  // Function to handle edit action
  void _editCompany(Company company) {
    // Implement your edit functionality here
    print('Edit company: ${company.name}');
  }

  // Function to handle delete action
  void _deleteCompany(Company company) {
    // Implement your delete functionality here
    print('Delete company: ${company.name}');
    // Show confirmation dialog before deleting
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Delete Company'),
          content: Text('Are you sure you want to delete ${company.name}?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                // Implement actual deletion logic here
                setState(() {
                  companies.remove(company);
                });
                Navigator.of(context).pop();
              },
              child: Text('Delete', style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Company",
          style: TextStyle(
            color: Colors.white,
            letterSpacing: 1.5,
            fontSize: 25,
          ),
        ),
        backgroundColor: Colors.blueAccent,
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add, color: Colors.black,),
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => CreateCompany()));
        },
      ),
      body: ListView.builder(
        itemCount: companies.length,
        itemBuilder: (context, index) {
          final company = companies[index];
          final logo = company.logo;
          final name = company.name;
          final phoneNumber = company.phoneNumber;
          final address = company.address;

          return Container(
            padding: const EdgeInsets.all(15),

            margin: EdgeInsets.symmetric(vertical: 7, horizontal: 10),
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 189, 213, 255),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                // Company logo and info
                Expanded(
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(100),
                        child: Image.network(
                          logo,
                          width: 50,
                          height: 50,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Icon(Icons.business, size: 50);
                          },
                        ),
                      ),
                      SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              name,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                            SizedBox(height: 4),
                            Text(phoneNumber, style: TextStyle(fontSize: 14)),
                            SizedBox(height: 4),
                            Text(
                              address,
                              style: TextStyle(fontSize: 12),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                // Edit and Delete buttons
                Row(
                  children: [
                    IconButton(
                      icon: Icon(Icons.edit, color: Colors.blue),
                      onPressed: () => _editCompany(company),
                    ),
                    IconButton(
                      icon: Icon(Icons.delete, color: Colors.red),
                      onPressed: () => _deleteCompany(company),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
