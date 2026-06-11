import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:livink/models.dart';

void main() {
  group('ProductSearch', () {
    test('fromJson and toJson round-trip', () {
      final json = <String, dynamic>{
        'status': <String, dynamic>{'status': 'OK', 'statusCode': 200},
        'pageType': 'search',
        'plpResults': <String, dynamic>{
          'label': 'Results',
          'plpState': <String, dynamic>{
            'categoryId': 'cat1',
            'currentSortOption': 'relevance',
            'currentFilters': '',
            'firstRecNum': 1,
            'lastRecNum': 40,
            'recsPerPage': 40,
            'totalNumRecs': 100,
            'originalSearchTerm': 'test',
            'plpSellerName': '',
            'area': '',
            'id': '',
          },
          'sortOptions': <Map<String, dynamic>>[
            <String, dynamic>{'sortBy': 'relevance', 'label': 'Relevancia'},
          ],
          'refinementGroups': <Map<String, dynamic>>[],
          'records': <Map<String, dynamic>>[],
          'navigation': <String, dynamic>{
            'ancester': <Map<String, dynamic>>[],
            'current': <Map<String, dynamic>>[],
            'childs': <dynamic>[],
          },
          'metaData': <String, dynamic>{},
        },
        'nullSearch': null,
        'relatedQueries': <dynamic>[],
        'didYouMean': <dynamic>[],
      };

      final productSearch = ProductSearch.fromJson(json);
      expect(productSearch.status?.status, 'OK');
      expect(productSearch.status?.statusCode, 200);
      expect(productSearch.pageType, 'search');
      expect(productSearch.plpResults?.label, 'Results');
      expect(productSearch.plpResults?.plpState?.categoryId, 'cat1');
      expect(productSearch.plpResults?.sortOptions?.length, 1);
      expect(productSearch.plpResults?.sortOptions?.first.sortBy, 'relevance');
      expect(productSearch.nullSearch, isNull);
      expect(productSearch.relatedQueries, isEmpty);
      expect(productSearch.didYouMean, isEmpty);

      final outputJson = productSearch.toJson();
      expect((outputJson['status'] as Map)['status'], 'OK');
      expect(outputJson['pageType'], 'search');
    });

    test('fromJson handles null fields', () {
      final json = <String, dynamic>{};
      final productSearch = ProductSearch.fromJson(json);
      expect(productSearch.status, isNull);
      expect(productSearch.pageType, isNull);
      expect(productSearch.plpResults, isNull);
      expect(productSearch.nullSearch, isNull);
      expect(productSearch.relatedQueries, isEmpty);
      expect(productSearch.didYouMean, isEmpty);
    });
  });

  group('Record', () {
    test('fromJson parses all fields correctly', () {
      final json = <String, dynamic>{
        'productId': '123',
        'skuRepositoryId': 'SKU001',
        'productDisplayName': 'Test Product',
        'productType': 'Hard Line',
        'productRatingCount': 10,
        'productAvgRating': 4.5,
        'promotionalGiftMessage': 'Free gift',
        'listPrice': 100.0,
        'minimumListPrice': 90.0,
        'maximumListPrice': 110.0,
        'promoPrice': 80.0,
        'minimumPromoPrice': 75.0,
        'maximumPromoPrice': 85.0,
        'isHybrid': false,
        'isMarketPlace': true,
        'isImportationProduct': false,
        'brand': 'TestBrand',
        'seller': 'TestSeller',
        'category': 'TestCategory',
        'dwPromotionInfo': <String, dynamic>{
          'dwToolTipInfo': 'Tooltip',
          'dWPromoDescription': 'Description',
        },
        'categoryBreadCrumbs': <String>['Cat1', 'Cat2'],
        'smImage': 'sm.jpg',
        'lgImage': 'lg.jpg',
        'xlImage': 'xl.jpg',
        'groupType': 'Not Specified',
        'plpFlags': <Map<String, dynamic>>[
          <String, dynamic>{'flagId': '1', 'flagMessage': 'New'},
        ],
        'variantsColor': <Map<String, dynamic>>[
          <String, dynamic>{
            'colorName': 'Red',
            'colorHex': '#FF0000',
            'colorImageURL': 'img.jpg',
            'colorMainURL': 'main.jpg',
            'skuId': 'SKU001-RED',
          },
        ],
      };

      final record = Record.fromJson(json);
      expect(record.productId, '123');
      expect(record.skuRepositoryId, 'SKU001');
      expect(record.productDisplayName, 'Test Product');
      expect(record.productType, 'Hard Line');
      expect(record.productRatingCount, 10);
      expect(record.productAvgRating, 4.5);
      expect(record.promotionalGiftMessage, 'Free gift');
      expect(record.listPrice, 100.0);
      expect(record.minimumListPrice, 90.0);
      expect(record.maximumListPrice, 110.0);
      expect(record.promoPrice, 80.0);
      expect(record.minimumPromoPrice, 75.0);
      expect(record.maximumPromoPrice, 85.0);
      expect(record.isHybrid, false);
      expect(record.isMarketPlace, true);
      expect(record.isImportationProduct, false);
      expect(record.brand, 'TestBrand');
      expect(record.seller, 'TestSeller');
      expect(record.category, 'TestCategory');
      expect(record.dwPromotionInfo?.dwToolTipInfo, 'Tooltip');
      expect(record.dwPromotionInfo?.dWPromoDescription, 'Description');
      expect(record.categoryBreadCrumbs, <String>['Cat1', 'Cat2']);
      expect(record.smImage, 'sm.jpg');
      expect(record.lgImage, 'lg.jpg');
      expect(record.xlImage, 'xl.jpg');
      expect(record.groupType, 'Not Specified');
      expect(record.plpFlags?.length, 1);
      expect(record.plpFlags?.first.flagId, '1');
      expect(record.variantsColor?.length, 1);
      expect(record.variantsColor?.first.colorName, 'Red');
      expect(record.variantsColor?.first.colorHex, '#FF0000');
      expect(record.variantsColor?.first.colorImageUrl, 'img.jpg');
      expect(record.variantsColor?.first.colorMainUrl, 'main.jpg');
      expect(record.variantsColor?.first.skuId, 'SKU001-RED');

      final outputJson = record.toJson();
      expect(outputJson['productId'], '123');
      expect(outputJson['brand'], 'TestBrand');
      final variantsOut = outputJson['variantsColor'] as List<dynamic>;
      expect(variantsOut.length, 1);
      expect((variantsOut.first as Map<String, dynamic>)['colorImageURL'], 'img.jpg');
      expect((variantsOut.first as Map<String, dynamic>)['colorMainURL'], 'main.jpg');
    });

    test('fromJson handles null fields', () {
      final json = <String, dynamic>{};
      final record = Record.fromJson(json);
      expect(record.productId, isNull);
      expect(record.productDisplayName, isNull);
      expect(record.listPrice, isNull);
      expect(record.promoPrice, isNull);
    });
  });

  group('VariantsColor', () {
    test('fromJson maps colorImageURL and colorMainURL correctly', () {
      final json = <String, dynamic>{
        'colorName': 'Blue',
        'colorHex': '#0000FF',
        'colorImageURL': 'blue_img.jpg',
        'colorMainURL': 'blue_main.jpg',
        'skuId': 'SKU002-BLUE',
      };
      final variant = VariantsColor.fromJson(json);
      expect(variant.colorName, 'Blue');
      expect(variant.colorHex, '#0000FF');
      expect(variant.colorImageUrl, 'blue_img.jpg');
      expect(variant.colorMainUrl, 'blue_main.jpg');
      expect(variant.skuId, 'SKU002-BLUE');

      final output = variant.toJson();
      expect(output['colorImageURL'], 'blue_img.jpg');
      expect(output['colorMainURL'], 'blue_main.jpg');
    });
  });

  group('PlpState', () {
    test('fromJson and toJson round-trip', () {
      final json = <String, dynamic>{
        'categoryId': 'cat1',
        'currentSortOption': 'relevance',
        'currentFilters': '',
        'firstRecNum': 1,
        'lastRecNum': 40,
        'recsPerPage': 40,
        'totalNumRecs': 100,
        'originalSearchTerm': 'test',
        'plpSellerName': '',
        'area': '',
        'id': '',
      };
      final state = PlpState.fromJson(json);
      expect(state.categoryId, 'cat1');
      expect(state.totalNumRecs, 100);

      final output = state.toJson();
      expect(output['categoryId'], 'cat1');
      expect(output['totalNumRecs'], 100);
    });
  });

  group('SortOption', () {
    test('fromJson and toJson round-trip', () {
      final json = <String, dynamic>{'sortBy': 'price', 'label': 'Precio'};
      final option = SortOption.fromJson(json);
      expect(option.sortBy, 'price');
      expect(option.label, 'Precio');

      final output = option.toJson();
      expect(output['sortBy'], 'price');
    });
  });

  group('Status', () {
    test('fromJson and toJson round-trip', () {
      final json = <String, dynamic>{'status': 'OK', 'statusCode': 200};
      final status = Status.fromJson(json);
      expect(status.status, 'OK');
      expect(status.statusCode, 200);

      final output = status.toJson();
      expect(output['status'], 'OK');
    });
  });

  group('Top-level functions', () {
    test('productSearchFromJson and productSearchToJson', () {
      final jsonString = json.encode(<String, dynamic>{
        'status': <String, dynamic>{'status': 'OK', 'statusCode': 200},
        'pageType': 'search',
        'plpResults': <String, dynamic>{
          'label': 'Results',
          'plpState': <String, dynamic>{
            'categoryId': 'cat1',
            'currentSortOption': 'relevance',
            'currentFilters': '',
            'firstRecNum': 1,
            'lastRecNum': 40,
            'recsPerPage': 40,
            'totalNumRecs': 100,
            'originalSearchTerm': 'test',
            'plpSellerName': '',
            'area': '',
            'id': '',
          },
          'sortOptions': <Map<String, dynamic>>[],
          'refinementGroups': <Map<String, dynamic>>[],
          'records': <Map<String, dynamic>>[],
          'navigation': <String, dynamic>{
            'ancester': <Map<String, dynamic>>[],
            'current': <Map<String, dynamic>>[],
            'childs': <dynamic>[],
          },
          'metaData': <String, dynamic>{},
        },
        'nullSearch': null,
        'relatedQueries': <dynamic>[],
        'didYouMean': <dynamic>[],
      });

      final search = productSearchFromJson(jsonString);
      expect(search.pageType, 'search');
      expect(search.plpResults?.label, 'Results');

      final outputString = productSearchToJson(search);
      final outputData = json.decode(outputString) as Map<String, dynamic>;
      expect((outputData['status'] as Map<String, dynamic>)['status'], 'OK');
    });
  });
}
