import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

class Bilan {
  String name;
  String surname;
  String date;
  String age;
  String others;
  List choises;
  Bilan(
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
                  color: PdfColor.fromInt(0xFFFFFF),
                  child: pw.Column(children: [
                    pw.Container(
                        width: 380,
                        height: 100,
                        color: PdfColor.fromInt(0xFFFFFF))
                  ])

                  /*  pw.GridView(
                      crossAxisCount: 2,
                      childAspectRatio: 200,
                      children: [
                        pw.Row(children: [
                          pw.Container(
                              width: 150,
                              child: pw.Text("CRP",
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
                              child: pw.Text("FNS",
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
                              child: pw.Text("Groupage sanguin",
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
                              child: pw.Text("Frottis sanguin",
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
                              child: pw.Text("VS",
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
                              child: pw.Text("Glycémie à jeun",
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
                              child: pw.Text("Cholestérol total",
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
                              child: pw.Text("Cholestérol HDL",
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
                              child: pw.Text("Cholestérol LDL",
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
                              child: pw.Text("Triglycéride",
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
                              child: pw.Text("Hb1c",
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
                              child: pw.Text("Microalbuminurie",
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
                              child: pw.Text("Urée sanguine",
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
                              child: pw.Text("Créatininémie",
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
                                  child: pw.Icon(const pw.IconData(0xe876)))
                        ]),
                        pw.Row(children: [
                          pw.Container(
                              width: 150,
                              child: pw.Text("GAMMA GT",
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
                              child: pw.Text("ALAT / ASAT",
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
                                  child: pw.Icon(const pw.IconData(0xe876))),
                        ]),
                        pw.Row(children: [
                          pw.Container(
                              width: 150,
                              child: pw.Text("Bilirubinémie",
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
                              child: pw.Text("Totale",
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
                              child: pw.Text("Conjuguée",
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
                              child: pw.Text("non Conjuguée",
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
                              child: pw.Text("Amylasémie",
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
                              child: pw.Text("Lipasémie",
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
                              child: pw.Text("25 - OH - Vit D",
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
                              child: pw.Text("Ionogramme sanguin",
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
                              child: pw.Text("TP",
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
                              child: pw.Text("TCK",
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
                              child: pw.Text("Bilan phosphocalcique",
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
                              child: pw.Text("Fer sérique",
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
                              child: pw.Text("Fibrinogène",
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
                              child: pw.Text("Latex",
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
                              child: pw.Text("Waaler-Rose",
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
                              child: pw.Text("ECB des urines",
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
                              child: pw.Text("Protéinurie des 24 heures",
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
                              child: pw.Text("T3 & T4",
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
                              child: pw.Text("Uricémie",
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
                              child: pw.Text("Electrophorèse des protéines",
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
                              child: pw.Text("Phosphatases alcalines",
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
                      ]
                      )
                      */
                  ),
              pw.SizedBox(height: 10),
              pw.Container(
                  width: 420,
                  margin: const pw.EdgeInsets.only(left: 20, right: 20),
                  child: pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Text("Autres : ",
                            style: pw.TextStyle(
                                fontSize: 8,
                                color: const PdfColor.fromInt(0XFF0A133E),
                                fontWeight: pw.FontWeight.bold)),
                        pw.Text(others, style: const pw.TextStyle(fontSize: 8)),
                      ]))
            ]));
      },
    );
  }
}
