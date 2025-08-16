import 'package:flutter/material.dart';
import 'package:parking/style/font%20style/fontstyle.dart';

import '../../../../style/color/color.dart';

class CarDetails extends StatelessWidget {
  const CarDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Car Details'),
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
                      DataCell(Text('C-1')),
                      DataCell(Text('TN72 AS  1234')),
                      DataCell(Text('Aadhi')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('2')),
                      DataCell(Text('C-2')),
                      DataCell(Text('TN72 AS  1234')),
                      DataCell(Text('Dev')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('3')),
                      DataCell(Text('C-3')),
                      DataCell(Text('TN72 AS  1234')),
                      DataCell(Text('Arun')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('4')),
                      DataCell(Text('C-4')),
                      DataCell(Text('TN72 AS  1234')),
                      DataCell(Text('Aadhi')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('5')),
                      DataCell(Text('C-5')),
                      DataCell(Text('TN72 AS  1234')),
                      DataCell(Text('Dev')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('6')),
                      DataCell(Text('C-6')),
                      DataCell(Text('TN72 AS  1234')),
                      DataCell(Text('Arun')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('7')),
                      DataCell(Text('C-7')),
                      DataCell(Text('TN72 AS  1234')),
                      DataCell(Text('Aadhi')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('8')),
                      DataCell(Text('C-8')),
                      DataCell(Text('TN72 AS  1234')),
                      DataCell(Text('Dev')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('9')),
                      DataCell(Text('C-9')),
                      DataCell(Text('TN72 AS  1234')),
                      DataCell(Text('Arun')),
                    ]),
                    DataRow(cells: [
                      DataCell(Text('10')),
                      DataCell(Text('C-10')),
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
