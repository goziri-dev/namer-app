import 'package:material_ui/material_ui.dart';
import 'package:namer_app/features/generate_word/word_state.dart';
import 'package:provider/provider.dart';

class NextWordButton extends StatelessWidget {
  const NextWordButton({super.key});

  @override
  Widget build(BuildContext context) {
    final wordState = context.read<WordState>();

    return ElevatedButton(
      onPressed: wordState.getNext,
      child: const Text('Next'),
    );
  }
}
