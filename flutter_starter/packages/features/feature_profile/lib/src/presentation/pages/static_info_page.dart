import 'package:flutter/material.dart';

enum StaticInfoKind { about, privacy, terms }

class StaticInfoPage extends StatelessWidget {
  const StaticInfoPage({super.key, required this.kind});

  final StaticInfoKind kind;

  @override
  Widget build(BuildContext context) {
    final (title, sections) = switch (kind) {
      StaticInfoKind.about => (
        'Giới thiệu NexSpace',
        const [
          (
            'Nền tảng đặt không gian làm việc thông minh',
            'NexSpace kết nối học viên, freelancer và doanh nghiệp với hệ thống không gian làm việc chia sẻ, phòng họp và bàn làm việc linh hoạt.',
          ),
          (
            'Trải nghiệm đồng bộ Web & Mobile',
            'Mọi thông tin đặt chỗ, giữ chỗ theo thời gian thực, thanh toán VietQR qua PayOS và mã QR Check-in thông minh được đồng bộ tức thì.',
          ),
        ],
      ),
      StaticInfoKind.privacy => (
        'Chính sách bảo mật',
        const [
          (
            'Dữ liệu tài khoản',
            'NexSpace chỉ thu thập thông tin cần thiết để xác thực tài khoản, xử lý đặt chỗ và hỗ trợ khách hàng.',
          ),
          (
            'Lưu trữ bảo mật',
            'Phiên đăng nhập và token được mã hoá trên thiết bị bằng Secure Storage và truyền tải qua kết nối HTTPS.',
          ),
        ],
      ),
      StaticInfoKind.terms => (
        'Điều khoản dịch vụ',
        const [
          (
            'Quy định đặt chỗ & giữ chỗ',
            'Thời gian giữ chỗ tạm thời có hiệu lực theo đồng hồ máy chủ. Đơn đặt chỗ quá hạn thanh toán sẽ được giải phóng tự động.',
          ),
          (
            'Chính sách huỷ & hoàn tiền',
            'Mức hoàn tiền áp dụng theo chính sách thời gian huỷ của từng không gian làm việc.',
          ),
        ],
      ),
    };

    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: ListView.separated(
        padding: const EdgeInsets.all(20),
        itemCount: sections.length,
        separatorBuilder: (_, _) => const SizedBox(height: 16),
        itemBuilder: (context, index) {
          final (heading, body) = sections[index];
          return Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(heading, style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 8),
                  Text(body, style: Theme.of(context).textTheme.bodyMedium),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
