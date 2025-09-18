import 'package:flutter/material.dart';

class Patient extends StatelessWidget {
  const Patient({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      {
        'name': "Akhilesh",
        'age': 27,
        'gender': "Male",
        'hospital name': 'General Hospital Ernakulam',
        'treatment methods':
            'Oxygen Therapy,Antibiotics,Wound Care,Medical Oxygen'
      },
      {
        'name': "Amish",
        'age': 28,
        'gender': "Male",
        'hospital name': 'Daya General Hospital, Thrissur',
        'treatment methods':
            "Corticosteroids,Antibiotics,Wound Care,Pain Management"
      },
      {
        'name': "Amith",
        'age': 21,
        'gender': "Male",
        'hospital name': "General Hospital Irinjalakuda",
        'treatment methods':
            "Monoclonal Antibody Therapy,Antibiotics,Wound Care,Sedation Management in ICU"
      },
      {
        'name': "Adithya",
        'age': 20,
        'gender': "Male",
        'hospital name': "Government General Hospital, Irinjalakuda",
        'treatment methods':
            "IL-6 Receptor Blockers,Antibiotics,Wound Care,Dialysis"
      },
      {
        "name": "Aashrav",
        "age": 19,
        "gender": "Male",
        "hostital name": "T.D. Medical College, Alappuzha",
        "treatment methods": "Antibiotics,Immunotherapy,Wound Care,"
      },
      {
        "name": "Anandhan",
        "age": 18,
        "gender": "Male",
        "hostital name":
            "Government Medical College, Kozhikode (Calicut Medical College)",
        "treatment methods":
            "Antiviral Drugs,Antibiotics,Wound Care,Blood Transfusions"
      },
      {
        "name": "Anbu",
        "age": 19,
        "gender": "Male",
        "hostital name": "Regional Cancer Center, Thiruvananthapuram",
        "treatment methods":
            "Pain Management,Antibiotics,Wound Care,Nutritional Support:"
      },
      {
        "id": 8,
        "name": "Aman",
        "age": 22,
        "gender": "Male",
        "hostital name": "Government General Hospital Mundakayam",
        "treatment methods":
            "Fluid Replacement,Antibiotics,Wound Care,Cardiovascular Interventions"
      },
      {
        "name": "Aanvin",
        "age": 23,
        "gender": "Male",
        "hostital name": "Government Medical College, Thiruvananthapuram",
        "treatment methods":
            "Surgery,Antibiotics,Wound Care,Respiratory Support"
      },
      {
        "name": "Aiden",
        "age": 24,
        "gender": "Male",
        "hostital name": "Government Medical Colleges, Manjeri",
        "treatment methods":
            "Immunosuppressants,Antibiotics,Wound Care,Psychiatric Treatment"
      },
    ];

    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text("Patients"),
        ),
        body: ListView.builder(
          itemCount: items.length,
          itemBuilder: (context, index) {
            final item = items[index];

            return Container(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Name: ${item['name'] as String}',
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    'Age: ${item['age']}',
                  ),
                  Text(
                    'Gender: ${item['gender'] as String}',
                  ),
                  if (item['hospital name'] != null)
                    Text('Hospital: ${item['hospital name'] as String}'),
                  Text(
                      'Treatment Methods: ${item['treatment methods'] as String}'),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
