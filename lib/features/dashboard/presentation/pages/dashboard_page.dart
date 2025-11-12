import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:plant_app/features/dashboard/presentation/cubit/dashboard_cubit.dart';
import 'package:plant_app/features/dashboard/presentation/widgets/custom_bottom_nav_bar.dart';
import 'package:plant_app/features/dashboard/presentation/widgets/dashboard_success_view.dart';

@RoutePage()
class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => DashboardCubit()..loadDashboard(),
      child: const DashboardScreen(),
    );
  }
}

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DashboardCubit, DashboardState>(
      builder: (context, state) {
        return Scaffold(
          bottomNavigationBar: const CustomBottomNavBar(),
          body: BlocBuilder<DashboardCubit, DashboardState>(
            buildWhen: (previous, current) => previous.status != current.status,
            builder: (context, state) {
              switch (state.status) {
                case DashboardStatus.initial:
                case DashboardStatus.loading:
                  return const Center(child: CircularProgressIndicator());
                case DashboardStatus.success:
                  return const DashboardSuccessView();
                case DashboardStatus.error:
                  return Center(
                    child: Text(
                      'Error: ${state.error ?? 'Unknown error'}',
                      style: TextStyle(color: Theme.of(context).colorScheme.error),
                    ),
                  );
              }
            },
          ),
        );
      },
    );
  }
}
