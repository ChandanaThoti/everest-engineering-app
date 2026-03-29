import 'package:everest_engineering/cubit/auth_cubit.dart';
import 'package:everest_engineering/cubit/auth_cubit_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

class GalleryAccess extends StatelessWidget {
  const GalleryAccess({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileCubit, AuthCubitState>(
      builder: (context, state) {
        return Center(
          child: GestureDetector(
            onTap: () => _showPicker(context),
            child: CircleAvatar(
              radius: 56,
              backgroundColor: Colors.grey.shade300,
              child: state.image == null
                  ? const Icon(Icons.person, size: 60)
                  : ClipOval(
                      child: Image.file(
                        state.image!,
                        width: 112,
                        height: 112,
                        fit: BoxFit.cover,
                      ),
                    ),
            ),
          ),
        );
      },
    );
  }

  void _showPicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (_) {
        return SafeArea(
          child: Wrap(
            children: [
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: const Text('Photo Library'),
                onTap: () {
                  context.read<ProfileCubit>().getImage(ImageSource.gallery);
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo_camera),
                title: const Text('Camera'),
                onTap: () {
                  context.read<ProfileCubit>().getImage(ImageSource.camera);
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
