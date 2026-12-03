import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

enum TurnstileAction {
  login('login'),
  register('register'),
  forgotPassword('forgot_password'),
  resendOtp('resend_otp'),
  createBooking('create_booking');

  const TurnstileAction(this.value);
  final String value;
}

class TurnstileController {
  VoidCallback? _reset;

  void reset() => _reset?.call();
}

class TurnstileWidget extends StatefulWidget {
  const TurnstileWidget({
    super.key,
    required this.siteKey,
    required this.baseUrl,
    required this.action,
    required this.onTokenChanged,
    this.controller,
  });

  final String siteKey;
  final String baseUrl;
  final TurnstileAction action;
  final ValueChanged<String?> onTokenChanged;
  final TurnstileController? controller;

  @override
  State<TurnstileWidget> createState() => _TurnstileWidgetState();
}

class _TurnstileWidgetState extends State<TurnstileWidget> {
  WebViewController? _webViewController;
  String? _statusText;
  bool _verified = false;

  @override
  void initState() {
    super.initState();
    widget.controller?._reset = _handleReset;
    _initWebViewIfSupported();
  }

  @override
  void didUpdateWidget(covariant TurnstileWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      oldWidget.controller?._reset = null;
      widget.controller?._reset = _handleReset;
    }
  }

  @override
  void dispose() {
    if (widget.controller?._reset == _handleReset) {
      widget.controller?._reset = null;
    }
    super.dispose();
  }

  void _initWebViewIfSupported() {
    if (widget.siteKey.trim().isEmpty || WebViewPlatform.instance == null) {
      return;
    }
    final controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..addJavaScriptChannel(
        'NexSpaceTurnstile',
        onMessageReceived: (message) => _onChannelMessage(message.message),
      )
      ..loadHtmlString(_buildHtml(), baseUrl: widget.baseUrl);
    _webViewController = controller;
  }

  void _onChannelMessage(String raw) {
    if (!mounted) return;
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map<String, dynamic>) return;
      final type = decoded['type'];
      if (type == 'token') {
        final token = decoded['token'] as String?;
        setState(() {
          _verified = token != null && token.isNotEmpty;
          _statusText = _verified ? 'Đã xác minh bảo mật' : null;
        });
        widget.onTokenChanged(token);
      } else if (type == 'expired') {
        setState(() {
          _verified = false;
          _statusText = 'Xác minh đã hết hạn, đang làm mới...';
        });
        widget.onTokenChanged(null);
      } else if (type == 'error') {
        setState(() {
          _verified = false;
          _statusText = 'Không thể tải Turnstile, chạm Thử lại';
        });
        widget.onTokenChanged(null);
      }
    } catch (_) {
      // Ignore malformed messages from external webview
    }
  }

  void _handleReset() {
    widget.onTokenChanged(null);
    if (!mounted) return;
    setState(() {
      _verified = false;
      _statusText = null;
    });
    _webViewController?.runJavaScript('window.resetNexSpaceTurnstile?.();');
  }

  String _buildHtml() {
    final safeSiteKey = jsonEncode(widget.siteKey.trim());
    final safeAction = jsonEncode(widget.action.value);
    return '''
<!DOCTYPE html>
<html>
<head>
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <script src="https://challenges.cloudflare.com/turnstile/v0/api.js?render=explicit" async defer></script>
  <style>
    body { margin: 0; padding: 0; display: flex; align-items: center; justify-content: center; background: transparent; }
  </style>
</head>
<body>
  <div id="cf-turnstile"></div>
  <script>
    var widgetId = null;
    function postMsg(payload) {
      if (window.NexSpaceTurnstile) {
        window.NexSpaceTurnstile.postMessage(JSON.stringify(payload));
      }
    }
    window.resetNexSpaceTurnstile = function() {
      if (window.turnstile && widgetId !== null) {
        window.turnstile.reset(widgetId);
      }
    };
    window.addEventListener('load', function() {
      var timer = setInterval(function() {
        if (!window.turnstile) return;
        clearInterval(timer);
        widgetId = window.turnstile.render('#cf-turnstile', {
          sitekey: $safeSiteKey,
          action: $safeAction,
          callback: function(token) { postMsg({ type: 'token', token: token }); },
          'expired-callback': function() { postMsg({ type: 'expired' }); },
          'error-callback': function() { postMsg({ type: 'error' }); }
        });
      }, 100);
    });
  </script>
</body>
</html>
''';
  }

  @override
  Widget build(BuildContext context) {
    if (widget.siteKey.trim().isEmpty) {
      return const SizedBox.shrink();
    }
    if (_webViewController == null) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          border: Border.all(
            color: Theme.of(context).colorScheme.outlineVariant,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Row(
          children: [
            Icon(Icons.verified_user_outlined, size: 18),
            SizedBox(width: 8),
            Expanded(
              child: Text(
                'Cloudflare Turnstile hoạt động trên thiết bị hỗ trợ WebView',
                style: TextStyle(fontSize: 12),
              ),
            ),
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 74,
          child: WebViewWidget(controller: _webViewController!),
        ),
        if (_statusText != null)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Row(
              children: [
                Icon(
                  _verified ? Icons.check_circle_outline : Icons.info_outline,
                  size: 14,
                ),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    _statusText!,
                    style: const TextStyle(fontSize: 12),
                  ),
                ),
                TextButton(
                  onPressed: _handleReset,
                  child: const Text('Thử lại'),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
