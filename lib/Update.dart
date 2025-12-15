import 'package:flutter/material.dart';

class UpdatePage extends StatelessWidget {
  const UpdatePage({super.key});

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
                  "Updates",
                  style: TextStyle(fontSize: 20, color: Colors.white),
                ),
                const Spacer(),
                Image.asset("assets/find.png",
                    color: Colors.white, height: 25, width: 20),
                const SizedBox(width: 15),
                Image.asset("assets/menu.png",
                    color: Colors.white, height: 25, width: 20),
              ],
            ),

            const SizedBox(height: 10),

            const Text(
              "Status",
              style: TextStyle(fontSize: 20, color: Colors.white),
            ),

            ListTile(
              leading: Image.asset("assets/Man.png"),
              title: const Text("Add status",
                  style: TextStyle(color: Colors.white)),
            ),

            const Text(
              "Recent updates",
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),

            Expanded(
              child: ListView(
                children: const [
                  UpdateTile(name: "Alex"),
                  UpdateTile(name: "John"),
                  UpdateTile(name: "Jack"),
                  UpdateTile(name: "David"),
                  UpdateTile(name: "Jude"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class UpdateTile extends StatelessWidget {
  final String name;
  const UpdateTile({required this.name, super.key});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Image.asset("assets/Man.png"),
      title: Text(name, style: const TextStyle(color: Colors.white)),
    );
  }
}