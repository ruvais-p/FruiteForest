import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Temporary test page to preview all 20 state images.
/// Set this as `home:` in main.dart to test.
class StateTestPage extends StatefulWidget {
  const StateTestPage({super.key});

  @override
  State<StateTestPage> createState() => _StateTestPageState();
}

class _StateTestPageState extends State<StateTestPage> {
  int currentState = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('State $currentState / 20'),
        centerTitle: true,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: SvgPicture.asset(
                'assets/state_images/state_$currentState.svg',
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: currentState > 1
                      ? () => setState(() => currentState--)
                      : null,
                  child: const Text('← Previous'),
                ),
                Text(
                  'State $currentState',
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                ElevatedButton(
                  onPressed: currentState < 20
                      ? () => setState(() => currentState++)
                      : null,
                  child: const Text('Next →'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
