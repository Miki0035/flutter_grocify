import 'package:appwrite/appwrite.dart';
import 'package:grocify/config/env/env.dart';

class AppwriteService {
  late final Client client;
  late final Account account;

  AppwriteService() {
    client = Client().setEndpoint(Env.endpoint).setProject(Env.projectId);
    account = Account(client);
  }
}
