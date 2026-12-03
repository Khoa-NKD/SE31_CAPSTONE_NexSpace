import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:webview_flutter/webview_flutter.dart';

class PayosWebViewPage extends StatefulWidget {
  const PayosWebViewPage({super.key, required this.checkoutUrl});

  final String checkoutUrl;

  @override
  State<PayosWebViewPage> createState() => _PayosWebViewPageState();
}

class _PayosWebViewPageState extends State<PayosWebViewPage> {
  WebViewController? _controller;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    if (WebViewPlatform.instance != null) {
      final ctrl = WebViewController();
      ctrl
        ..setJavaScriptMode(JavaScriptMode.unrestricted)
        ..setNavigationDelegate(
          NavigationDelegate(
            onPageStarted: (_) {
              if (mounted) setState(() => _isLoading = true);
            },
            onPageFinished: (_) {
              if (mounted) setState(() => _isLoading = false);
            },
            onNavigationRequest: (req) {
              if (req.url.contains('/workspaces/confirmation') ||
                  req.url.contains('status=PAID')) {
                Navigator.of(context).pop(true);
                return NavigationDecision.prevent;
              }
              if (req.url.contains('/workspaces/review') ||
                  req.url.contains('cancel=true')) {
                Navigator.of(context).pop(false);
                return NavigationDecision.prevent;
              }
              return NavigationDecision.navigate;
            },
          ),
        )
        ..loadRequest(Uri.parse(widget.checkoutUrl));
      _controller = ctrl;
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = _controller;
    return Scaffold(
      appBar: AppBar(title: const Text('Cổng thanh toán PayOS')),
      body: controller == null
          ? _ExternalPayosFallback(checkoutUrl: widget.checkoutUrl)
          : Stack(
              children: [
                WebViewWidget(controller: controller),
                if (_isLoading) const LinearProgressIndicator(),
              ],
            ),
    );
  }
}

class _ExternalPayosFallback extends StatelessWidget {
  const _ExternalPayosFallback({required this.checkoutUrl});

  final String checkoutUrl;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.open_in_browser, size: 48),
            const SizedBox(height: 12),
            const Text(
              'Trình duyệt nhúng không khả dụng trên nền tảng này. Mở cổng PayOS bằng trình duyệt ngoài:',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: () async {
                final uri = Uri.tryParse(checkoutUrl);
                if (uri != null) {
                  await launchUrl(uri, mode: LaunchMode.externalApplication);
                }
                if (context.mounted) Navigator.of(context).pop(true);
              },
              icon: const Icon(Icons.open_in_new),
              label: const Text('Mở cổng PayOS'),
            ),
          ],
        ),
      ),
    );
  }
}
