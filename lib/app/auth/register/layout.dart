import 'package:empireone/_static/lib.dart';
import 'package:flutter/material.dart';

class RegistrationLayout extends StatefulWidget {
  const RegistrationLayout({super.key});

  @override
  State<RegistrationLayout> createState() => _RegistrationLayoutState();
}

class _RegistrationLayoutState extends State<RegistrationLayout> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('OTP Verification'),
        backgroundColor: primaryColor, // Correct hex color
        foregroundColor: Colors.white,
      ),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(backgroundImage), // Your image path
            fit: BoxFit.cover, // Adjust as needed (cover, contain, fill, etc.)
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20),
              HorizontalStepperDemo(),
            ],
          ),
        ),
      ),
    );
  }
}

class HorizontalStepperDemo extends StatefulWidget {
  const HorizontalStepperDemo({Key? key}) : super(key: key);

  @override
  _HorizontalStepperDemoState createState() => _HorizontalStepperDemoState();
}

class _HorizontalStepperDemoState extends State<HorizontalStepperDemo> {
  int currentStep = 0;

  final List<String> steps = [
    'Personal Info',
    'Credentials',
    'OTP Verification',
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: List.generate(steps.length * 2 - 1, (index) {
                  if (index.isEven) {
                    int stepIndex = index ~/ 2;
                    bool isActive = stepIndex == currentStep;
                    bool isCompleted = stepIndex < currentStep;
                    return _buildStepCircle(stepIndex, isActive, isCompleted);
                  } else {
                    // connector line between steps
                    bool isActive = (index ~/ 2) < currentStep;
                    return _buildLine(isActive);
                  }
                }),
              ),
              const SizedBox(height: 16),
              // Step labels
              Row(
                mainAxisSize: MainAxisSize.min,
                children: steps
                    .map((label) => SizedBox(
                          width: 120, // increased width for labels
                          child: Text(
                            label,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.white,
                            ),
                          ),
                        ))
                    .toList(),
              ),
            ],
          ),
          const SizedBox(height: 32),
          // Buttons to move between steps
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              ElevatedButton(
                onPressed: currentStep > 0
                    ? () => setState(() => currentStep--)
                    : null,
                child: const Text('Back'),
              ),
              const SizedBox(width: 16),

              // Show "Next" or "Finish" depending on current step
              currentStep < steps.length - 1
                  ? ElevatedButton(
                      onPressed: () => setState(() => currentStep++),
                      child: const Text('Next'),
                    )
                  : ElevatedButton(
                      onPressed: () {
                        // TODO: handle finish action here
                        showDialog(
                          context: context,
                          builder: (_) => AlertDialog(
                            title: const Text("Done"),
                            content:
                                const Text("You have completed all steps!"),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: const Text("OK"),
                              ),
                            ],
                          ),
                        );
                      },
                      child: const Text('Finish'),
                    ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStepCircle(int index, bool isActive, bool isCompleted) {
    return Container(
      width: 40, // increased circle size
      height: 40,
      decoration: BoxDecoration(
        color: isCompleted
            ? primaryColor // replace with your `primaryColor` if defined
            : (isActive ? Colors.blue : Colors.grey[300]),
        shape: BoxShape.circle,
      ),
      child: Center(
        child: isCompleted
            ? const Icon(Icons.check, color: Colors.white, size: 20)
            : Text(
                '${index + 1}',
                style: TextStyle(
                  color: isActive ? Colors.white : Colors.black54,
                  fontWeight: FontWeight.bold,
                ),
              ),
      ),
    );
  }

  Widget _buildLine(bool isActive) {
    return Container(
      width: 80, // increased connector line width
      height: 4,
      color: isActive ? Colors.blue : Colors.grey[300],
    );
  }
}
