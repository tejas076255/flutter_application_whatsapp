import 'package:flutter/material.dart';

class CallsPage extends StatelessWidget {
  const CallsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.only(top: 10, left: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /* ===== TOP BAR ===== */
            Row(
              children: [
                const Text(
                  "Calls",
                  style: TextStyle(fontSize: 20, color: Colors.white),
                ),
                const Spacer(),
                Image.asset("assets/find.png",
                    color: Colors.white, height: 20, width: 25),
                const SizedBox(width: 25),
                Image.asset("assets/menu.png",
                    color: Colors.white, height: 20, width: 25),
              ],
            ),

            const SizedBox(height: 10),

            const Text(
              "Recent",
              style: TextStyle(color: Colors.white70),
            ),

            const SizedBox(height: 10),

            Expanded(
              child: ListView(
                children: const [
                  CallTile(name: "Alex"),
                  CallTile(name: "Leo"),
                  CallTile(name: "Same"),
                  CallTile(name: "Jude"),
                  CallTile(name: "Jack"),
                  CallTile(name: "Johnthan"),
                  CallTile(name: "Will"),
                  CallTile(name: "John"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CallTile extends StatelessWidget {
  final String name;
  const CallTile({required this.name, super.key});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Image.asset("assets/Man.png"),
      title: Text(name, style: const TextStyle(color: Colors.white)),
      trailing: Image.asset(
        "assets/icon/call.png",
        color: Colors.white,
        height: 30,
        width: 35,
      ),
    );
  }
}