import 'package:flutter/services.dart' show rootBundle;
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

class RequestCertificat {
  String name;
  String surname;
  String date;
  String age;
  String address;
  String text;
  RequestCertificat(
      {required this.name,
      required this.surname,
      required this.age,
      required this.address,
      required this.date,
      required this.text});
  // Method to build the content of the PDF
  Future<pw.Page> buildPage() async {
    final phoneIcon = pw.MemoryImage(
      (await rootBundle.load("assets/icons/Phone.png")).buffer.asUint8List(),
    );
    final ringingPhoneIcon = pw.MemoryImage(
      (await rootBundle.load("assets/icons/Ringing Phone.png"))
          .buffer
          .asUint8List(),
    );
    final locationIcon = pw.MemoryImage(
      (await rootBundle.load("assets/icons/Location.png")).buffer.asUint8List(),
    );
    final emailIcon = pw.MemoryImage(
      (await rootBundle.load("assets/icons/Email.png")).buffer.asUint8List(),
    );
    final logoIcon = pw.MemoryImage(
      (await rootBundle.load("assets/logo/ordonnance.png"))
          .buffer
          .asUint8List(),
    );
    return pw.Page(
      margin: const pw.EdgeInsets.only(top: 15, bottom: 15, left: 0, right: 0),
      pageFormat: PdfPageFormat.a5,
      build: (pw.Context context) {
        return pw.Container(
            child: pw.Column(children: [
          pw.Center(
              child: pw.Container(
                  width: 380,
                  child: pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                      children: [
                        pw.Column(
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            children: [
                              pw.Text(
                                "Dr.Ali FELLOUS",
                                style: pw.TextStyle(
                                    color: PdfColor.fromHex("1068E3"),
                                    fontSize: 15,
                                    fontWeight: pw.FontWeight.bold
                                    // FontWeight is non-nullable but acceptable
                                    ),
                              ),
                              pw.SizedBox(height: 3),
                              pw.Row(
                                  crossAxisAlignment:
                                      pw.CrossAxisAlignment.center,
                                  children: [
                                    pw.Text(
                                      "ALLERGOLOGUE | ",
                                      style:const pw.TextStyle(
                                          fontSize: 11,
                                          fontWeight: pw.FontWeight.bold
                                          // FontWeight is non-nullable but acceptable
                                          ),
                                    ),
                                    pw.Text(
                                      "EFR. Test Cutané",
                                      style: const pw.TextStyle(
                                        fontSize: 11,
                                        // FontWeight is non-nullable but acceptable
                                      ),
                                    ),
                                  ]),
                              pw.SizedBox(height: 3),
                              pw.Row(
                                  crossAxisAlignment:
                                      pw.CrossAxisAlignment.center,
                                  children: [
                                    pw.Text(
                                      "MEDECINE GENERALE | ",
                                      style:const pw.TextStyle(
                                          fontSize: 11,
                                          fontWeight: pw.FontWeight.bold
                                          // FontWeight is non-nullable but acceptable
                                          ),
                                    ),
                                    pw.Text(
                                      "ECG - MAPA",
                                      style: const pw.TextStyle(
                                        fontSize: 11,
                                        // FontWeight is non-nullable but acceptable
                                      ),
                                    ),
                                  ]),
                            ]),
                        pw.Container(
                            width: 61, height: 61, child: pw.Image(logoIcon)),
                      ]))),
          pw.SizedBox(height: 10),
          pw.Container(
              width: 420, height: 2, color: const PdfColor.fromInt(0xFF1068E3)),
          pw.SizedBox(height: 15),
          pw.Container(
            padding: const pw.EdgeInsets.only(left: 20, right: 20),
            child: pw.Row(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Container(
                    width: 250,
                    child: pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          pw.Row(children: [
                            pw.Text(
                              "Nom : ",
                              style: const pw.TextStyle(
                                fontSize: 9,
                                // FontWeight is non-nullable but acceptable
                              ),
                            ),
                            pw.Container(
                              width: 200,
                              child: pw.Text(
                                name,
                                style: const pw.TextStyle(
                                  fontSize: 9,
                                  // FontWeight is non-nullable but acceptable
                                ),
                              ),
                            ),
                          ]),
                          pw.SizedBox(height: 10),
                          pw.Row(children: [
                            pw.Text(
                              "Prénom : ",
                              style: const pw.TextStyle(
                                fontSize: 9,
                                // FontWeight is non-nullable but acceptable
                              ),
                            ),
                            pw.Container(
                              width: 175,
                              child: pw.Text(
                                surname,
                                style: const pw.TextStyle(
                                  fontSize: 9,
                                  // FontWeight is non-nullable but acceptable
                                ),
                              ),
                            ),
                          ]),
                          pw.SizedBox(height: 10),
                          pw.Row(children: [
                            pw.Text(
                              "Age : ",
                              style: const pw.TextStyle(
                                fontSize: 9,
                                // FontWeight is non-nullable but acceptable
                              ),
                            ),
                            pw.Container(
                              width: 125,
                              child: pw.Text(
                                "$age ans",
                                style: const pw.TextStyle(
                                  fontSize: 9,
                                  // FontWeight is non-nullable but acceptable
                                ),
                              ),
                            ),
                          ]),
                          pw.SizedBox(height: 10),
                          pw.Row(children: [
                            pw.Text(
                              "Addresse : ",
                              style: const pw.TextStyle(
                                fontSize: 9,
                                // FontWeight is non-nullable but acceptable
                              ),
                            ),
                            pw.Container(
                              width: 175,
                              child: pw.Text(
                                address,
                                style: const pw.TextStyle(
                                  fontSize: 9,
                                  // FontWeight is non-nullable but acceptable
                                ),
                              ),
                            ),
                          ])
                        ]),
                  ),
                  pw.Row(children: [
                    pw.Text(
                      "Sidi-Akkacha, le : ",
                      style: const pw.TextStyle(
                        fontSize: 9,
                        // FontWeight is non-nullable but acceptable
                      ),
                    ),
                    pw.Container(
                      width: 110,
                      child: pw.Text(
                        date,
                        style: const pw.TextStyle(
                          fontSize: 9,
                          // FontWeight is non-nullable but acceptable
                        ),
                      ),
                    ),
                  ]),
                ]),
          ),
          pw.SizedBox(height: 50),
          pw.Text("PRISE EN CHARGE",
              style:const pw.TextStyle(
                  fontWeight: pw.FontWeight.bold,
                  fontSize: 13,
                  color:  PdfColor.fromInt(0XFF0A133E))),
          pw.SizedBox(height: 30),
          pw.Container(
              width: 420,
              height: 283,
              margin: const pw.EdgeInsets.only(right: 40, left: 40),
              child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.SizedBox(
                        child: pw.Text("Chère Confrère ",
                            style: const pw.TextStyle(
                                fontSize: 10, lineSpacing: 10))),
                    pw.SizedBox(height: 10),
                    pw.SizedBox(
                        child: pw.Text(
                            "Permettez moi de vous confier le (la) sus nommé (e) qui presente $text Pour une prise en charge .",
                            style: const pw.TextStyle(
                                fontSize: 10, lineSpacing: 10))),
                    pw.SizedBox(height: 20),
                    pw.Row(
                        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                        children: [
                          pw.Text("Merci",
                              style: const pw.TextStyle(
                                fontSize: 10,
                              )),
                          pw.Text("Confraternellement",
                              style: const pw.TextStyle(fontSize: 10)),
                        ])
                  ])),
          pw.Container(
              width: 420, height: 2, color: const PdfColor.fromInt(0xFF1068E3)),
          pw.Container(
              padding: const pw.EdgeInsets.only(
                  top: 15, bottom: 0, left: 20, right: 20),
              width: 420,
              height: 25,
              child: pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    pw.Container(
                        width: 13, height: 13, child: pw.Image(phoneIcon)),
                    pw.Text("07.91.17.63.00",
                        style: const pw.TextStyle(fontSize: 8)),
                    pw.Container(
                        width: 13,
                        height: 13,
                        child: pw.Image(ringingPhoneIcon)),
                    pw.Text("027.76.03.44",
                        style: const pw.TextStyle(fontSize: 8)),
                    pw.Container(
                        width: 13, height: 13, child: pw.Image(locationIcon)),
                    pw.Text("Sidi-Akkacha Ténes-Chlef",
                        style: const pw.TextStyle(fontSize: 8)),
                    pw.Container(
                        width: 13, height: 13, child: pw.Image(emailIcon)),
                    pw.Text("Fellous.ali16@gmail.com",
                        style: const pw.TextStyle(fontSize: 8)),
                  ])),
        ]));
      },
    );
  }
}
