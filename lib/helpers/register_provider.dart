
import 'package:med_ex/provider/all_provider.dart';
import 'package:med_ex/provider/dropdown_provider.dart';
import 'package:provider/provider.dart';

var providers = [
  ChangeNotifierProvider<AllProviders>(create: ((context) => AllProviders())),
  ChangeNotifierProvider<DropdownProviders>(
    create: ((context) => DropdownProviders()),
  ),
];
