import '../models/invoice_response.dart';

abstract class InvoiceRepository {
  Future<InvoiceResponse> createInvoice({required String token});
}