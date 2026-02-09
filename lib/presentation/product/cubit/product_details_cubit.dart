import 'package:e_commerce_project/presentation/product/cubit/product_details_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/repository/product_details_repository.dart';


class ProductDetailsCubit extends Cubit<ProductDetailsState> {
  ProductDetailsCubit({required this.repository}) : super(ProductDetailsInitial());

  final ProductDetailsRepository repository;

  Future<void> loadProductDetails(int productId) async {

    emit(ProductDetailsLoading());

    try {
      final productDetails = await repository.getProductDetails(productId);
      emit(ProductDetailsLoaded(productDetails: productDetails));
    } catch (e) {
      emit(ProductDetailsError(message: e.toString()));
    }
  }
}