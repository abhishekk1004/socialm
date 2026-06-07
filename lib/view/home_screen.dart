import 'package:classko/model/user_model.dart';
import 'package:classko/viewmodel/user_view_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<UserViewModel>().getAllUser();
    });
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<UserViewModel>();
    return Scaffold(
      appBar: AppBar(
        title: const Text("Home Screen"),
      ),
      body: vm.loading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: Column(
                children: [
                  if (vm.allUsers == null || vm.allUsers!.isEmpty)
                    const Center(child: Text("No users found"))
                  else
                    ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: vm.allUsers!.length,
                        itemBuilder: (context, index) {
                          final data = vm.allUsers![index];
                          return ListTile(
                            leading: CircleAvatar(
                              child: Text(data.name[0]),
                            ),
                            title: Text(data.name),
                            subtitle: Text(data.email),
                            trailing: IconButton(
                              icon: const Icon(Icons.delete),
                              onPressed: () {
                                vm.deleteUser(data.id);
                              },
                            ),
                          );
                        })
                ],
              ),
            ),
    );
  }
}
