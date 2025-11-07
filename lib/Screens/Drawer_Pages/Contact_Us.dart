import 'package:flutter/material.dart';
import 'package:notice_board/constant/colors.dart';
import 'package:notice_board/widgets/drawer.dart';

class ContactUs extends StatelessWidget {
  const ContactUs({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: const Text(
          'Contact Us',
          style: TextStyle(color: Colors.white, fontSize: 16),
        ),
        leading: Builder(
          builder: (BuildContext context) {
            return IconButton(
              icon: const Icon(Icons.menu, color: Colors.white),
              onPressed: () => Scaffold.of(context).openDrawer(),
            );
          },
        ),
      ),
      drawer: const AppDrawer(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            buildSection('General', [
              contactInfo('Address:',
                  'Sabaragamuwa University of Sri Lanka, P.O. Box 02, Belihuloya, 70140, Sri Lanka.'),
              contactInfo('Telephone:', '+94-45-2280014 | +94-45-2280087'),
              contactInfo('Email:', 'info@sab.ac.lk'),
              contactInfo('Fax:', '+94-45-2280128'),
            ]),
            buildSection("Vice Chancellor's Office", [
              contactInfo('Telephone:', '+94-45-2280012'),
              contactInfo('Email:', 'vc@sab.ac.lk'),
              contactInfo('Fax:', '+94-45-2280128'),
            ]),
            buildSection('Faculty of Applied Sciences', [
              contactInfo('General Office:',
                  '+94-45-2280014 | Fax: +94-45-2280291 / +94-45-2280015'),
              contactInfo('Dean:', '+94-45-3454212 | dean@appsc.sab.ac.lk'),
              contactInfo('Head/ Department of Food Science & Technology:',
                  '+94-45-3454214 | fst@appsc.sab.ac.lk'),
              contactInfo('Head/ Department of Natural Resources:',
                  '+94-45-3454328 | nr@appsc.sab.ac.lk'),
              contactInfo('Head/ Department of Physical Sciences & Technology:',
                  '+94-45-3454527 | pst@appsc.sab.ac.lk'),
              contactInfo(
                  'Head/ Department of Sports Sciences & Physical Education:',
                  '+94-45-3609845 | sspe@appsc.sab.ac.lk'),
              contactInfo('Assistant Registrar/ Faculty of Applied Sciences:',
                  '+94-45-3454213 | ar@appsc.sab.ac.lk'),
            ]),
          ],
        ),
      ),
    );
  }

  Widget contactInfo(String title, String info) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 150, // Fixed width for title alignment
            child: Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: Text(
              info,
              textAlign: TextAlign.left,
            ),
          ),
        ],
      ),
    );
  }

  Widget buildSection(String title, List<Widget> details) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Divider(thickness: 1),
        Text(
          title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 6),
        Column(children: details),
        const SizedBox(height: 10),
      ],
    );
  }
}
