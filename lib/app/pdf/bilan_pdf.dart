import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

class BilanPdf {
  String name;
  String surname;
  String date;
  String age;
  String others;
  List choises;
  BilanPdf(
      {required this.name,
      required this.surname,
      required this.age,
      required this.date,
      required this.choises,
      required this.others});
  pw.Page buildPage() {
    return pw.Page(
      margin: const pw.EdgeInsets.only(top: 30, bottom: 15, left: 0, right: 0),
      pageFormat: PdfPageFormat.a5,
      build: (pw.Context context) {
        return pw.Container(
            child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
              pw.Container(
                  margin: const pw.EdgeInsets.only(left: 20, right: 20),
                  width: 420,
                  height: 35,
                  decoration: pw.BoxDecoration(
                    borderRadius: pw.BorderRadius.circular(10),
                    color: const PdfColor.fromInt(0XFF0A133E),
                  ),
                  child: pw.Center(
                      child: pw.Text("BILAN BIOLOGIQUE",
                          style: pw.TextStyle(
                              letterSpacing: 2,
                              color: const PdfColor.fromInt(0xFFFFFF),
                              fontSize: 14,
                              fontWeight: pw.FontWeight.bold)))),
              pw.SizedBox(height: 20),
              pw.Center(
                  child: pw.Container(
                      width: 380,
                      child: pw.Row(
                          mainAxisAlignment: pw.MainAxisAlignment.center,
                          children: [
                            pw.Container(
                                width: 180,
                                height: 75,
                                decoration: pw.BoxDecoration(
                                    border: pw.Border.all(
                                        color:
                                            const PdfColor.fromInt(0XFF0A133E)),
                                    borderRadius: pw.BorderRadius.circular(10)),
                                child: pw.Column(
                                    mainAxisAlignment:
                                        pw.MainAxisAlignment.center,
                                    children: [
                                      pw.Container(
                                          width: 150,
                                          child: pw.Text("Le $date",
                                              style: const pw.TextStyle(
                                                  fontSize: 8))),
                                      pw.SizedBox(height: 10),
                                      pw.Container(
                                          width: 150,
                                          child: pw.Text("M.Mme $name $surname",
                                              style: const pw.TextStyle(
                                                  fontSize: 8))),
                                      pw.SizedBox(height: 10),
                                      pw.Container(
                                          width: 150,
                                          child: pw.Text("Age $age ans",
                                              style: const pw.TextStyle(
                                                  fontSize: 8)))
                                    ])),
                            pw.SizedBox(width: 20),
                            pw.Container(
                                width: 180,
                                height: 75,
                                decoration: pw.BoxDecoration(
                                    border: pw.Border.all(
                                        color:
                                            const PdfColor.fromInt(0XFF0A133E)),
                                    borderRadius:
                                        pw.BorderRadius.circular(10))),
                          ]))),
              pw.SizedBox(height: 20),
              pw.Container(
                  width: 75,
                  height: 20,
                  margin: const pw.EdgeInsets.only(left: 20),
                  decoration: pw.BoxDecoration(
                      color: const PdfColor.fromInt(0XFF0A133E),
                      borderRadius: pw.BorderRadius.circular(5)),
                  child: pw.Center(
                      child: pw.Text("Prière de faire",
                          style: const pw.TextStyle(
                              fontSize: 9,
                              color: PdfColor.fromInt(0xFFFFFF))))),
              pw.SizedBox(height: 20),
              pw.Container(
                  margin: const pw.EdgeInsets.only(left: 20, right: 20),
                  width: 420,
                  height: 300,
                  child: pw.GridView(
                      crossAxisCount: 2,
                      childAspectRatio: 200,
                      children: [
                        pw.Row(children: [
                          pw.Container(
                              width: 150,
                              child: pw.Text("NFS",
                                  style: const pw.TextStyle(fontSize: 8))),
                          choises[0] == false
                              ? pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                )
                              : pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                  child: pw.Icon(const pw.IconData(0xe876))),
                        ]),
                        pw.Row(children: [
                          pw.Container(
                              width: 150,
                              child: pw.Text("Groupage Sanguin",
                                  style: const pw.TextStyle(fontSize: 8))),
                          choises[1] == false
                              ? pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                )
                              : pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                  child: pw.Icon(const pw.IconData(0xe876))),
                        ]),
                        pw.Row(children: [
                          pw.Container(
                              width: 150,
                              child: pw.Text("INR",
                                  style: const pw.TextStyle(fontSize: 8))),
                          choises[2] == false
                              ? pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                )
                              : pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                  child: pw.Icon(const pw.IconData(0xe876))),
                        ]),
                        pw.Row(children: [
                          pw.Container(
                              width: 150,
                              child: pw.Text("TP-TCK",
                                  style: const pw.TextStyle(fontSize: 8))),
                          choises[3] == false
                              ? pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                )
                              : pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                  child: pw.Icon(const pw.IconData(0xe876))),
                        ]),
                        pw.Row(children: [
                          pw.Container(
                              width: 150,
                              child: pw.Text("Taux de fibrinogène",
                                  style: const pw.TextStyle(fontSize: 8))),
                          choises[4] == false
                              ? pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                )
                              : pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                  child: pw.Icon(const pw.IconData(0xe876))),
                        ]),
                        pw.Row(children: [
                          pw.Container(
                              width: 150,
                              child: pw.Text("VS",
                                  style: const pw.TextStyle(fontSize: 8))),
                          choises[5] == false
                              ? pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                )
                              : pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                  child: pw.Icon(const pw.IconData(0xe876))),
                        ]),
                        pw.Row(children: [
                          pw.Container(
                              width: 150,
                              child: pw.Text("Glycémie à jeun",
                                  style: const pw.TextStyle(fontSize: 8))),
                          choises[6] == false
                              ? pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                )
                              : pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                  child: pw.Icon(const pw.IconData(0xe876))),
                        ]),
                        pw.Row(children: [
                          pw.Container(
                              width: 150,
                              child: pw.Text("Glycémie post-prondiale",
                                  style: const pw.TextStyle(fontSize: 8))),
                          choises[7] == false
                              ? pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                )
                              : pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                  child: pw.Icon(const pw.IconData(0xe876))),
                        ]),
                        pw.Row(children: [
                          pw.Container(
                              width: 150,
                              child: pw.Text("HbA",
                                  style: const pw.TextStyle(fontSize: 8))),
                          choises[8] == false
                              ? pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                )
                              : pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                  child: pw.Icon(const pw.IconData(0xe876))),
                        ]),
                        pw.Row(children: [
                          pw.Container(
                              width: 150,
                              child: pw.Text("Cholestérol total",
                                  style: const pw.TextStyle(fontSize: 8))),
                          choises[9] == false
                              ? pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                )
                              : pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                  child: pw.Icon(const pw.IconData(0xe876))),
                        ]),
                        pw.Row(children: [
                          pw.Container(
                              width: 150,
                              child: pw.Text("HDLc",
                                  style: const pw.TextStyle(fontSize: 8))),
                          choises[10] == false
                              ? pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                )
                              : pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                  child: pw.Icon(const pw.IconData(0xe876))),
                        ]),
                        pw.Row(children: [
                          pw.Container(
                              width: 150,
                              child: pw.Text("LDLc",
                                  style: const pw.TextStyle(fontSize: 8))),
                          choises[11] == false
                              ? pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                )
                              : pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                  child: pw.Icon(const pw.IconData(0xe876))),
                        ]),
                        pw.Row(children: [
                          pw.Container(
                              width: 150,
                              child: pw.Text("Triglycérides",
                                  style: const pw.TextStyle(fontSize: 8))),
                          choises[12] == false
                              ? pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                )
                              : pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                  child: pw.Icon(const pw.IconData(0xe876))),
                        ]),
                        pw.Row(children: [
                          pw.Container(
                              width: 150,
                              child: pw.Text("ASALT-ALAT",
                                  style: const pw.TextStyle(fontSize: 8))),
                          choises[13] == false
                              ? pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                )
                              : pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                  child: pw.Icon(const pw.IconData(0xe876))),
                        ]),
                        pw.Row(children: [
                          pw.Container(
                              width: 150,
                              child: pw.Text("Phosphatases alcaline",
                                  style: const pw.TextStyle(fontSize: 8))),
                          choises[14] == false
                              ? pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                )
                              : pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                  child: pw.Icon(const pw.IconData(0xe876)))
                        ]),
                        pw.Row(children: [
                          pw.Container(
                              width: 150,
                              child: pw.Text("GAMMA GT",
                                  style: const pw.TextStyle(fontSize: 8))),
                          choises[15] == false
                              ? pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                )
                              : pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                  child: pw.Icon(const pw.IconData(0xe876)))
                        ]),
                        pw.Row(children: [
                          pw.Container(
                              width: 150,
                              child: pw.Text("Bilirubine totale",
                                  style: const pw.TextStyle(fontSize: 8))),
                          choises[16] == false
                              ? pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                )
                              : pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                  child: pw.Icon(const pw.IconData(0xe876))),
                        ]),
                        pw.Row(children: [
                          pw.Container(
                              width: 150,
                              child: pw.Text("Bilirubine directe",
                                  style: const pw.TextStyle(fontSize: 8))),
                          choises[17] == false
                              ? pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                )
                              : pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                  child: pw.Icon(const pw.IconData(0xe876))),
                        ]),
                        pw.Row(children: [
                          pw.Container(
                              width: 150,
                              child: pw.Text("Bilirubine indirecte",
                                  style: const pw.TextStyle(fontSize: 8))),
                          choises[18] == false
                              ? pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                )
                              : pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                  child: pw.Icon(const pw.IconData(0xe876))),
                        ]),
                        pw.Row(children: [
                          pw.Container(
                              width: 150,
                              child: pw.Text("Fer sérique",
                                  style: const pw.TextStyle(fontSize: 8))),
                          choises[19] == false
                              ? pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                )
                              : pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                  child: pw.Icon(const pw.IconData(0xe876))),
                        ]),
                        pw.Row(children: [
                          pw.Container(
                              width: 150,
                              child: pw.Text("Férittinémie",
                                  style: const pw.TextStyle(fontSize: 8))),
                          choises[20] == false
                              ? pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                )
                              : pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                  child: pw.Icon(const pw.IconData(0xe876))),
                        ]),
                        pw.Row(children: [
                          pw.Container(
                              width: 150,
                              child: pw.Text("Calcémie",
                                  style: const pw.TextStyle(fontSize: 8))),
                          choises[21] == false
                              ? pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                )
                              : pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                  child: pw.Icon(const pw.IconData(0xe876))),
                        ]),
                        pw.Row(children: [
                          pw.Container(
                              width: 150,
                              child: pw.Text("Phosphorémie",
                                  style: const pw.TextStyle(fontSize: 8))),
                          choises[22] == false
                              ? pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                )
                              : pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                  child: pw.Icon(const pw.IconData(0xe876))),
                        ]),
                        pw.Row(children: [
                          pw.Container(
                              width: 150,
                              child: pw.Text("Magnésium sérique",
                                  style: const pw.TextStyle(fontSize: 8))),
                          choises[23] == false
                              ? pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                )
                              : pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                  child: pw.Icon(const pw.IconData(0xe876))),
                        ]),
                        pw.Row(children: [
                          pw.Container(
                              width: 150,
                              child: pw.Text("Vitamine D",
                                  style: const pw.TextStyle(fontSize: 8))),
                          choises[24] == false
                              ? pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                )
                              : pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                  child: pw.Icon(const pw.IconData(0xe876))),
                        ]),
                        pw.Row(children: [
                          pw.Container(
                              width: 150,
                              child: pw.Text("Vitamine B12",
                                  style: const pw.TextStyle(fontSize: 8))),
                          choises[25] == false
                              ? pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                )
                              : pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                  child: pw.Icon(const pw.IconData(0xe876))),
                        ]),
                        pw.Row(children: [
                          pw.Container(
                              width: 150,
                              child: pw.Text("Vitamine B9",
                                  style: const pw.TextStyle(fontSize: 8))),
                          choises[26] == false
                              ? pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                )
                              : pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                  child: pw.Icon(const pw.IconData(0xe876))),
                        ]),
                        pw.Row(children: [
                          pw.Container(
                              width: 150,
                              child: pw.Text("Créatine phosphokinase",
                                  style: const pw.TextStyle(fontSize: 8))),
                          choises[27] == false
                              ? pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                )
                              : pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                  child: pw.Icon(const pw.IconData(0xe876))),
                        ]),
                        pw.Row(children: [
                          pw.Container(
                              width: 150,
                              child: pw.Text("Troponine",
                                  style: const pw.TextStyle(fontSize: 8))),
                          choises[28] == false
                              ? pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                )
                              : pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                  child: pw.Icon(const pw.IconData(0xe876))),
                        ]),
                        pw.Row(children: [
                          pw.Container(
                              width: 150,
                              child: pw.Text("NT-proBNP",
                                  style: const pw.TextStyle(fontSize: 8))),
                          choises[29] == false
                              ? pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                )
                              : pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                  child: pw.Icon(const pw.IconData(0xe876))),
                        ]),
                        pw.Row(children: [
                          pw.Container(
                              width: 150,
                              child: pw.Text("CRP",
                                  style: const pw.TextStyle(fontSize: 8))),
                          choises[30] == false
                              ? pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                )
                              : pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                  child: pw.Icon(const pw.IconData(0xe876))),
                        ]),
                        pw.Row(children: [
                          pw.Container(
                              width: 150,
                              child: pw.Text("Albumine",
                                  style: const pw.TextStyle(fontSize: 8))),
                          choises[31] == false
                              ? pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                )
                              : pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                  child: pw.Icon(const pw.IconData(0xe876))),
                        ]),
                        pw.Row(children: [
                          pw.Container(
                              width: 150,
                              child: pw.Text("Inogramme sanguin",
                                  style: const pw.TextStyle(fontSize: 8))),
                          choises[32] == false
                              ? pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                )
                              : pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                  child: pw.Icon(const pw.IconData(0xe876))),
                        ]),
                        pw.Row(children: [
                          pw.Container(
                              width: 150,
                              child: pw.Text("TSH",
                                  style: const pw.TextStyle(fontSize: 8))),
                          choises[33] == false
                              ? pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                )
                              : pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                  child: pw.Icon(const pw.IconData(0xe876))),
                        ]),
                        pw.Row(children: [
                          pw.Container(
                              width: 150,
                              child: pw.Text("FT3-FT4",
                                  style: const pw.TextStyle(fontSize: 8))),
                          choises[34] == false
                              ? pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                )
                              : pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                  child: pw.Icon(const pw.IconData(0xe876))),
                        ]),
                        pw.Row(children: [
                          pw.Container(
                              width: 150,
                              child: pw.Text("Anti-TPO",
                                  style: const pw.TextStyle(fontSize: 8))),
                          choises[35] == false
                              ? pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                )
                              : pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                  child: pw.Icon(const pw.IconData(0xe876))),
                        ]),
                        pw.Row(children: [
                          pw.Container(
                              width: 150,
                              child: pw.Text("Anti-TG",
                                  style: const pw.TextStyle(fontSize: 8))),
                          choises[36] == false
                              ? pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                )
                              : pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                  child: pw.Icon(const pw.IconData(0xe876))),
                        ]),
                        pw.Row(children: [
                          pw.Container(
                              width: 150,
                              child: pw.Text("Créatininémie",
                                  style: const pw.TextStyle(fontSize: 8))),
                          choises[37] == false
                              ? pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                )
                              : pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                  child: pw.Icon(const pw.IconData(0xe876))),
                        ]),
                        pw.Row(children: [
                          pw.Container(
                              width: 150,
                              child: pw.Text("Urée sanguine",
                                  style: const pw.TextStyle(fontSize: 8))),
                          choises[38] == false
                              ? pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                )
                              : pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                  child: pw.Icon(const pw.IconData(0xe876))),
                        ]),
                        pw.Row(children: [
                          pw.Container(
                              width: 150,
                              child: pw.Text("Taux d'acide urique sanguin",
                                  style: const pw.TextStyle(fontSize: 8))),
                          choises[39] == false
                              ? pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                )
                              : pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                  child: pw.Icon(const pw.IconData(0xe876))),
                        ]),
                        pw.Row(children: [
                          pw.Container(
                              width: 150,
                              child: pw.Text("ACR",
                                  style: const pw.TextStyle(fontSize: 8))),
                          choises[40] == false
                              ? pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                )
                              : pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                  child: pw.Icon(const pw.IconData(0xe876))),
                        ]),
                        pw.Row(children: [
                          pw.Container(
                              width: 150,
                              child: pw.Text("Protéinurie des 24h",
                                  style: const pw.TextStyle(fontSize: 8))),
                          choises[41] == false
                              ? pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                )
                              : pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                  child: pw.Icon(const pw.IconData(0xe876))),
                        ]),
                        pw.Row(children: [
                          pw.Container(
                              width: 150,
                              child: pw.Text("DFG",
                                  style: const pw.TextStyle(fontSize: 8))),
                          choises[42] == false
                              ? pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                )
                              : pw.Container(
                                  width: 10,
                                  height: 10,
                                  decoration:
                                      pw.BoxDecoration(border: pw.Border.all()),
                                  child: pw.Icon(const pw.IconData(0xe876))),
                        ]),
                      ])),
              pw.SizedBox(height: 10),
              pw.Container(
                  width: 420,
                  margin: const pw.EdgeInsets.only(left: 20, right: 20),
                  child: pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: []))
            ]));
      },
    );
  }
}
