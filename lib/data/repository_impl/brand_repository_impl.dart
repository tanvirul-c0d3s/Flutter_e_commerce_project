
import '../../domain/models/brand.dart';
import '../../domain/repository/brand_repository.dart';
import '../remote_datasource/brand_remote_data_source.dart';

class BrandRepositoryImpl implements BrandRepository {
  BrandRepositoryImpl({required this.remoteDataSource});

  final BrandRemoteDataSource remoteDataSource;

  @override
  Future<List<Brand>> getBrands() {
    return remoteDataSource.fetchBrands();
  }
}