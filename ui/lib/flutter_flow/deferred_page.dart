import 'package:flutter/material.dart';

/// Shares an in-flight download and remembers successful loads across visits.
class FFDeferredPageLoader {
  FFDeferredPageLoader(this._loadLibrary);

  final Future<void> Function() _loadLibrary;
  Future<void>? _pending;
  bool isLoaded = false;

  Future<void> load() => _pending ??= Future<void>.sync(_loadLibrary).then(
        (_) {
          isLoaded = true;
        },
        onError: (Object error, StackTrace stackTrace) {
          _pending = null;
          Error.throwWithStackTrace(error, stackTrace);
        },
      );
}

/// Keeps downloads out of build and mounts the actual page only after loading.
class FFDeferredPage extends StatefulWidget {
  const FFDeferredPage({
    super.key,
    required this.loader,
    required this.builder,
    required this.reload,
  });

  final FFDeferredPageLoader loader;
  final WidgetBuilder builder;
  final VoidCallback reload;

  @override
  State<FFDeferredPage> createState() => _FFDeferredPageState();
}

class _FFDeferredPageState extends State<FFDeferredPage> {
  Object? _error;
  int _attempt = 0;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void didUpdateWidget(FFDeferredPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.loader != widget.loader) {
      _error = null;
      _load();
    }
  }

  Future<void> _load() async {
    final attempt = ++_attempt;
    if (widget.loader.isLoaded) return;
    try {
      await widget.loader.load();
      if (mounted && attempt == _attempt) setState(() {});
    } catch (error) {
      if (mounted && attempt == _attempt)
        setState(() {
          _error = error;
        });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.loader.isLoaded) return widget.builder(context);
    return Material(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: Center(
        child: _error == null
            ? const CircularProgressIndicator()
            : Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'Unable to load this page. Check your connection and try again.',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    Wrap(
                      spacing: 12,
                      children: [
                        TextButton(
                          onPressed: () {
                            setState(() {
                              _error = null;
                            });
                            _load();
                          },
                          child: const Text('Retry'),
                        ),
                        TextButton(
                          onPressed: widget.reload,
                          child: const Text('Reload app'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}
