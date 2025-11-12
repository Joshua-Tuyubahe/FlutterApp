import 'package:flutter/material.dart'; 
import '../models/user_model.dart'; 
import '../services/api_service.dart'; 
import 'user_form.dart'; 
 
class HomePage extends StatefulWidget { 
  const HomePage({super.key}); 
 
  @override 
  State<HomePage> createState() => _HomePageState(); 
} 
 
class _HomePageState extends State<HomePage> { 
  final ApiService apiService = ApiService(); 
  late Future<List<User>> usersFuture; 
 
  @override 
  void initState() { 
    super.initState(); 
    usersFuture = apiService.getUsers(); 
  } 
 
  void refreshUsers() { 
    setState(() { 
      usersFuture = apiService.getUsers(); 
    }); 
  } 
 
  void deleteUser(String id) async { 
    await apiService.deleteUser(id); 
    refreshUsers(); 
  } 
 
  @override 
  Widget build(BuildContext context) { 
    return Scaffold( 
      appBar: AppBar( 
        title: const Text('Flutter CRUD with MySQL'), 
      ), 
      body: FutureBuilder<List<User>>( 
        future: usersFuture, 
        builder: (context, snapshot) { 
          if (snapshot.connectionState == ConnectionState.waiting) { 
            return const Center(child: CircularProgressIndicator()); 
          } else if (snapshot.hasError) { 
            return Center(child: Text('Error: ${snapshot.error}')); 
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) { 
            return const Center(child: Text('No users found')); 
          } else { 
            final users = snapshot.data!; 
            return ListView.builder( 
              itemCount: users.length, 
              itemBuilder: (context, index) { 
                final user = users[index]; 
                return Card( 
                  child: ListTile( 
                    title: Text(user.name), 
                    subtitle: Text('${user.email}\n${user.phone}'), 
                    isThreeLine: true, 
                    trailing: Row( 
                      mainAxisSize: MainAxisSize.min, 
                      children: [ 
                        IconButton( 
                          icon: const Icon(Icons.edit, color: Colors.blue), 
                          onPressed: () async { 
                            await Navigator.push( 
                              context, 
                              MaterialPageRoute( 
                                builder: (context) => UserForm(user: user), 
                              ), 
                            ); 
                            refreshUsers(); 
                          }, 
                        ), 
                        IconButton( 
                          icon: const Icon(Icons.delete, color: 
Colors.red), 
                          onPressed: () => deleteUser(user.id), 
                        ), 
                      ], 
                    ), 
                  ), 
                ); 
              }, 
            ); 
          } 
        }, 
      ), 
      floatingActionButton: FloatingActionButton( 
        onPressed: () async { 
          await Navigator.push( 
            context, 
            MaterialPageRoute(builder: (context) => const UserForm()), 
          ); 
          refreshUsers(); 
        }, 
        child: const Icon(Icons.add), 
      ), 
    ); 
  } 
} 
 
