import 'package:flutter/material.dart';
import 'package:flutter_gricplant_project_ui/pages/home_page.dart';

class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        minimum: const EdgeInsets.all(16),
        child: Center(
          child: Column(
            children: [
              Spacer(),

              // Image
              Image.asset('assets/onboarding.png', width: 380),

              Spacer(),

              //
              Text(
                "Welcome to Gricplant",
                style: Theme.of(
                  context,
                ).textTheme.titleLarge!.copyWith(fontWeight: FontWeight.bold),
              ),

              //
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Text(
                  "Discover the best plants for your home and garden with our app.",
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),

              FilledButton.tonalIcon(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => HomePage()),
                  );
                },
                icon: const Icon(Icons.login),
                label: const Text("Continue with Google "),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
