import 'package:everest_engineering/bloc/auth_bloc.dart';
import 'package:everest_engineering/bloc/auth_event.dart';
import 'package:everest_engineering/bloc/auth_state.dart';
import 'package:everest_engineering/cubit/auth_cubit.dart';
import 'package:everest_engineering/cubit/auth_cubit_state.dart';
import 'package:everest_engineering/notifications/notification_service.dart';
import 'package:everest_engineering/services/handle_upload.dart';
import 'package:everest_engineering/widgets/welcome.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfileState extends StatefulWidget {
  const ProfileState({super.key});
  @override
  State<ProfileState> createState() => Profile();
}

class Profile extends State<ProfileState> {
  @override
  void initState() {
    super.initState();
    context.read<ProfileCubit>().loadProfile();
  }

  @override
  Widget build(BuildContext context) {
    void handleProfile() async {
      DateTime scheduledTime = DateTime.now().add(const Duration(seconds: 5));
      final isPending = await NotificationService.pendingNotifications();
      if (isPending == false) {
        NotificationService.scheduleNotification(scheduledTime: scheduledTime);
      }
      ScaffoldMessenger.of(
        // ignore: use_build_context_synchronously
        context,
      ).showSnackBar(SnackBar(content: const Text('Remainder set for 5 min!')));
    }

    return SafeArea(
      child: Column(
        children: [
          BlocBuilder<ProfileCubit, AuthCubitState>(
            builder: (context, state) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 50),
                  Text(
                    "Hello ${state.username ?? ''}",
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),
                  const GalleryAccess(),
                  const SizedBox(height: 20),
                  Card(
                    elevation: 5,
                    margin: const EdgeInsets.symmetric(
                      horizontal: 60,
                      vertical: 10,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Row(
                        children: [
                          const Icon(Icons.person),
                          const SizedBox(width: 15),
                          const Text(
                            "UserName: ",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text(state.username ?? ""),
                        ],
                      ),
                    ),
                  ),
                  Card(
                    elevation: 5,
                    margin: const EdgeInsets.symmetric(
                      horizontal: 60,
                      vertical: 10,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Row(
                        children: [
                          const Icon(Icons.email),
                          const SizedBox(width: 15),
                          const Text(
                            "Email: ",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text(state.email ?? ""),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              );
            },
          ),
          BlocBuilder<AuthBloc, AuthState>(
            builder: (context, state) {
              return ElevatedButton(
                onPressed: () => {
                  context.read<AuthBloc>().add(LogOut()),
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Welcome()),
                  ),
                },
                child: const Text("LogOut"),
              );
            },
          ),

          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              handleProfile();
            },
            child: Text("Remind me in 5 min"),
          ),
        ],
      ),
    );
  }
}
