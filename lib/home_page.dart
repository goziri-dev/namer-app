import 'package:material_ui/material_ui.dart';
import 'package:namer_app/features/favorites/like_button.dart';
import 'package:namer_app/features/generate_word/word_display_card.dart';
import 'package:namer_app/features/generate_word/next_word_button.dart';
import 'package:namer_app/features/generate_word/word_state.dart';
import 'package:provider/provider.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final wordState = context.watch<WordState>();

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            WordDisplayCard(pair: wordState.current),
            const SizedBox(height: 10),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                LikeButton(pair: wordState.current),
                const SizedBox(width: 10),
                const NextWordButton(),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
