import 'package:e_commerce_project/data/remote_datasource/category_remote_data_source.dart';
import 'package:e_commerce_project/domain/models/category.dart';
import 'package:e_commerce_project/domain/repository/category_repository.dart';

class CategoryRepositoryImpl implements CategoryRepository{

  CategoryRepositoryImpl({required this.remoteDataSource});
  final CategoryRemoteDataSource remoteDataSource;

  @override
  Future<List<Category>> getCategories() {
    //Implementation
    return remoteDataSource.fetchCategories();

  }

}