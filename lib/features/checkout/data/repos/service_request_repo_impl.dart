import 'dart:io';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/end_points.dart';
import '../../../../core/databases/api/dio_consumer.dart';
import '../../../../core/databases/cache/secure_storage_helper.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/state_management/network_connection_cubit/network_connection_cubit.dart';
import '../models/service_request_payload.dart';
import '../models/service_request_model.dart';
import 'service_request_repo.dart';

class ServiceRequestRepoImpl implements ServiceRequestRepo {
  final DioConsumer dioConsumer;
  final SecureStorageHelper secureStorageHelper;
  final NetworkConnectionCubit networkCubit;
  ServiceRequestRepoImpl({
    required this.dioConsumer,
    required this.secureStorageHelper,
    required this.networkCubit,
  });
  @override
  Future<Either<Failure, ServiceRequestModel>> requestService(
      ServiceRequestPayload payload,
      ) async {
    try {
      if (!await networkCubit.networkInfo.isConnected) {
        return Left(
          NoInternetFailure(errMessage: AppStrings.noInternetConnection.tr()),
        );
      }
      final token = await secureStorageHelper.getToken();
      if (token == null || token.isEmpty) {
        return Left(ServerFailure(errMessage: 'loginRequiredForOrder'.tr()));
      }
      final form = FormData.fromMap(payload.fields);
      final ids = payload.serviceIds;
      for (final path in payload.photos) {
        final extension = path.toLowerCase().split('.').last;
        if (!['png', 'jpg', 'jpeg', 'webp'].contains(extension) ||
            await File(path).length() > 2024 * 1024) {
          return Left(UnexpectedFailure(errMessage: 'invalidOrderImage'.tr()));
        }
        form.files.add(
          MapEntry('image_of_place[]', await MultipartFile.fromFile(path)),
        );
      }
      final headers = {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      };
      if (ids.length > 1) {
        Future<Set<int>> missing() async => payload.missingServices(
          await dioConsumer.get(EndPoints.cart, headers: headers),
        );
        try {
          for (final id in await missing()) {
            final added = await dioConsumer.post(
              EndPoints.addToCart,
              data: {'service_id': id},
              headers: headers,
            );
            if (added is! Map || added['status'] != true) {
              return Left(_failure(added));
            }
          }
          // Checkout consumes the entire cart, including any products.
          if ((await missing()).isNotEmpty) {
            throw const FormatException('serviceCartConflict');
          }
        } on FormatException catch (error) {
          if (error.message != 'serviceCartConflict') rethrow;
          return Left(ServerFailure(errMessage: 'serviceCartConflict'.tr()));
        }
      }
      final response = await dioConsumer.post(
        ids.length == 1 ? EndPoints.serviceRequest(ids.single) : EndPoints.checkout,
        data: form,
        headers: headers,
      );
      if (response is Map<String, dynamic> && response['status'] == true) {
        return Right(ServiceRequestModel.fromJson(response));
      }
      return Left(_failure(response));
    } catch (_) {
      return Left(
        ServerFailure(errMessage: AppStrings.serverConnectionFailed.tr()),
      );
    }
  }

  ServerFailure _failure(dynamic response) {
    final message = response is Map ? response['message'] : null;
    return ServerFailure(
      errMessage: message is String
          ? message
          : message is Map
          ? '${message['ar'] ?? message['en'] ?? AppStrings.serverConnectionFailed.tr()}'
          : AppStrings.serverConnectionFailed.tr(),
    );
  }
}
