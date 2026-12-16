import 'package:english_words/english_words.dart';
import 'package:material_ui/material_ui.dart';

class WordDisplayCard extends StatelessWidget {
  const WordDisplayCard({super.key, required this.pair});

  final WordPair pair;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.textTheme.displayMedium!.copyWith(
      color: theme.colorScheme.onPrimary,
    );

    return Card(
      color: theme.colorScheme.primary,
      elevation: 10,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Text.rich(
          TextSpan(
            style: style,
            children: [
              TextSpan(
                text: pair.first,
                style: const TextStyle(fontWeight: FontWeight.w300),
              ),
              TextSpan(
                text: pair.second,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
          semanticsLabel: '${pair.first} ${pair.second}',
        ),
      ),
    );
  }
}
