import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

class GeneralCertificat {
  String name;
  String surname;
  String date;
  String age;
  String address;
  List medecins;
  GeneralCertificat(
      {required this.name,
      required this.surname,
      required this.age,
      required this.address,
      required this.date,
      required this.medecins});
  // Method to build the content of the PDF
  Future<pw.Page> buildPage() async {
    return pw.Page(
      margin: const pw.EdgeInsets.only(top: 15, bottom: 15, left: 0, right: 0),
      pageFormat: PdfPageFormat.a5,
      build: (pw.Context context) {
        return pw.Container(
            child: pw.Column(children: [
          pw.Center(
              child: pw.Container(
                  height: 117,
                  width: 380,
                  child: pw.Row(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                      children: [
                        pw.Column(
                            mainAxisAlignment:
                                pw.MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            children: [
                              pw.Text(
                                "Dr.Ali FELLOUS",
                                style: const pw.TextStyle(
                                    color: PdfColor.fromInt(0xFF2C3E91),
                                    fontSize: 15,
                                    fontWeight: pw.FontWeight.bold
                                    // FontWeight is non-nullable but acceptable
                                    ),
                              ),
                              pw.SizedBox(height: 3),
                              pw.Text(
                                "ALLERGOLOGUE",
                                style: const pw.TextStyle(
                                    color: PdfColor.fromInt(0xFF2C3E91),
                                    fontSize: 11,
                                    fontWeight: pw.FontWeight.bold
                                    // FontWeight is non-nullable but acceptable
                                    ),
                              ),
                              pw.Text(
                                "EFR. Test Cutané",
                                style: const pw.TextStyle(
                                  color: PdfColor.fromInt(0xFF2C3E91),
                                  fontSize: 11,
                                  // FontWeight is non-nullable but acceptable
                                ),
                              ),
                              pw.SizedBox(height: 3),
                              pw.Text(
                                "MEDECINE GENERALE",
                                style: const pw.TextStyle(
                                    fontSize: 11,
                                    fontWeight: pw.FontWeight.bold,
                                    // FontWeight is non-nullable but acceptable,
                                    color: PdfColor.fromInt(0xFF2C3E91)),
                              ),
                              pw.Text(
                                "ECG - MAPA",
                                style: const pw.TextStyle(
                                    fontSize: 11,
                                    color: PdfColor.fromInt(0xFF2C3E91)
                                    // FontWeight is non-nullable but acceptable
                                    ),
                              ),
                              pw.SizedBox(height: 3),
                              pw.Text("Sidi-Akkacha Ténes-Chlef",
                                  style: const pw.TextStyle(
                                      fontSize: 8,
                                      color: PdfColor.fromInt(0xFF2C3E91))),
                              pw.Text("Tél: 027.06.68.75",
                                  style: const pw.TextStyle(
                                      fontSize: 8,
                                      color: PdfColor.fromInt(0xFF2C3E91))),
                              pw.Text("Mobile: 07.91.17.63.00",
                                  style: const pw.TextStyle(
                                      fontSize: 8,
                                      color: PdfColor.fromInt(0xFF2C3E91))),
                              pw.Text("Fellous.ali16@gmail.com",
                                  style: const pw.TextStyle(
                                      fontSize: 8,
                                      color: PdfColor.fromInt(0xFF2C3E91))),
                            ]),
                        // pw.Container(
                        //     width: 61, height: 61, child: pw.Image(logoIcon)),
                        pw.Container(
                            padding: const pw.EdgeInsets.only(
                                left: 20, right: 20, top: 0),
                            child: pw.Column(
                                mainAxisAlignment:
                                    pw.MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: pw.CrossAxisAlignment.start,
                                children: [
                                  pw.Row(children: [
                                    pw.Text(
                                      "Sidi-Akkacha, le : ",
                                      style: const pw.TextStyle(
                                          fontSize: 10,
                                          color: PdfColor.fromInt(0xFF2C3E91)
                                          // FontWeight is non-nullable but acceptable
                                          ),
                                    ),
                                    pw.Container(
                                      child: pw.Text(
                                        date,
                                        style: const pw.TextStyle(
                                            fontSize: 10,
                                            color: PdfColor.fromInt(0xFF2C3E91)
                                            // FontWeight is non-nullable but acceptable
                                            ),
                                      ),
                                    ),
                                  ]),
                                  pw.SizedBox(height: 3),
                                  pw.Row(children: [
                                    pw.Text(
                                      "Nom : ",
                                      style: const pw.TextStyle(
                                          fontSize: 10,
                                          color: PdfColor.fromInt(0xFF2C3E91)
                                          // FontWeight is non-nullable but acceptable
                                          ),
                                    ),
                                    pw.Container(
                                      child: pw.Text(
                                        name,
                                        style: const pw.TextStyle(
                                            fontSize: 10,
                                            color: PdfColor.fromInt(0xFF2C3E91)
                                            // FontWeight is non-nullable but acceptable
                                            ),
                                      ),
                                    ),
                                  ]),
                                  pw.SizedBox(height: 3),
                                  pw.Row(children: [
                                    pw.Text(
                                      "Prénom : ",
                                      style: const pw.TextStyle(
                                          fontSize: 10,
                                          color: PdfColor.fromInt(0xFF2C3E91)
                                          // FontWeight is non-nullable but acceptable
                                          ),
                                    ),
                                    pw.Container(
                                      child: pw.Text(
                                        surname,
                                        style: const pw.TextStyle(
                                            fontSize: 10,
                                            color: PdfColor.fromInt(0xFF2C3E91)
                                            // FontWeight is non-nullable but acceptable
                                            ),
                                      ),
                                    ),
                                  ]),
                                  pw.SizedBox(height: 3),
                                  pw.Row(children: [
                                    pw.Text(
                                      "Age : ",
                                      style: const pw.TextStyle(
                                          fontSize: 10,
                                          color: PdfColor.fromInt(0xFF2C3E91)
                                          // FontWeight is non-nullable but acceptable
                                          ),
                                    ),
                                    pw.Container(
                                      child: pw.Text(
                                        age,
                                        style: const pw.TextStyle(
                                            fontSize: 10,
                                            color: PdfColor.fromInt(0xFF2C3E91)
                                            // FontWeight is non-nullable but acceptable
                                            ),
                                      ),
                                    ),
                                  ]),
                                  pw.SizedBox(height: 3),
                                  pw.Row(children: [
                                    pw.Text(
                                      "Adresse : ",
                                      style: const pw.TextStyle(
                                          fontSize: 10,
                                          color: PdfColor.fromInt(0xFF2C3E91)
                                          // FontWeight is non-nullable but acceptable
                                          ),
                                    ),
                                    pw.Container(
                                      child: pw.Text(
                                        address,
                                        style: const pw.TextStyle(
                                            fontSize: 10,
                                            color: PdfColor.fromInt(0xFF2C3E91)
                                            // FontWeight is non-nullable but acceptable
                                            ),
                                      ),
                                    ),
                                  ])
                                ])),
                      ]))),
          pw.SizedBox(height: 30),
          pw.Container(
              padding: const pw.EdgeInsets.only(left: 20, right: 20),
              width: 420,
              height: 343,
              child: pw.ListView.builder(
                  spacing: 10,
                  itemBuilder: (context, index) => pw.Row(
                          crossAxisAlignment: pw.CrossAxisAlignment.start,
                          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                          children: [
                            pw.Container(
                              width: 325,
                              child: pw.Column(
                                  crossAxisAlignment:
                                      pw.CrossAxisAlignment.start,
                                  children: [
                                    pw.Text(
                                        medecins[index]["name"]
                                            .toString()
                                            .toUpperCase(),
                                        style: const pw.TextStyle(
                                            fontSize: 10,
                                            color:
                                                PdfColor.fromInt(0xFF2C3E91))),
                                    pw.SizedBox(height: 5),
                                    pw.Text(medecins[index]["dosage"],
                                        style: const pw.TextStyle(
                                            fontSize: 10,
                                            color:
                                                PdfColor.fromInt(0xFF2C3E91)))
                                  ]),
                            ),
                            pw.Container(
                                child: pw.Text(medecins[index]["duree"],
                                    style: const pw.TextStyle(
                                        fontSize: 10,
                                        color: PdfColor.fromInt(0xFF2C3E91))))
                          ]),
                  itemCount: medecins.length)),
        ]));
      },
    );
  }
}
