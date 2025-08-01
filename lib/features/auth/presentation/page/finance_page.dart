import 'package:flutter/material.dart';

class FinancePage extends StatelessWidget {
  const FinancePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          Expanded(
            child: Column(
              children: [
                Container(
                  height: MediaQuery.of(context).size.height * 0.25,
                  color: Colors.white,
                  child: Center(child: Text('Sidebar')),
                ),
                Expanded(
                  child: Container(
                    color: Colors.blue,
                    child: Center(child: Text('Finance Page')),
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: MediaQuery.of(context).size.width * 0.25,
            color: Colors.white,
            child: Center(child: Text('Sidebar')),
          ),
        ],
      ),
    );
  }
}
