import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

class ArretDeTravailPdf {
  String name;
  String surname;
  String date;
  String age;
  String address;
  String durre;
  String durrePro;
  ArretDeTravailPdf(
      {required this.name,
      required this.surname,
      required this.age,
      required this.date,
      required this.durre,
      required this.durrePro,
      required this.address});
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
                                ])),
                      ]))),
          pw.SizedBox(height: 75),
          // pw.Container(
          //     width: 440, height: 2, color: const PdfColor.fromInt(0xFF1068E3)),

          pw.Container(
              margin: const pw.EdgeInsets.only(right: 40, left: 40),
              height: 30,
              decoration: pw.BoxDecoration(
                  borderRadius: pw.BorderRadius.circular(5),
                  border: pw.Border.all(
                    width: 1,
                    color: const PdfColor.fromInt(0xFF2C3E91),
                  )),
              width: 250,
              child: pw.Center(
                child: pw.Text("CERTIFICAT D'ARRET DE TRAVAIL",
                    style: const pw.TextStyle(
                        fontSize: 13,
                        color: PdfColor.fromInt(0xFF2C3E91),
                        fontWeight: pw.FontWeight.bold)),
              )),

          pw.SizedBox(height: 30),
          pw.Container(
              width: 420,
              height: 283,
              margin: const pw.EdgeInsets.only(right: 40, left: 40),
              child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                        "                  Je soussigné , Dr.FELLOUS Certifie que l'état de santé de M $name $surname âgé (e) de :$age ans",
                        style: const pw.TextStyle(
                            color: PdfColor.fromInt(0xFF2C3E91),
                            fontSize: 12,
                            lineSpacing: 10)),
                    pw.SizedBox(height: 10),
                    pw.Text("NECESSITE :",
                        style: const pw.TextStyle(
                          fontWeight: pw.FontWeight.bold,
                          color: PdfColor.fromInt(0xFF2C3E91),
                          fontSize: 12,
                        )),
                    pw.SizedBox(height: 10),
                    pw.Text("-Un arrêt de travail de :$durre",
                        style: const pw.TextStyle(
                          color: PdfColor.fromInt(0xFF2C3E91),
                          fontSize: 12,
                        )),
                    pw.SizedBox(height: 10),
                    pw.Text("-Une prolongation d'arrêt de travail de $durrePro",
                        style: const pw.TextStyle(
                            lineSpacing: 10,
                            fontSize: 12,
                            color: PdfColor.fromInt(0xFF2C3E91))),
                    pw.SizedBox(height: 10),
                    pw.Text("sauf complications.",
                        style: const pw.TextStyle(
                            lineSpacing: 10,
                            fontSize: 12,
                            color: PdfColor.fromInt(0xFF2C3E91))),
                    pw.SizedBox(height: 30),
                    pw.Row(
                        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                        children: [
                          pw.Text("",
                              style: const pw.TextStyle(
                                fontSize: 10,
                              )),
                          pw.Text("Le médecin",
                              style: const pw.TextStyle(
                                fontSize: 11,
                                fontWeight: pw.FontWeight.bold,
                                color: PdfColor.fromInt(0xFF2C3E91),
                              )),
                        ])
                  ])),
          pw.SizedBox(height: 5),
          // pw.Container(
          //     width: 420, height: 2, color: const PdfColor.fromInt(0xFF1068E3)),

          // child: pw.Row(
          //     mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          //     children: [
          //       pw.Container(
          //           width: 13, height: 13, child: pw.Image(phoneIcon)),
          //       pw.Text("07.91.17.63.00",
          //           style: const pw.TextStyle(fontSize: 8)),
          //       pw.Container(
          //           width: 13,
          //           height: 13,
          //           child: pw.Image(ringingPhoneIcon)),
          //       pw.Text("027.76.03.44",
          //           style: const pw.TextStyle(fontSize: 8)),
          //       pw.Container(
          //           width: 13, height: 13, child: pw.Image(locationIcon)),
          //       pw.Text("Sidi-Akkacha Ténes-Chlef",
          //           style: const pw.TextStyle(fontSize: 8)),
          //       pw.Container(
          //           width: 13, height: 13, child: pw.Image(emailIcon)),
          //       pw.Text("Fellous.ali16@gmail.com",
          //           style: const pw.TextStyle(fontSize: 8)),
          //     ])
        ]));
      },
    );
  }
}
