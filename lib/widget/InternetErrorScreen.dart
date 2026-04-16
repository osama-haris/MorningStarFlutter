import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';

import '../services/ConnectivityProvider.dart';
import 'NoInternet.dart';

class InternetErrorScreen extends StatefulWidget {
  final Function(bool) onInternetChanged;

  const InternetErrorScreen({required this.onInternetChanged});

  @override
  _InternetErrorScreenState createState() => _InternetErrorScreenState();
}

class _InternetErrorScreenState extends State<InternetErrorScreen> {
  @override
  Widget build(BuildContext context) {
    return Consumer<ConnectivityProvider>(
      builder: (context, model, child) {
        widget.onInternetChanged(model.isOnline);
        return model.isOnline ? SizedBox.shrink() : NoInternet();
      },
    );
  }
}