
import '../../domain/models/invoice_response.dart';
import '../../domain/repository/invoice_repository.dart';
import '../remote_datasource/invoice_remote_data_source.dart';

class InvoiceRepositoryImpl implements InvoiceRepository {
  InvoiceRepositoryImpl({required this.remoteDataSource});

  final InvoiceRemoteDataSource remoteDataSource;

  @override
  Future<InvoiceResponse> createInvoice({required String token}) async {
    return await remoteDataSource.createInvoice(token: token);
  }
}