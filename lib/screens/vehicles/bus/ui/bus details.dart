import 'package:flutter/material.dart';
import 'package:parking/style/font%20style/fontstyle.dart';

import '../../../../style/color/color.dart';

class BusDetails extends StatelessWidget {
  const BusDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('Bus Details'),
        centerTitle: true,
        titleTextStyle: ParkingStyle.headingMedium(color: Colors.white, fntweight: FontWeight.bold),
        leading: IconButton(
            onPressed: () { Navigator.pushNamed(context, '/vehiclescount');},
            icon: Icon(
              Icons.arrow_back,
              color: Colors.white,
              size: 30,
            )),
        backgroundColor: ParkingColors.violet,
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
                  dataRowColor: MaterialStateProperty.all(Colors.white),
                  headingTextStyle: ParkingStyle.headingMedium(color: Colors.white, fntweight: FontWeight.bold),
                  dataTextStyle: ParkingStyle.titleLarge(color: Colors.black, fntweight: FontWeight.w600),
                  headingRowColor: MaterialStateProperty.all(ParkingColors.violet),
                  border: TableBorder.all(color: ParkingColors.violet.withOpacity(0.3)),
                  //border: TableBorder.all(color: Colors.black),
                  columns: [
                    DataColumn(label: Text('SNo')),
                    DataColumn(label: Text('Token No')),
                    DataColumn(label: Text('Vehicle No')),
                    DataColumn(label: Text('Customer Name')),
                  ],
                  rows: [
                    DataRow(cells: [
                      DataCell(Text('1')),
                      DataCell(Text('BU-1')),
                      DataCell(Text('TN72 AS  1234')),
                      DataCell(Text('Aadhi')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('2')),
                      DataCell(Text('BU-2')),
                      DataCell(Text('TN72 AS  1234')),
                      DataCell(Text('Dev')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('3')),
                      DataCell(Text('BU-3')),
                      DataCell(Text('TN72 AS  1234')),
                      DataCell(Text('Arun')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('4')),
                      DataCell(Text('BU-4')),
                      DataCell(Text('TN72 AS  1234')),
                      DataCell(Text('Aadhi')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('5')),
                      DataCell(Text('BU-5')),
                      DataCell(Text('TN72 AS  1234')),
                      DataCell(Text('Dev')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('6')),
                      DataCell(Text('BU-6')),
                      DataCell(Text('TN72 AS  1234')),
                      DataCell(Text('Arun')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('7')),
                      DataCell(Text('BU-7')),
                      DataCell(Text('TN72 AS  1234')),
                      DataCell(Text('Aadhi')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('8')),
                      DataCell(Text('BU-8')),
                      DataCell(Text('TN72 AS  1234')),
                      DataCell(Text('Dev')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('9')),
                      DataCell(Text('BU-9')),
                      DataCell(Text('TN72 AS  1234')),
                      DataCell(Text('Arun')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('10')),
                      DataCell(Text('BU-10')),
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
