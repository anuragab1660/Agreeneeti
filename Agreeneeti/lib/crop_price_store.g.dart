// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'crop_price_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$CropPriceStore on _CropPriceStore, Store {
  late final _$predictionErrorAtom =
      Atom(name: '_CropPriceStore.predictionError', context: context);

  @override
  String? get predictionError {
    _$predictionErrorAtom.reportRead();
    return super.predictionError;
  }

  @override
  set predictionError(String? value) {
    _$predictionErrorAtom.reportWrite(value, super.predictionError, () {
      super.predictionError = value;
    });
  }

  late final _$responseAtom =
      Atom(name: '_CropPriceStore.response', context: context);

  @override
  GenerateContentResponse? get response {
    _$responseAtom.reportRead();
    return super.response;
  }

  @override
  set response(GenerateContentResponse? value) {
    _$responseAtom.reportWrite(value, super.response, () {
      super.response = value;
    });
  }

  late final _$cropNameAtom =
      Atom(name: '_CropPriceStore.cropName', context: context);

  @override
  String? get cropName {
    _$cropNameAtom.reportRead();
    return super.cropName;
  }

  @override
  set cropName(String? value) {
    _$cropNameAtom.reportWrite(value, super.cropName, () {
      super.cropName = value;
    });
  }

  late final _$cropQualityAtom =
      Atom(name: '_CropPriceStore.cropQuality', context: context);

  @override
  String? get cropQuality {
    _$cropQualityAtom.reportRead();
    return super.cropQuality;
  }

  @override
  set cropQuality(String? value) {
    _$cropQualityAtom.reportWrite(value, super.cropQuality, () {
      super.cropQuality = value;
    });
  }

  late final _$predictedPriceAtom =
      Atom(name: '_CropPriceStore.predictedPrice', context: context);

  @override
  String? get predictedPrice {
    _$predictedPriceAtom.reportRead();
    return super.predictedPrice;
  }

  @override
  set predictedPrice(String? value) {
    _$predictedPriceAtom.reportWrite(value, super.predictedPrice, () {
      super.predictedPrice = value;
    });
  }

  late final _$growthAnalysisAtom =
      Atom(name: '_CropPriceStore.growthAnalysis', context: context);

  @override
  String? get growthAnalysis {
    _$growthAnalysisAtom.reportRead();
    return super.growthAnalysis;
  }

  @override
  set growthAnalysis(String? value) {
    _$growthAnalysisAtom.reportWrite(value, super.growthAnalysis, () {
      super.growthAnalysis = value;
    });
  }

  late final _$isLoadingAtom =
      Atom(name: '_CropPriceStore.isLoading', context: context);

  @override
  bool get isLoading {
    _$isLoadingAtom.reportRead();
    return super.isLoading;
  }

  @override
  set isLoading(bool value) {
    _$isLoadingAtom.reportWrite(value, super.isLoading, () {
      super.isLoading = value;
    });
  }

  late final _$predictCropPriceAsyncAction =
      AsyncAction('_CropPriceStore.predictCropPrice', context: context);

  @override
  Future<void> predictCropPrice(XFile image) {
    return _$predictCropPriceAsyncAction
        .run(() => super.predictCropPrice(image));
  }

  @override
  String toString() {
    return '''
predictionError: ${predictionError},
response: ${response},
cropName: ${cropName},
cropQuality: ${cropQuality},
predictedPrice: ${predictedPrice},
growthAnalysis: ${growthAnalysis},
isLoading: ${isLoading}
    ''';
  }
}
