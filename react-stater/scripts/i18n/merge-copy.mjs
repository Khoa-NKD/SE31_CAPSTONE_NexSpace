import fs from 'node:fs';
const root = 'src/lib/i18n/';
const base = JSON.parse(fs.readFileSync(`${root}ui-base.json`, 'utf8'));
const parts = ['ui-part-1.json', 'ui-part-2.json', 'ui-errors-1.json', 'ui-errors-2.json']
  .map((name) => JSON.parse(fs.readFileSync(root + name, 'utf8')));
const pairs = Object.assign({}, base, ...parts.map((part) => part.pairs), {
  Save: 'Lưu', Cancel: 'Hủy', Active: 'Đang hoạt động', Inactive: 'Ngưng hoạt động',
  Status: 'Trạng thái', Pending: 'Đang chờ', Approved: 'Đã duyệt', Rejected: 'Đã từ chối',
  Name: 'Tên', Overview: 'Tổng quan', Settings: 'Cài đặt',
  'First Name': 'Tên', 'Last Name': 'Họ', 'First name': 'Tên', 'Last name': 'Họ',
  'First name:': 'Tên:', 'Last name:': 'Họ:',
  Showing: 'Hiển thị', of: 'trên', Verified: 'Đã xác thực', 'Status:': 'Trạng thái:',
  'Active and bookable': 'Đang hoạt động và nhận đặt chỗ', Completed: 'Hoàn thành',
  'Loading...': 'Đang tải...', 'Created by:': 'Tài khoản khởi tạo:', Next: 'Tiếp',
  'Booking ID:': 'Mã đơn:', 'Confirm reservation hold cancellation': 'Xác nhận hủy phiên giữ chỗ',
  'The start time cannot be in the past.': 'Thời gian bắt đầu không được ở quá khứ',
  'This resource does not belong to the workspace.': 'Vị trí không thuộc không gian.',
  slider: 'Thanh trượt', breadcrumb: 'Điều hướng đường dẫn', pagination: 'Phân trang',
  'Read the entire agreement and confirm consent before requesting or entering a signing code.':
    'Vui lòng đọc hết hợp đồng và xác nhận đồng ý trước khi yêu cầu hoặc nhập mã OTP để ký.',
  'The agreement version changed. Reload and read the current agreement.':
    'Phiên bản hợp đồng đã thay đổi. Vui lòng tải lại và đọc bản hợp đồng hiện tại.',
  'Wait 60 seconds before requesting another code': 'Vui lòng đợi 60 giây trước khi yêu cầu mã mới',
  'Email code limit reached. Try again after the one-hour window.':
    'Đã đạt giới hạn gửi mã OTP. Vui lòng thử lại sau một giờ.'
});
for (const [key, value] of Object.entries(pairs)) {
  if (!key.trim() || typeof value !== 'string' || !value.trim()) throw new Error('Invalid UI translation.');
}
const entities = { amp: '&', lt: '<', gt: '>', quot: '"', apos: "'", nbsp: ' ', mdash: '—', ndash: '–', hellip: '…', rarr: '→', larr: '←', copy: '©', reg: '®', trade: '™', ldquo: '“', rdquo: '”', lsquo: '‘', rsquo: '’', bull: '•', times: '×', middot: '·' };
const decode = (text) => text.replace(/&([a-z]+);/gi, (match, name) => entities[name] ?? match);
const normalized = Object.fromEntries(Object.entries(pairs).map(([key, value]) => [decode(key).replace(/\s+/g, ' ').trim(), decode(value)]));
fs.writeFileSync(`${root}ui-copy.json`, JSON.stringify(Object.fromEntries(Object.entries(normalized).sort(([a], [b]) => a.localeCompare(b))), null, 2));
console.log(JSON.stringify({ pairs: Object.keys(normalized).length }));
