// Create a new Excel document.
import 'dart:io';

import 'package:academy_manager/core/color_manager.dart';
import 'package:academy_manager/data/models/student_model.dart';
import 'package:open_filex/open_filex.dart';
import 'package:path_provider/path_provider.dart';
import 'package:syncfusion_flutter_xlsio/xlsio.dart';

import '../data/models/group_model.dart';

void createExcel(List<StudentModel> students, GroupModel group) async {
  final directory = await getApplicationDocumentsDirectory();
  final filePath = '${directory.path}/${group.name} - ${group.days}.xlsx';

  // Create a new Excel document.
  final Workbook workbook = new Workbook();

  //Accessing worksheet via index.
  final Worksheet sheet = workbook.worksheets[0];

  // كتابة قيمة في أول خلية
  sheet
      .getRangeByName('A1')
      .setText('${group.days} | ${group.startTime} | ${group.instructor}');

  // دمج من A1 إلى C1 (3 خلايا)
  sheet.getRangeByName('A1:G1').merge();
  //Defining a global style with all properties.
  Style globalStyle = workbook.styles.add('style');
  Style globalStyle1 = workbook.styles.add('style1');
  //set back color by hexa decimal.
  globalStyle.backColor = '#37D8E9';
  //set font name.
  globalStyle.fontName = 'Times New Roman';
  //set font size.
  globalStyle.fontSize = 14;
  //set font color by hexa decimal.
  globalStyle.fontColor = '#C67878';
  //set font italic.
  globalStyle.italic = true;
  //set font bold.
  globalStyle.bold = true;
  //set font underline.
  //   globalStyle.underline = true;
  //set wraper text.
  globalStyle.wrapText = true;
  //set indent value.
  globalStyle.indent = 1;
  //set horizontal alignment type.
  globalStyle.hAlign = HAlignType.left;
  //set vertical alignment type.
  globalStyle.vAlign = VAlignType.bottom;
  //set text rotation.
  globalStyle.rotation = 90;
  //set all border line style.
  globalStyle.borders.all.lineStyle = LineStyle.thin;
  //set border color by hexa decimal.
  globalStyle1.fontColor = '#000000';
  //   globalStyle.borders.all.color = '#9954CC';
  //set number format.
  globalStyle.numberFormat = '_(\$* #,##0_)';

  //Apply GlobalStyle to 'A1'.
  sheet.getRangeByName('A2').cellStyle = globalStyle;
  sheet.getRangeByName('B2').cellStyle = globalStyle;
  sheet.getRangeByName('C2').cellStyle = globalStyle;
  sheet.getRangeByName('D2').cellStyle = globalStyle;
  sheet.getRangeByName('E2').cellStyle = globalStyle;
  sheet.getRangeByName('F2').cellStyle = globalStyle;
  sheet.getRangeByName('G2').cellStyle = globalStyle;
  sheet.getRangeByName('A2').setText('Serial');
  sheet.getRangeByName('B2').setText('Name');
  sheet.getRangeByName('C2').setText('National ID');
  sheet.getRangeByName('D2').setText('Attendance');
  sheet.getRangeByName('E2').setText('Sessions');
  sheet.getRangeByName('F2').setText('Paid');
  sheet.getRangeByName('G2').setText('Balance');
  int i = 3;
  while ( i-3 < students.length ) {
    sheet.getRangeByName('A$i').cellStyle = globalStyle1;
    sheet.getRangeByName('B$i').cellStyle = globalStyle1;
    sheet.getRangeByName('C$i').cellStyle = globalStyle1;
    sheet.getRangeByName('D$i').cellStyle = globalStyle1;
    sheet.getRangeByName('E$i').cellStyle = globalStyle1;
    sheet.getRangeByName('F$i').cellStyle = globalStyle1;
    sheet.getRangeByName('G$i').cellStyle = globalStyle1;
    sheet.getRangeByName('A$i').setText('$i');
    sheet
        .getRangeByName('B$i')
        .setText(
          '${students[i-3].firstName} ${students[i-3].secondName} ${students[i-3].thirdName}',
        );
    sheet.getRangeByName('C$i').setText('${students[i-3].nationalId}');
    sheet.getRangeByName('D$i').setText('${students[i-3].attendanceCount}');
    sheet.getRangeByName('E$i').setText('${students[i-3].sessions}');
    sheet.getRangeByName('F$i').setText('${students[i-3].paid}');
    sheet.getRangeByName('G$i').setText('${students[i-3].price}');
    // print("this is i =$i  & i-3 = ${i-3}");
    i++;
  }
  i++;
  sheet.getRangeByName('A$i').cellStyle = globalStyle;
  sheet.getRangeByName('C$i').cellStyle = globalStyle;
  sheet.getRangeByName('A$i').setText('Total Paid');
  sheet
      .getRangeByName('B$i')
      .setText(
        '${students.fold(0.0, (prev, student) => (student.paid + prev))}',
      );
  sheet.getRangeByName('C$i').setText('Total Balance');
  sheet
      .getRangeByName('D$i')
      .setText(
        '${students.fold(0.0, (prev, student) => (student.price + prev))}',
      );


  // Save the document.
  final List<int> bytes = workbook.saveAsStream();
  File(filePath).writeAsBytes(bytes);
  //Dispose the workbook.
  print("file created");
  OpenFilex.open(filePath);
  // workbook.dispose();
}
