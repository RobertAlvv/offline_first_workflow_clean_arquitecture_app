import 'package:flutter/material.dart';

import 'package:intl/intl.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:offline_first_workflow/src/features/badge/domain/usecases/get_divisa.dart';
import 'package:utils_material/utils_material.dart';

import '../widgets/badget_card.dart';
import '../bloc/badge_bloc/badge_bloc.dart';
import '../../../../core/di/injection_container.dart';
import '../../../checking_internet/presentation/bloc/check_internet/check_internet_bloc.dart';

class BadgeScreen extends StatelessWidget {
  const BadgeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => BadgeBloc(serviceLocator<GetDivisa>()),
      child: _BadgeBody(),
    );
  }
}

class _BadgeBody extends StatelessWidget {
  _BadgeBody();
  final formatDate = DateFormat("dd/MM/yyyy hh:mm a");

  @override
  Widget build(BuildContext context) {
    final badgeBloc = context.watch<BadgeBloc>();
    final badgeAtCreated = badgeBloc.state.badge.createdAt;

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        children: [
          const SizedBox(height: 30),
          BlocListener<CheckInternetBloc, CheckInternetState>(
            listener: (context, state) {
              UtilsMaterialMessenger.messengerKey.currentState
                  ?.hideCurrentSnackBar();
              if (state.hasInternet == true) {
                Snackbars.show(
                  message: "De nuevo en linea",
                  color: Colors.green,
                  icon: Icons.check,
                );
              } else {
                Snackbars.show(
                  message: "No tienes conexión a internet",
                  color: Colors.red,
                  icon: Icons.signal_wifi_bad,
                  duration: const Duration(seconds: 4),
                );
              }
            },
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(vertical: 14.0, horizontal: 20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const BadgeCard(),
                  const SizedBox(height: 20),
                  if (badgeAtCreated != null)
                    CardWidget(
                      height: 100,
                      child: Text(
                        '''La información viene de tu base de datos local. Ultima fecha de actualizacion: ${formatDate.format(badgeAtCreated)}''',
                        style: const TextStyle(
                            fontSize: 18, overflow: TextOverflow.visible),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
