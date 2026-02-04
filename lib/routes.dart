import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'views/home_screen.dart';
import 'views/concepts/oop/oop_encapsulation_screen.dart';
import 'views/concepts/oop/oop_inheritance_screen.dart';
import 'views/concepts/oop/oop_polymorphism_screen.dart';
import 'views/concepts/oop/oop_abstraction_screen.dart';
import 'views/concepts/oop/oop_generics_screen.dart';
import 'views/concepts/oop/oop_composition_screen.dart';
import 'views/concepts/oop/oop_aggregation_screen.dart';
import 'views/concepts/oop/oop_reference_value_screen.dart';
import 'views/concepts/solid/solid_srp_screen.dart';
import 'views/concepts/solid/solid_ocp_screen.dart';
import 'views/concepts/solid/solid_lsp_screen.dart';
import 'views/concepts/solid/solid_isp_screen.dart';
import 'views/concepts/solid/solid_dip_screen.dart';
import 'views/concepts/patterns/pattern_singleton_screen.dart';
import 'views/concepts/patterns/pattern_factory_screen.dart';
import 'views/concepts/patterns/pattern_observer_screen.dart';
import 'views/concepts/patterns/pattern_strategy_screen.dart';
import 'views/concepts/patterns/pattern_decorator_screen.dart';
import 'views/concepts/patterns/pattern_builder_screen.dart';
import 'views/concepts/patterns/pattern_adapter_screen.dart';
import 'views/concepts/patterns/pattern_proxy_screen.dart';
import 'views/concepts/testing/testing_unit_screen.dart';
import 'views/concepts/testing/testing_widget_screen.dart';
import 'views/concepts/testing/testing_tdd_screen.dart';

final appRouter = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/oop/encapsulation',
      builder: (context, state) => const OopEncapsulationScreen(),
    ),
    GoRoute(
      path: '/oop/inheritance',
      builder: (context, state) => const OopInheritanceScreen(),
    ),
    GoRoute(
      path: '/oop/polymorphism',
      builder: (context, state) => const OopPolymorphismScreen(),
    ),
    GoRoute(
      path: '/oop/abstraction',
      builder: (context, state) => const OopAbstractionScreen(),
    ),
    GoRoute(
      path: '/oop/generics',
      builder: (context, state) => const OopGenericsScreen(),
    ),
    GoRoute(
      path: '/oop/composition',
      builder: (context, state) => const OopCompositionScreen(),
    ),
    GoRoute(
      path: '/oop/aggregation',
      builder: (context, state) => const OopAggregationScreen(),
    ),
    GoRoute(
      path: '/oop/reference-value',
      builder: (context, state) => const OopReferenceValueScreen(),
    ),
    GoRoute(
      path: '/solid/srp',
      builder: (context, state) => const SolidSrpScreen(),
    ),
    GoRoute(
      path: '/solid/ocp',
      builder: (context, state) => const SolidOcpScreen(),
    ),
    GoRoute(
      path: '/solid/lsp',
      builder: (context, state) => const SolidLspScreen(),
    ),
    GoRoute(
      path: '/solid/isp',
      builder: (context, state) => const SolidIspScreen(),
    ),
    GoRoute(
      path: '/solid/dip',
      builder: (context, state) => const SolidDipScreen(),
    ),
    GoRoute(
      path: '/patterns/singleton',
      builder: (context, state) => const PatternSingletonScreen(),
    ),
    GoRoute(
      path: '/patterns/factory',
      builder: (context, state) => const PatternFactoryScreen(),
    ),
    GoRoute(
      path: '/patterns/observer',
      builder: (context, state) => const PatternObserverScreen(),
    ),
    GoRoute(
      path: '/patterns/strategy',
      builder: (context, state) => const PatternStrategyScreen(),
    ),
    GoRoute(
      path: '/patterns/decorator',
      builder: (context, state) => const PatternDecoratorScreen(),
    ),
    GoRoute(
      path: '/patterns/builder',
      builder: (context, state) => const PatternBuilderScreen(),
    ),
    GoRoute(
      path: '/patterns/adapter',
      builder: (context, state) => const PatternAdapterScreen(),
    ),
    GoRoute(
      path: '/patterns/proxy',
      builder: (context, state) => const PatternProxyScreen(),
    ),
    GoRoute(
      path: '/testing/unit',
      builder: (context, state) => const TestingUnitScreen(),
    ),
    GoRoute(
      path: '/testing/widget',
      builder: (context, state) => const TestingWidgetScreen(),
    ),
    GoRoute(
      path: '/testing/tdd',
      builder: (context, state) => const TestingTddScreen(),
    ),
  ],
  errorBuilder: (context, state) => Scaffold(
    body: Center(child: Text('Route not found: ${state.uri}')),
  ),
);
