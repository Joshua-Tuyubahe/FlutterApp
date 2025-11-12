import 'package:flutter/material.dart'; 
import '../models/user_model.dart'; 
import '../services/api_service.dart'; 
 
class UserForm extends StatefulWidget { 
  final User? user; 
 
  const UserForm({super.key, this.user}); 
 
  @override 
  State<UserForm> createState() => _UserFormState(); 
} 
 
class _UserFormState extends State<UserForm> { 
  final _formKey = GlobalKey<FormState>(); 
  final ApiService apiService = ApiService(); 
 
  late TextEditingController nameController; 
  late TextEditingController emailController; 
  late TextEditingController phoneController; 
 
  @override 
  void initState() { 
    super.initState(); 
    nameController = TextEditingController(text: widget.user?.name ?? ''); 
    emailController = TextEditingController(text: widget.user?.email ?? 
''); 
    phoneController = TextEditingController(text: widget.user?.phone ?? 
''); 
  } 
 
  void saveUser() async { 
    if (_formKey.currentState!.validate()) { 
      bool success; 
      if (widget.user == null) { 
        success = await apiService.createUser( 
          nameController.text, 
          emailController.text, 
          phoneController.text, 
        ); 
      } else { 
        success = await apiService.updateUser( 
          widget.user!.id, 
          nameController.text, 
          emailController.text, 
          phoneController.text, 
        ); 
      } 
 
      if (success) { 
        Navigator.pop(context); 
      } else { 
        ScaffoldMessenger.of(context).showSnackBar( 
          const SnackBar(content: Text('Operation failed!')), 
        ); 
      } 
    } 
  } 
 
  @override 
  Widget build(BuildContext context) { 
    return Scaffold( 
      appBar: AppBar( 
        title: Text(widget.user == null ? 'Add User' : 'Edit User'), 
      ), 
      body: Padding( 
        padding: const EdgeInsets.all(16.0), 
        child: Form( 
          key: _formKey, 
          child: Column( 
            children: [ 
              TextFormField( 
                controller: nameController, 
                decoration: const InputDecoration(labelText: 'Name'), 
                validator: (value) => 
                    value!.isEmpty ? 'Please enter name' : null, 
              ), 
              TextFormField( 
                controller: emailController, 
                decoration: const InputDecoration(labelText: 'Email'), 
                validator: (value) => 
                    value!.isEmpty ? 'Please enter email' : null, 
              ), 
              TextFormField( 
                controller: phoneController, 
                decoration: const InputDecoration(labelText: 'Phone'), 
                validator: (value) => 
                    value!.isEmpty ? 'Please enter phone' : null, 
              ), 
              const SizedBox(height: 20), 
              ElevatedButton( 
                onPressed: saveUser, 
                child: Text(widget.user == null ? 'Create' : 'Update'), 
              ), 
            ], 
          ), 
        ), 
      ), 
    ); 
  } 
} 