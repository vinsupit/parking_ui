import 'package:flutter/material.dart';
import 'package:parking/style/font%20style/fontstyle.dart';

import '../../../../style/color/color.dart';

class AutoDetails extends StatelessWidget {
  const AutoDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Auto Details'),
        centerTitle: true,
        titleTextStyle: ParkingStyle.headingMedium(color: Colors.white, fntweight: FontWeight.bold),
        leading: IconButton(
            onPressed: () { Navigator.pushNamed(context, '/vehiclescount');},
            icon: Icon(
              Icons.arrow_back,
              color: Colors.white,
              size: 30,
            )),
        backgroundColor: ParkingColors.primary,
      ),
      body: Column(
        children: [
          SizedBox(
            height: 20,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                  dataRowColor: MaterialStateProperty.all(ParkingColors.primary.withOpacity(0.2)),
                  headingTextStyle: ParkingStyle.headingMedium(color: Colors.white, fntweight: FontWeight.bold),
                  dataTextStyle: ParkingStyle.titleLarge(color: Colors.black, fntweight: FontWeight.w600),
                  headingRowColor: MaterialStateProperty.all(ParkingColors.primary),
                  border: TableBorder.all(color: ParkingColors.primary),
                  columns: [
                    DataColumn(label: Text('SNo')),
                    DataColumn(label: Text('Token No')),
                    DataColumn(label: Text('Vehicle No')),
                    DataColumn(label: Text('Customer Name')),
                  ],
                  rows: [
                    DataRow(cells: [
                      DataCell(Text('1')),
                      DataCell(Text('A-1')),
                      DataCell(Text('TN72 AS  1234')),
                      DataCell(Text('Aadhi')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('2')),
                      DataCell(Text('A-2')),
                      DataCell(Text('TN72 AS  1234')),
                      DataCell(Text('Dev')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('3')),
                      DataCell(Text('A-3')),
                      DataCell(Text('TN72 AS  1234')),
                      DataCell(Text('Arun')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('4')),
                      DataCell(Text('A-4')),
                      DataCell(Text('TN72 AS  1234')),
                      DataCell(Text('Aadhi')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('5')),
                      DataCell(Text('A-5')),
                      DataCell(Text('TN72 AS  1234')),
                      DataCell(Text('Dev')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('6')),
                      DataCell(Text('A-6')),
                      DataCell(Text('TN72 AS  1234')),
                      DataCell(Text('Arun')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('7')),
                      DataCell(Text('A-7')),
                      DataCell(Text('TN72 AS  1234')),
                      DataCell(Text('Aadhi')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('8')),
                      DataCell(Text('A-8')),
                      DataCell(Text('TN72 AS  1234')),
                      DataCell(Text('Dev')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('9')),
                      DataCell(Text('A-9')),
                      DataCell(Text('TN72 AS  1234')),
                      DataCell(Text('Arun')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('10')),
                      DataCell(Text('A-10')),
                      DataCell(Text('TN72 AS  1234')),
                      DataCell(Text('Arun')),
                    ]),
                  ]),
            ),
          )
        ],
      ),
    );
  }
}
