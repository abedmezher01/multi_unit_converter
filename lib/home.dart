import 'package:flutter/material.dart';

import 'unit.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int selectCategory = 1;
  String fromUnit = 'meter';
  String toUnit = 'kilometer';
  double result = 0;
  TextEditingController number = TextEditingController();
  List<String> weightUnits = ['kilogram', 'gram', 'pound'];
  List<String> lengthUnits = ['kilometer', 'meter', 'centimeter'];
  List<String> volumeUnits = ['liter', 'milliliter'];
  List<String> temperatureUnits = ['celsius', 'fahrenheit'];
  List<String> getUnits() {
    if (selectCategory == 1) {
      return lengthUnits;
    } else if (selectCategory == 2) {
      return weightUnits;
    } else if (selectCategory == 3) {
      return volumeUnits;
    } else {
      return temperatureUnits;
    }
  }

  @override
  Widget build(BuildContext context) {
    const Color bgDark = Color(0xFF141624);
    const Color fieldDark = Color(0xFF1C1F30);
    const Color cyanGlow = Color(0xFF36F1CD);
    const Color purpleGlow = Color(0xFF8B5CF6);
    return Scaffold(
      backgroundColor: bgDark,

      appBar: AppBar(
        backgroundColor: fieldDark,

        surfaceTintColor: Colors.transparent,
        title: Text('multi_unit_converter'),
        centerTitle: true,
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 14,
            children: [
              Text(
                'select category',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
              RadioListTile(
                activeColor: cyanGlow,
                tileColor: fieldDark,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                title: Text(
                  'length',
                  style: TextStyle(
                    color: selectCategory == 1 ? cyanGlow : Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                value: 1,
                groupValue: selectCategory,
                onChanged: (value) {
                  setState(() {
                    selectCategory = value!;
                    fromUnit = 'meter';
                    toUnit = 'kilometer';
                  });
                },
              ),
              RadioListTile(
                activeColor: cyanGlow,
                tileColor: fieldDark,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                title: Text(
                  'weight',
                  style: TextStyle(
                    color: selectCategory == 2 ? cyanGlow : Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                value: 2,
                groupValue: selectCategory,
                onChanged: (value) {
                  setState(() {
                    selectCategory = value!;
                    fromUnit = 'kilogram';
                    toUnit = 'gram';
                  });
                },
              ),
              RadioListTile(
                activeColor: cyanGlow,
                tileColor: fieldDark,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                title: Text(
                  'volume',
                  style: TextStyle(
                    color: selectCategory == 3 ? cyanGlow : Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                value: 3,
                groupValue: selectCategory,
                onChanged: (value) {
                  setState(() {
                    selectCategory = value!;
                    fromUnit = 'liter';
                    toUnit = 'milliliter';
                  });
                },
              ),
              RadioListTile(
                activeColor: cyanGlow,
                tileColor: fieldDark,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                title: Text(
                  'temperature',
                  style: TextStyle(
                    color: selectCategory == 4 ? cyanGlow : Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                value: 4,
                groupValue: selectCategory,
                onChanged: (value) {
                  setState(() {
                    selectCategory = value!;
                    fromUnit = 'celsius';
                    toUnit = 'fahrenheit';
                  });
                },
              ),
              Text(
                'convert from',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
              DropdownButton<String>(
                value: fromUnit,
                isExpanded: true,
                dropdownColor: fieldDark,
                iconEnabledColor: purpleGlow,
                underline: Container(height: 1.5, color: purpleGlow),
                style: TextStyle(color: Colors.white, fontSize: 15),

                items: getUnits().map((unit) {
                  return DropdownMenuItem(value: unit, child: Text(unit));
                }).toList(),
                onChanged: ((value) {
                  setState(() {
                    fromUnit = value!;
                  });
                }),
              ),
              Text(
                'convert to',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
              DropdownButton<String>(
                value: toUnit,

                isExpanded: true,
                dropdownColor: fieldDark,
                iconEnabledColor: purpleGlow,
                underline: Container(height: 1.5, color: purpleGlow),
                style: TextStyle(color: Colors.white, fontSize: 15),
                items: getUnits().map((unit) {
                  return DropdownMenuItem(value: unit, child: Text(unit));
                }).toList(),
                onChanged: ((value) {
                  setState(() {
                    toUnit = value!;
                  });
                }),
              ),
              Text(
                'enter value',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              TextField(
                controller: number,
                keyboardType: TextInputType.number,
                cursorColor: cyanGlow,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),

                decoration: InputDecoration(
                  hintText: 'enter number',
                  hintStyle: TextStyle(color: Colors.white38),
                  filled: true,
                  fillColor: fieldDark,
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                    borderSide: BorderSide(color: cyanGlow, width: 1.5),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                    borderSide: BorderSide(color: cyanGlow, width: 2),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
              ),
              Text(
                'Result',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                result.toString(),
                style: TextStyle(
                  color: cyanGlow,
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: fieldDark,
                  foregroundColor: Colors.white,
                  side: BorderSide(color: purpleGlow, width: 1.5),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 28, vertical: 14),
                ),
                onPressed: () {
                  number.clear();
                  setState(() {
                    result = 0;
                  });
                },
                child: Text(
                  'clear',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                ),
              ),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: cyanGlow,
                  foregroundColor: bgDark,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 28, vertical: 14),
                ),
                onPressed: () {
                  if (number.text.isEmpty) {
                    return;
                  }
                  double value = double.tryParse(number.text) ?? 0;
                  setState(() {
                    result = convertUnit(
                      value,
                      fromUnit,
                      toUnit,
                      selectCategory,
                    );
                  });
                },
                child: Text(
                  'get result',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
