import 'package:flutter/material.dart';
import 'package:myportfolio_mobile/screens/education_form.dart';
import 'package:myportfolio_mobile/screens/education_list_screen.dart';
import 'package:myportfolio_mobile/screens/project_form.dart';
import 'package:myportfolio_mobile/screens/project_list_screen.dart';
import 'package:myportfolio_mobile/widgets/auth_guard.dart';
import 'package:myportfolio_mobile/widgets/project_card.dart';

class ItemCard extends StatelessWidget {
  final ItemHomepage item;

  const ItemCard(this.item, {super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: item.color,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: () async {
          final navigator = Navigator.of(context);

          if (item.name == "Look Education") {
            navigator.push(
              MaterialPageRoute(builder: (_) => const EducationListScreen()),
            );
          } else if (item.name == "Add Education") {
            final allowed = await ensureLoggedIn(context);
            if (!allowed) return;
            navigator.push(
              MaterialPageRoute(builder: (_) => const EducationFormPage()),
            );
          } else if (item.name == "Look Project") {
            navigator.push(
              MaterialPageRoute(builder: (_) => const ProjectListScreen()),
            );
          } else if (item.name == "Add Project") {
            final allowed = await ensureLoggedIn(context);
            if (!allowed) return;
            navigator.push(
              MaterialPageRoute(builder: (_) => const ProjectFormPage()),
            );
          }
        },
        child: Container(
          padding: const EdgeInsets.all(8),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  item.icon,
                  color: Colors.white,
                  size: 30.0,
                ),
                const Padding(padding: EdgeInsets.all(3)),
                Text(
                  item.name,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}