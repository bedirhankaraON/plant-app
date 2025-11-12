import 'package:flutter/material.dart';
import 'package:plant_app/features/dashboard/presentation/widgets/dashboard_app_bar.dart';
import 'package:plant_app/features/dashboard/presentation/widgets/dashboard_categories_widget.dart';
import 'package:plant_app/features/dashboard/presentation/widgets/dashboard_inbox_widget.dart';
import 'package:plant_app/features/dashboard/presentation/widgets/dashboard_questions_widget.dart';

class DashboardSuccessView extends StatelessWidget {
  const DashboardSuccessView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        DashboardAppBar(),
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              children: [
                DashboardInboxWidget(),
                DashboardQuestionsWidget(),
                DashboardCategoriesWidget(),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
