import 'package:flutter/material.dart';
import 'package:quran_app/core/theme/app_theme.dart';

class SearchBarWidget extends StatefulWidget {
  final ValueChanged<String> onChanged;
  final String initialValue;

  const SearchBarWidget({
    super.key,
    required this.onChanged,
    this.initialValue = '',
  });

  @override
  State<SearchBarWidget> createState() => _SearchBarWidgetState();
}

class _SearchBarWidgetState extends State<SearchBarWidget> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialValue);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
      child: TextField(
        controller: _controller,
        onChanged: (value) {
          widget.onChanged(value);
          setState(() {});
        },
        style: TextStyle(
          color: Theme.of(context).brightness == Brightness.dark
              ? AppTheme.textPrimaryColor
              : const Color(0xFF1E2826),
        ),
        decoration: InputDecoration(
          hintText: 'Search by English or Arabic name...',
          prefixIcon: const Icon(
            Icons.search,
            color: AppTheme.textSecondaryColor,
          ),
          suffixIcon: _controller.text.isNotEmpty
              ? IconButton(
                  icon: const Icon(
                    Icons.clear,
                    color: AppTheme.textSecondaryColor,
                  ),
                  onPressed: () {
                    _controller.clear();
                    widget.onChanged('');
                    setState(() {});
                  },
                )
              : null,
        ),
      ),
    );
  }
}
