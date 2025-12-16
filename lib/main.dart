import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_instagram_clone/app.dart';
import 'package:flutter_instagram_clone/config/firebase_options.dart';
import 'package:flutter_instagram_clone/custom_code/actions/upload_supabase_token.dart'
    as actions;
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  // Initialize Supabase
  await Supabase.initialize(
    url: 'https://llzvglgxohltercayvxq.supabase.co',
    anonKey: 'sb_publishable_QwFSZB_q4ffkYHVSHet6EQ_AZy8zHS2',
  );
  //final custom action code
  await actions.updateSupabaseToken();

  runApp(MyApp());
}
