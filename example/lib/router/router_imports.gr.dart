// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:auto_route/auto_route.dart' as _i7;
import 'package:example/screens/api_call/api_call_imports.dart' as _i1;
import 'package:example/screens/api_call/products/products_imports.dart' as _i5;
import 'package:example/screens/home/home_imports.dart' as _i2;
import 'package:example/screens/increment_decrement/increment_decrement_imports.dart'
    as _i3;
import 'package:example/screens/my_checkbox/my_checkbox_imports.dart' as _i4;
import 'package:example/screens/show_hide_data/show_hide_data_imports.dart'
    as _i6;
import 'package:flutter/material.dart' as _i8;

/// generated route for
/// [_i1.ApiCall]
class ApiCallRoute extends _i7.PageRouteInfo<ApiCallRouteArgs> {
  ApiCallRoute({
    _i8.Key? key,
    required String title,
    List<_i7.PageRouteInfo>? children,
  }) : super(
          ApiCallRoute.name,
          args: ApiCallRouteArgs(key: key, title: title),
          initialChildren: children,
        );

  static const String name = 'ApiCallRoute';

  static _i7.PageInfo page = _i7.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ApiCallRouteArgs>();
      return _i1.ApiCall(key: args.key, title: args.title);
    },
  );
}

class ApiCallRouteArgs {
  const ApiCallRouteArgs({this.key, required this.title});

  final _i8.Key? key;

  final String title;

  @override
  String toString() {
    return 'ApiCallRouteArgs{key: $key, title: $title}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ApiCallRouteArgs) return false;
    return key == other.key && title == other.title;
  }

  @override
  int get hashCode => key.hashCode ^ title.hashCode;
}

/// generated route for
/// [_i2.Home]
class HomeRoute extends _i7.PageRouteInfo<void> {
  const HomeRoute({List<_i7.PageRouteInfo>? children})
      : super(HomeRoute.name, initialChildren: children);

  static const String name = 'HomeRoute';

  static _i7.PageInfo page = _i7.PageInfo(
    name,
    builder: (data) {
      return const _i2.Home();
    },
  );
}

/// generated route for
/// [_i3.IncrementDecrement]
class IncrementDecrementRoute
    extends _i7.PageRouteInfo<IncrementDecrementRouteArgs> {
  IncrementDecrementRoute({
    _i8.Key? key,
    required String title,
    List<_i7.PageRouteInfo>? children,
  }) : super(
          IncrementDecrementRoute.name,
          args: IncrementDecrementRouteArgs(key: key, title: title),
          initialChildren: children,
        );

  static const String name = 'IncrementDecrementRoute';

  static _i7.PageInfo page = _i7.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<IncrementDecrementRouteArgs>();
      return _i3.IncrementDecrement(key: args.key, title: args.title);
    },
  );
}

class IncrementDecrementRouteArgs {
  const IncrementDecrementRouteArgs({this.key, required this.title});

  final _i8.Key? key;

  final String title;

  @override
  String toString() {
    return 'IncrementDecrementRouteArgs{key: $key, title: $title}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! IncrementDecrementRouteArgs) return false;
    return key == other.key && title == other.title;
  }

  @override
  int get hashCode => key.hashCode ^ title.hashCode;
}

/// generated route for
/// [_i4.MyCheckbox]
class MyCheckboxRoute extends _i7.PageRouteInfo<MyCheckboxRouteArgs> {
  MyCheckboxRoute({
    _i8.Key? key,
    required String title,
    List<_i7.PageRouteInfo>? children,
  }) : super(
          MyCheckboxRoute.name,
          args: MyCheckboxRouteArgs(key: key, title: title),
          initialChildren: children,
        );

  static const String name = 'MyCheckboxRoute';

  static _i7.PageInfo page = _i7.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<MyCheckboxRouteArgs>();
      return _i4.MyCheckbox(key: args.key, title: args.title);
    },
  );
}

class MyCheckboxRouteArgs {
  const MyCheckboxRouteArgs({this.key, required this.title});

  final _i8.Key? key;

  final String title;

  @override
  String toString() {
    return 'MyCheckboxRouteArgs{key: $key, title: $title}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! MyCheckboxRouteArgs) return false;
    return key == other.key && title == other.title;
  }

  @override
  int get hashCode => key.hashCode ^ title.hashCode;
}

/// generated route for
/// [_i5.Products]
class ProductsRoute extends _i7.PageRouteInfo<void> {
  const ProductsRoute({List<_i7.PageRouteInfo>? children})
      : super(ProductsRoute.name, initialChildren: children);

  static const String name = 'ProductsRoute';

  static _i7.PageInfo page = _i7.PageInfo(
    name,
    builder: (data) {
      return const _i5.Products();
    },
  );
}

/// generated route for
/// [_i6.ShowHideData]
class ShowHideDataRoute extends _i7.PageRouteInfo<ShowHideDataRouteArgs> {
  ShowHideDataRoute({
    _i8.Key? key,
    required String title,
    List<_i7.PageRouteInfo>? children,
  }) : super(
          ShowHideDataRoute.name,
          args: ShowHideDataRouteArgs(key: key, title: title),
          initialChildren: children,
        );

  static const String name = 'ShowHideDataRoute';

  static _i7.PageInfo page = _i7.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ShowHideDataRouteArgs>();
      return _i6.ShowHideData(key: args.key, title: args.title);
    },
  );
}

class ShowHideDataRouteArgs {
  const ShowHideDataRouteArgs({this.key, required this.title});

  final _i8.Key? key;

  final String title;

  @override
  String toString() {
    return 'ShowHideDataRouteArgs{key: $key, title: $title}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ShowHideDataRouteArgs) return false;
    return key == other.key && title == other.title;
  }

  @override
  int get hashCode => key.hashCode ^ title.hashCode;
}
