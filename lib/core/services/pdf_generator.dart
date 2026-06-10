import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import '../domain/entities/transaction.dart';
import '../domain/entities/business.dart';

class PdfGenerator {
  /// Generate invoice PDF
  static Future<List<int>> generateInvoice({
    required Transaction transaction,
    required Business business,
  }) async {
    final pdf = pw.Document();
    
    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        build: (pw.Context context) => [
          _buildHeader(business, transaction),
          pw.SizedBox(height: 30),
          _buildInvoiceDetails(transaction),
          pw.SizedBox(height: 30),
          _buildItemsTable(transaction),
          pw.SizedBox(height: 20),
          _buildTotals(transaction),
          pw.SizedBox(height: 30),
          _buildPaymentDetails(transaction),
          if (transaction.notes != null && transaction.notes!.isNotEmpty) ...[
            pw.SizedBox(height: 20),
            _buildNotes(transaction.notes!),
          ],
          pw.Spacer(),
          _buildFooter(business),
        ],
      ),
    );
    
    return pdf.save();
  }
  
  static pw.Widget _buildHeader(Business business, Transaction transaction) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Row(
          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          children: [
            pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text(
                  business.name,
                  style: pw.TextStyle(
                    fontSize: 24,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.SizedBox(height: 5),
                pw.Text(
                  business.address['street'] ?? '',
                  style: const pw.TextStyle(fontSize: 10),
                ),
                pw.Text(
                  '${business.address['city']}, ${business.address['state']} ${business.address['pincode']}',
                  style: const pw.TextStyle(fontSize: 10),
                ),
                if (business.gstNumber != null) ...[
                  pw.SizedBox(height: 3),
                  pw.Text('GST: ${business.gstNumber}', style: const pw.TextStyle(fontSize: 10)),
                ],
                if (business.contactNumber.isNotEmpty) ...[
                  pw.SizedBox(height: 3),
                  pw.Text('Phone: ${business.contactNumber}', style: const pw.TextStyle(fontSize: 10)),
                ],
              ],
            ),
            pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.end,
              children: [
                pw.Container(
                  padding: const pw.EdgeInsets.all(10),
                  decoration: pw.BoxDecoration(
                    border: pw.Border.all(color: PdfColors.grey),
                  ),
                  child: pw.Column(
                    children: [
                      pw.Text(
                        transaction.type == TransactionType.sale ? 'TAX INVOICE' : 'PURCHASE BILL',
                        style: pw.TextStyle(
                          fontSize: 16,
                          fontWeight: pw.FontWeight.bold,
                          color: PdfColors.blue,
                        ),
                      ),
                      pw.SizedBox(height: 5),
                      pw.Text('#${transaction.transactionNumber}'),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
  
  static pw.Widget _buildInvoiceDetails(Transaction transaction) {
    return pw.Container(
      padding: const pw.EdgeInsets.all(10),
      decoration: pw.BoxDecoration(
        border: pw.Border.all(color: PdfColors.grey),
      ),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text('Bill To:', style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
              pw.SizedBox(height: 5),
              pw.Text(transaction.partyName),
            ],
          ),
          pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text('Invoice Date:', style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
              pw.SizedBox(height: 5),
              pw.Text(_formatDate(transaction.date)),
            ],
          ),
          if (transaction.dueDate != null)
            pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text('Due Date:', style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                pw.SizedBox(height: 5),
                pw.Text(_formatDate(transaction.dueDate!)),
              ],
            ),
        ],
      ),
    );
  }
  
  static pw.Widget _buildItemsTable(Transaction transaction) {
    final table = pw.Table(
      border: pw.TableBorder.all(color: PdfColors.grey),
      columnWidths: const {
        0: pw.FlexColumnWidth(3),
        1: pw.FlexColumnWidth(1),
        2: pw.FlexColumnWidth(1.5),
        3: pw.FlexColumnWidth(1),
        4: pw.FlexColumnWidth(1.5),
      },
    );
    
    // Header
    table.add(
      pw.TableRow(
        decoration: const pw.BoxDecoration(color: PdfColors.grey200),
        children: [
          _buildTableCell('Item', isHeader: true),
          _buildTableCell('Qty', isHeader: true, align: pw.Alignment.centerRight),
          _buildTableCell('Price', isHeader: true, align: pw.Alignment.centerRight),
          _buildTableCell('Tax %', isHeader: true, align: pw.Alignment.centerRight),
          _buildTableCell('Total', isHeader: true, align: pw.Alignment.centerRight),
        ],
      ),
    );
    
    // Items
    for (var item in transaction.items) {
      table.add(
        pw.TableRow(
          children: [
            _buildTableCell(item.itemName),
            _buildTableCell(item.quantity.toStringAsFixed(0), align: pw.Alignment.centerRight),
            _buildTableCell('₹${item.unitPrice.toStringAsFixed(2)}', align: pw.Alignment.centerRight),
            _buildTableCell('${item.taxRate.toStringAsFixed(0)}%', align: pw.Alignment.centerRight),
            _buildTableCell('₹${item.total.toStringAsFixed(2)}', align: pw.Alignment.centerRight),
          ],
        ),
      );
    }
    
    return table;
  }
  
  static pw.Widget _buildTableCell(String text, {bool isHeader = false, pw.Alignment? align}) {
    return pw.Padding(
      padding: const pw.EdgeInsets.all(8),
      child: pw.Align(
        alignment: align ?? pw.Alignment.centerLeft,
        child: pw.Text(
          text,
          style: pw.TextStyle(
            fontWeight: isHeader ? pw.FontWeight.bold : pw.FontWeight.normal,
            fontSize: isHeader ? 11 : 10,
          ),
        ),
      ),
    );
  }
  
  static pw.Widget _buildTotals(Transaction transaction) {
    return pw.Align(
      alignment: pw.Alignment.centerRight,
      child: pw.Container(
        width: 200,
        padding: const pw.EdgeInsets.all(10),
        decoration: pw.BoxDecoration(
          border: pw.Border.all(color: PdfColors.grey),
        ),
        child: pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            _buildTotalRow('Subtotal', '₹${transaction.subtotal.toStringAsFixed(2)}'),
            _buildTotalRow('Tax', '₹${transaction.taxAmount.toStringAsFixed(2)}'),
            if (transaction.discountAmount > 0)
              _buildTotalRow('Discount', '-₹${transaction.discountAmount.toStringAsFixed(2)}'),
            pw.Divider(),
            _buildTotalRow(
              'Total',
              '₹${transaction.totalAmount.toStringAsFixed(2)}',
              isBold: true,
              isLarge: true,
            ),
          ],
        ),
      ),
    );
  }
  
  static pw.Widget _buildTotalRow(String label, String value, {bool isBold = false, bool isLarge = false}) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 3),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Text(
            label,
            style: pw.TextStyle(
              fontWeight: isBold ? pw.FontWeight.bold : pw.FontWeight.normal,
              fontSize: isLarge ? 14 : 11,
            ),
          ),
          pw.Text(
            value,
            style: pw.TextStyle(
              fontWeight: isBold ? pw.FontWeight.bold : pw.FontWeight.normal,
              fontSize: isLarge ? 14 : 11,
            ),
          ),
        ],
      ),
    );
  }
  
  static pw.Widget _buildPaymentDetails(Transaction transaction) {
    return pw.Container(
      padding: const pw.EdgeInsets.all(10),
      decoration: pw.BoxDecoration(
        border: pw.Border.all(color: PdfColors.grey),
      ),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text('Payment Details', style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
          pw.SizedBox(height: 10),
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Text('Payment Mode: ${_capitalize(transaction.paymentMode.name)}'),
              pw.Text('Paid: ₹${transaction.paidAmount.toStringAsFixed(2)}'),
            ],
          ),
          pw.SizedBox(height: 5),
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Text(
                transaction.isPaid ? 'Status: Paid' : 'Status: Unpaid',
                style: pw.TextStyle(
                  fontWeight: pw.FontWeight.bold,
                  color: transaction.isPaid ? PdfColors.green : PdfColors.red,
                ),
              ),
              pw.Text('Balance: ₹${transaction.balanceAmount.toStringAsFixed(2)}'),
            ],
          ),
        ],
      ),
    );
  }
  
  static pw.Widget _buildNotes(String notes) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text('Notes:', style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
        pw.SizedBox(height: 5),
        pw.Text(notes, style: const pw.TextStyle(fontSize: 10)),
      ],
    );
  }
  
  static pw.Widget _buildFooter(Business business) {
    return pw.Column(
      children: [
        pw.Divider(),
        pw.SizedBox(height: 10),
        pw.Text(
          'Thank you for your business!',
          style: pw.TextStyle(
            fontSize: 12,
            fontStyle: pw.FontStyle.italic,
          ),
          textAlign: pw.TextAlign.center,
        ),
        pw.SizedBox(height: 5),
        pw.Text(
          'Generated by ${business.name}',
          style: const pw.TextStyle(fontSize: 9, color: PdfColors.grey700),
        ),
      ],
    );
  }
  
  static String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
  }
  
  static String _capitalize(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1).toLowerCase();
  }
}
