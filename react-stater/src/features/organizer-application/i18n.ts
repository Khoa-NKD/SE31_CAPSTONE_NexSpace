import { translateUiText } from '@/lib/ui-translation';

/** English source messages remain stable; user-entered content is never translated. */
export const organizerVietnamese: Record<string, string> = {
  'Enter the full name on the identity card. Missing accents are accepted; supplied accents must match the card.':
    'Nhập đầy đủ họ tên trên CCCD. Có thể nhập không dấu hoặc thiếu dấu; dấu đã nhập phải đúng với CCCD.',
  'The back MRZ has no accents. Add the matching front photo or a readable QR to verify the entered accents.':
    'Dòng MRZ mặt sau không có dấu. Vui lòng bổ sung mặt trước cùng CCCD hoặc QR đọc được để xác minh dấu trong họ tên.',
  'Enter a valid Vietnamese mobile or landline number (0… or +84…).':
    'Nhập đúng số điện thoại di động hoặc cố định Việt Nam, bắt đầu bằng 0 hoặc +84, đúng đầu số và số chữ số.',
  'The agreement has not been signed': 'Hợp đồng chưa được ký xác nhận.',
  'Organizer access could not be activated': 'Chưa thể kích hoạt quyền Organizer. Vui lòng thử lại.',
  'The agreement already has the correct platform name and address':
    'Hợp đồng đã có đúng tên người đại diện và địa chỉ nền tảng; không cần phụ lục đính chính.',
  'Managed agreements are not enabled':
    'Chưa bật phát hành hợp đồng chính thức. Liên hệ quản trị viên.',
  'This addendum is not available for signing':
    'Phụ lục này hiện chưa thể ký bằng tài khoản của bạn.',
  'The addendum version changed. Reload and read it again.':
    'Phiên bản phụ lục đã thay đổi. Tải lại và đọc nội dung mới.',
  'This correction cannot change the platform legal entity, tax ID or title':
    'Phụ lục đính chính này không được thay đổi tên pháp nhân, mã số thuế hoặc chức danh đại diện nền tảng.',
  'A signed managed agreement and approved profile are required for a correction':
    'Chỉ phát hành phụ lục khi hợp đồng chính thức đã ký và hồ sơ đã được duyệt.',
  'Contract addendum not found': 'Không tìm thấy phụ lục hợp đồng.',
  'Wait 60 seconds before requesting another code':
    'Vui lòng chờ 60 giây trước khi yêu cầu mã mới.',
  'Email code limit reached. Try again after the one-hour window.':
    'Đã đạt giới hạn 5 lần gửi mã trong một giờ. Vui lòng thử lại sau.',
  'The email code has expired. Request a new code.': 'Mã OTP đã hết hạn. Vui lòng yêu cầu mã mới.',
  'This code is locked after five incorrect attempts. Request a new code.':
    'Mã đã bị khóa sau 5 lần nhập sai. Vui lòng yêu cầu mã mới.',
  'Confirm your authority and agreement before signing':
    'Vui lòng xác nhận đồng ý nội dung và thẩm quyền đại diện trước khi ký.',
  'Could not send the confirmation email. Try again later.':
    'Chưa gửi được email xác nhận. Vui lòng thử lại sau.',
  'Contract integrity check failed':
    'Nội dung PDF không khớp bản đã phát hành. Vui lòng liên hệ quản trị viên.',
  'The signed agreement reference changed':
    'Bản hợp đồng được phụ lục tham chiếu đã thay đổi. Vui lòng liên hệ quản trị viên.',
  'View your approved application, cooperation agreement and verification documents.':
    'Tra cứu hồ sơ đã duyệt, hợp đồng hợp tác và giấy tờ xác minh của bạn.',
  'Application overview': 'Tổng quan hồ sơ',
  'Application sections': 'Các mục trong hồ sơ',
  'Cooperation agreement': 'Hợp đồng hợp tác',
  'Uploaded documents': 'Giấy tờ đã tải lên',
  'Refresh application record': 'Làm mới hồ sơ',
  'Read-only': 'Chỉ xem',
  'Upload requested documents': 'Bổ sung giấy tờ theo yêu cầu',
  'Upload requested replacement': 'Tải lên bản bổ sung',
  'Only replace the documents requested by the administrator.':
    'Chỉ thay những giấy tờ được quản trị viên yêu cầu.',
  'Document uploaded. Your draft has not been submitted.':
    'Đã tải giấy tờ lên. Hồ sơ vẫn là bản nháp, chưa gửi xét duyệt.',
  'Drop a file here or click to browse': 'Kéo thả tệp vào đây hoặc bấm để chọn',
  'Choose one verification document at a time.': 'Mỗi lần chỉ chọn một tệp giấy tờ.',
  'Awaiting agreement': 'Chờ xác nhận hợp đồng',
  'Your documents have been reviewed. Read and confirm the agreement to activate Organizer access.':
    'Giấy tờ đã được kiểm tra. Vui lòng đọc và xác nhận hợp đồng để kích hoạt quyền Organizer.',
  'Only replace the documents requested by the administrator, then resubmit. Business information is read-only.':
    'Chỉ thay giấy tờ được quản trị viên yêu cầu rồi gửi lại. Thông tin doanh nghiệp chỉ được xem.',
  'Only the requested document replacements will be sent for review. Business information remains unchanged. Uploads will be locked after resubmission.':
    'Chỉ gửi lại các giấy tờ đã thay theo yêu cầu. Thông tin doanh nghiệp giữ nguyên. Sau khi gửi lại, chức năng upload sẽ được khóa.',
  'Complete all required business fields and the document checklist before submitting. Uploading does not submit the application.':
    'Hoàn thành các trường bắt buộc và checklist giấy tờ trước khi gửi. Tải file lên chưa gửi hồ sơ để xét duyệt.',
  'Upload your files here. Required documents depend on the selected business type.':
    'Tải giấy tờ tại đây. Danh sách bắt buộc phụ thuộc vào loại hình kinh doanh đã chọn.',
  REPLACED: 'Đã thay thế',
  'Your approved application is read-only. You can view or download its documents here.':
    'Hồ sơ đã duyệt chỉ được xem. Bạn có thể xem hoặc tải giấy tờ tại đây.',
  'Continue your application on the registration page.':
    'Tiếp tục xử lý hồ sơ tại trang đăng ký đối tác.',
  'All requested documents have been replaced.': 'Đã thay đầy đủ giấy tờ được yêu cầu.',
  'Review your updates, then resubmit the application below.':
    'Kiểm tra các cập nhật rồi bấm gửi lại hồ sơ bên dưới.',
  'No requested documents remain to be replaced.': 'Không còn giấy tờ nào được yêu cầu thay thế.',
  'Application Management': 'Quản lý hồ sơ đăng ký',
  'Your organizer application': 'Hồ sơ đăng ký đối tác của bạn',
  'Track your application, review administrator feedback and manage your verification documents.':
    'Theo dõi trạng thái, nhận xét của quản trị viên và quản lý giấy tờ xác minh.',
  'Status, review feedback and documents — all in one place.':
    'Trạng thái, yêu cầu bổ sung và giấy tờ — quản lý ngay tại đây.',
  'Replacement required': 'Cần thay giấy tờ',
  'This application was rejected. Editing and resubmission are unavailable.':
    'Hồ sơ đã bị từ chối. Không thể chỉnh sửa hoặc gửi lại.',
  'This application is read-only. Only applications with requested changes can be corrected. Rejected applications cannot be edited or resubmitted.':
    'Hồ sơ chỉ được xem. Chỉ hồ sơ được yêu cầu bổ sung mới có thể chỉnh sửa. Hồ sơ bị từ chối không thể sửa hoặc gửi lại.',
  'Your application was rejected. This is a final decision; editing and resubmission are unavailable.':
    'Hồ sơ đã bị từ chối. Đây là quyết định cuối cùng; không thể sửa hoặc gửi lại.',
  'Document preview': 'Xem trước giấy tờ',
  'Your documents': 'Giấy tờ của bạn',
  'Choose a document type, then select your file.':
    'Chọn loại giấy tờ, sau đó chọn tệp cần tải lên.',
  'Click to choose a file': 'Bấm để chọn tệp',
  'JPG, PNG or PDF · Up to 5 MB': 'JPG, PNG hoặc PDF · Tối đa 5 MB',
  'Confirm document replacement': 'Xác nhận thay giấy tờ hiện hành',
  'The previous version will be retained.': 'Bản cũ vẫn được lưu trong lịch sử.',
  'Uploading does not submit your application.': 'Tải giấy tờ không đồng nghĩa với gửi hồ sơ.',
  View: 'Xem',
  Download: 'Tải xuống',
  'Downloading…': 'Đang tải xuống…',
  'Open in new tab': 'Mở trong tab mới',
  'Zoom out': 'Thu nhỏ',
  'Zoom in': 'Phóng to',
  Rotate: 'Xoay',
  'Reset view': 'Đặt lại khung xem',
  'Loading document…': 'Đang tải giấy tờ…',
  'Private verification document. Viewing or downloading does not change its verification status.':
    'Giấy tờ xác minh riêng tư. Xem hoặc tải xuống không làm thay đổi trạng thái xác minh.',
  'Previous PDF page': 'Trang PDF trước',
  'Next PDF page': 'Trang PDF sau',
  'PDF page number': 'Số trang PDF',
  Page: 'Trang',
  of: 'trên',
  'Rendering PDF…': 'Đang hiển thị PDF…',
  'Could not download document.': 'Không tải xuống được giấy tờ.',
  'Could not load document.': 'Không tải được giấy tờ.',
  'The image could not be displayed. You can download the file to inspect it.':
    'Không hiển thị được ảnh. Bạn có thể tải tệp xuống để kiểm tra.',
  'Could not render this PDF. Download it or open it in a separate tab.':
    'Không hiển thị được PDF. Hãy tải xuống hoặc mở trong tab riêng.',
  'This PDF page could not be rendered. Try another page or download the file.':
    'Không hiển thị được trang PDF này. Hãy thử trang khác hoặc tải tệp xuống.',
  'NexSpace Partners': 'Đối tác NexSpace',
  'Become an Organizer': 'Đăng ký trở thành đối tác',
  'Everything for your application in one place. Save your business details, upload documents and follow your review progress below.':
    'Quản lý hồ sơ ngay tại đây. Lưu thông tin doanh nghiệp, tải giấy tờ và theo dõi tiến độ xét duyệt bên dưới.',
  'Save now, submit when ready': 'Lưu bản nháp, gửi khi sẵn sàng',
  'Documents stay private': 'Giấy tờ được lưu riêng tư',
  'Application progress': 'Tiến độ hồ sơ',
  'Application #': 'Hồ sơ #',
  'Submitted at': 'Thời gian gửi',
  'Reviewed at': 'Thời gian xét duyệt',
  'Not submitted yet': 'Chưa gửi hồ sơ',
  'Awaiting review': 'Chưa được xét duyệt',
  'Review feedback': 'Nhận xét xét duyệt',
  'No feedback recorded.': 'Chưa có nhận xét.',
  'Update your details and documents below, then resubmit for review.':
    'Cập nhật thông tin và giấy tờ bên dưới, sau đó gửi lại để xét duyệt.',
  'Refresh status': 'Làm mới trạng thái',
  'Business details': 'Thông tin doanh nghiệp',
  'Signed in as': 'Đăng nhập với',
  'Business application': 'Hồ sơ doanh nghiệp',
  'Business type': 'Loại hình kinh doanh',
  'Legal business name': 'Tên doanh nghiệp theo pháp lý',
  'Tax ID': 'Mã số thuế',
  'Legal representative': 'Người đại diện pháp luật',
  'Business address': 'Địa chỉ doanh nghiệp',
  'Contact phone': 'Số điện thoại liên hệ',
  'Contact email': 'Email liên hệ',
  'Registration reason': 'Lý do đăng ký',
  'Explain why you want to become an Organizer. Optional while saving; required when submitting or resubmitting. Maximum 2,000 characters.':
    'Trình bày lý do muốn trở thành đối tác. Có thể để trống khi lưu nháp; bắt buộc khi gửi hoặc gửi lại. Tối đa 2.000 ký tự.',
  'Review all corrections before resubmitting.': 'Kiểm tra các chỉnh sửa trước khi gửi lại.',
  'Drafts may be incomplete.': 'Bản nháp có thể chưa đầy đủ.',
  'All business fields and a current business license are required for submission. Uploading does not submit the application.':
    'Cần đầy đủ thông tin doanh nghiệp và giấy phép kinh doanh hiện hành để gửi hồ sơ. Tải giấy tờ không đồng nghĩa với gửi hồ sơ.',
  'This application is read-only here. Corrections are available only when requested or rejected. Pending and approved applications cannot be edited here.':
    'Hồ sơ hiện chỉ được xem. Chỉ có thể sửa khi được yêu cầu bổ sung hoặc bị từ chối. Không thể sửa hồ sơ đang chờ duyệt hoặc đã duyệt tại đây.',
  'Verification documents': 'Giấy tờ xác minh',
  'Upload and review your files here. A current business license is required to submit.':
    'Tải lên và kiểm tra giấy tờ tại đây. Cần giấy phép kinh doanh hiện hành để gửi hồ sơ.',
  'Save your progress at any time. Submit only when your details and documents are ready.':
    'Bạn có thể lưu tiến độ bất cứ lúc nào. Chỉ gửi khi thông tin và giấy tờ đã đầy đủ.',
  'Saving…': 'Đang lưu…',
  'Save corrections': 'Lưu chỉnh sửa',
  'Save draft': 'Lưu bản nháp',
  'Resubmit for review': 'Gửi lại để xét duyệt',
  'Submit for review': 'Gửi hồ sơ xét duyệt',
  'Resubmit your application?': 'Gửi lại hồ sơ?',
  'The visible business details will be saved and the current documents sent for review. Editing and uploads will be locked until a review outcome permits corrections.':
    'Thông tin hiện tại sẽ được lưu và giấy tờ sẽ được gửi để xét duyệt. Việc sửa và tải giấy tờ sẽ bị khóa cho đến khi kết quả xét duyệt cho phép bổ sung.',
  Cancel: 'Hủy',
  'Submitting…': 'Đang gửi…',
  'Confirm resubmission': 'Xác nhận gửi lại',
  'Loading your application…': 'Đang tải hồ sơ…',
  'Try again': 'Thử lại',
  'Please sign in to apply.': 'Vui lòng đăng nhập để đăng ký.',
  'Sign in': 'Đăng nhập',
  'An active, email-verified Customer or Organizer account is required to apply.':
    'Cần tài khoản khách hàng hoặc đối tác đang hoạt động và đã xác thực email để đăng ký.',
  'Start a draft, save your business details and upload a business license. Submit only when ready for review.':
    'Tạo bản nháp, lưu thông tin doanh nghiệp và tải giấy phép kinh doanh. Chỉ gửi khi hồ sơ đã sẵn sàng xét duyệt.',
  'Starting…': 'Đang tạo…',
  'Start draft application': 'Tạo bản nháp hồ sơ',
  'Could not load business types': 'Không tải được loại hình kinh doanh',
  'Loading business types…': 'Đang tải loại hình kinh doanh…',
  'Reload business types': 'Tải lại loại hình kinh doanh',
  Draft: 'Bản nháp',
  'Pending review': 'Chờ xét duyệt',
  'Changes requested': 'Yêu cầu bổ sung',
  Approved: 'Đã duyệt',
  Rejected: 'Bị từ chối',
  'Your application is saved as a draft and has not been submitted for review.':
    'Hồ sơ đang được lưu nháp và chưa gửi để xét duyệt.',
  'Your application is waiting for administrator review. Editing and uploads are unavailable.':
    'Hồ sơ đang chờ quản trị viên xét duyệt. Không thể sửa hoặc tải thêm giấy tờ.',
  'The reviewer has requested corrections. Read the feedback below before taking an available action.':
    'Người xét duyệt yêu cầu bổ sung. Vui lòng đọc nhận xét bên dưới trước khi cập nhật hồ sơ.',
  'Your organizer application has been approved.': 'Hồ sơ đăng ký đối tác đã được duyệt.',
  'Your organizer application was rejected. Read the available review feedback below.':
    'Hồ sơ đăng ký đối tác bị từ chối. Vui lòng đọc nhận xét xét duyệt bên dưới.',
  'Unknown status': 'Trạng thái chưa xác định',
  'This application status is not supported by this interface.':
    'Giao diện chưa hỗ trợ trạng thái hồ sơ này.',
  'Upload verification document': 'Tải giấy tờ xác minh',
  'Documents belong to your Organizer profile. Ownership or operating evidence uses Other and is not linked to an individual workspace.':
    'Giấy tờ thuộc hồ sơ đối tác. Chứng minh quyền sở hữu hoặc vận hành chọn loại Khác và không gắn với không gian làm việc cụ thể.',
  'Upload is only available for DRAFT or REVISION_REQUESTED profiles. Current documents are shown below.':
    'Chỉ được tải giấy tờ khi hồ sơ ở trạng thái Bản nháp hoặc Yêu cầu bổ sung. Giấy tờ hiện hành hiển thị bên dưới.',
  'A current document already exists for every supported type. Replacement is not available here.':
    'Mỗi loại giấy tờ đều đã có bản hiện hành. Không thể thay thế tại đây.',
  'New verification document': 'Giấy tờ xác minh mới',
  'Document type': 'Loại giấy tờ',
  'Verification file': 'Tệp giấy tờ',
  'One JPG, PNG or PDF, nonempty and up to 5 MB. Verification files are stored privately.':
    'Chọn một tệp JPG, PNG hoặc PDF có nội dung, tối đa 5 MB. Giấy tờ được lưu riêng tư.',
  'Uploading…': 'Đang tải lên…',
  'Upload document': 'Tải giấy tờ lên',
  'Current verification documents': 'Giấy tờ xác minh hiện hành',
  'No current documents have been uploaded.': 'Chưa có giấy tờ hiện hành được tải lên.',
  'Last document feedback:': 'Nhận xét gần nhất về giấy tờ:',
  'Document #': 'Giấy tờ #',
  'Uploaded:': 'Tải lên lúc:',
  'Loading verification documents…': 'Đang tải giấy tờ xác minh…',
  'Sign in with the Customer or Organizer account that owns the application.':
    'Đăng nhập bằng tài khoản khách hàng hoặc đối tác sở hữu hồ sơ.',
  'Business license': 'Giấy phép kinh doanh',
  'Identity card — front': 'Căn cước — mặt trước',
  'The representative name must match the full name on the identity card.':
    'Họ tên người đại diện phải trùng khớp đầy đủ với họ tên trên CCCD. Vui lòng kiểm tra lại tên hoặc ảnh CCCD.',
  'Enter the full name on the identity card. Accented, unaccented or partly accented names are accepted.':
    'Nhập đầy đủ họ tên như trên CCCD. Chấp nhận tên có dấu, không dấu hoặc chỉ có dấu một phần.',
  'Could not read the full name on the identity card. Upload a clearer front photo.':
    'Chưa đọc rõ họ tên trên CCCD. Vui lòng tải lại ảnh mặt trước rõ nét, không bị lóa và đầy đủ thông tin.',
  'Could not check the representative name. Try again.':
    'Chưa kiểm tra được họ tên người đại diện. Vui lòng thử lại.',
  'Could not read the full name in the back MRZ. Upload a clearer back photo.':
    'Chưa đọc rõ họ tên ở dòng MRZ mặt sau CCCD. Vui lòng chọn ảnh mặt sau rõ nét hơn.',
  'The representative name must match the full name in the back MRZ.':
    'Họ tên người đại diện không khớp với họ tên ở dòng MRZ mặt sau CCCD (đối chiếu không dấu).',
  "The full names on the two identity photos do not match. Upload matching sides of the same card.":
    'Họ tên trên hai mặt CCCD không khớp. Vui lòng chọn hai mặt của cùng một thẻ.',
  'Choose your business type before uploading identity photos.':
    'Chọn loại hình kinh doanh trước khi tải ảnh CCCD.',
  'The identity card QR code does not match the printed card details. Upload the original unedited photo.':
    'Dữ liệu QR không khớp với thông tin in trên CCCD. Vui lòng tải ảnh gốc, chưa chỉnh sửa.',
  'More than one identity card QR code was found. Upload one card per photo.':
    'Phát hiện nhiều mã QR CCCD trong một ảnh. Mỗi ảnh chỉ chụp một thẻ CCCD.',
  'Identity card — back': 'Căn cước — mặt sau',
  'Tax certificate': 'Giấy chứng nhận thuế',
  'Workspace overview (optional PDF)': 'Hồ sơ giới thiệu workspace (PDF tùy chọn)',
  'The workspace overview must be a PDF file': 'Hồ sơ giới thiệu workspace phải là tệp PDF.',
  'Upload a JPG or PNG identity card photo': 'Hãy tải ảnh căn cước định dạng JPG hoặc PNG.',
  'Could not recognize a readable Vietnamese identity card. Retake the photo':
    'Không nhận diện được thẻ căn cước Việt Nam. Hãy chụp lại ảnh rõ nét.',
  'The photo shows the other side of the identity card': 'Bạn đã tải nhầm mặt của thẻ căn cước.',
  'Both identity photos show the same side. Keep one photo and choose the other side.':
    'Hai ảnh cùng một mặt CCCD. Chỉ giữ lại một ảnh và chọn thêm mặt còn lại.',
  'Could not compare the identity numbers. Retake the front number and the back machine-readable lines clearly.':
    'Chưa đọc rõ số định danh để đối chiếu hai mặt. Chụp rõ số CCCD ở mặt trước và các dòng ký tự MRZ ở mặt sau; hệ thống chưa xác nhận hai ảnh cùng một người.',
  "These identity photos have different identity numbers. Keep one photo and upload the matching side of the same person's card.":
    'Hai ảnh được nhận diện ra số định danh khác nhau. Kiểm tra ảnh có cùng người không; giữ lại một ảnh rồi chọn mặt còn lại của đúng người đó, rõ số và không bị mờ.',
  'Identity photo checking is temporarily unavailable. Try again.':
    'Chưa kiểm tra được ảnh căn cước. Vui lòng thử lại sau.',
  'Identity photo checking is busy. Wait a moment and retry.':
    'Hệ thống đang xử lý nhiều ảnh CCCD. Chờ một lát rồi thử lại; bạn không cần chụp lại ảnh.',
  'Identity photo checking is not configured on this server. Contact support.':
    'Máy chủ chưa cấu hình công cụ đọc CCCD. Liên hệ quản trị viên; lỗi này không phải do ảnh của bạn.',
  'Identity photo checking is missing required language data on this server. Contact support.':
    'Máy chủ thiếu dữ liệu ngôn ngữ để đọc CCCD. Liên hệ quản trị viên; không cần chụp lại ảnh.',
  'Identity photo checking took too long. Retry with a smaller clear photo.':
    'Kiểm tra CCCD mất quá nhiều thời gian. Thử lại hoặc giảm kích thước ảnh nhưng vẫn giữ chữ rõ và đủ bốn góc.',
  'Identity photo checking failed to process this image. Retry or contact support.':
    'Công cụ đọc CCCD không xử lý được ảnh này. Thử ảnh JPG/PNG khác; nếu vẫn lỗi, liên hệ quản trị viên.',
  'The identity photo could not be opened. Upload an undamaged JPG or PNG file.':
    'Không mở được tệp ảnh CCCD. Chọn tệp JPG/PNG không bị hỏng; không chỉ đổi đuôi tệp.',
  'The identity photo resolution is too low. Upload a larger clear photo with all four corners visible.':
    'Ảnh CCCD có độ phân giải quá thấp. Dùng ảnh lớn hơn, tối thiểu 200 px mỗi cạnh, chữ rõ và đủ bốn góc.',
  'The identity photo exceeds 12 megapixels. Resize it and upload again.':
    'Ảnh CCCD vượt quá 12 megapixel. Giảm kích thước ảnh rồi tải lại, giữ nguyên toàn bộ thẻ.',
  'No readable text was found on the identity photo. Retake it in focus, avoid glare and include all four corners.':
    'Chưa đọc được chữ trên ảnh CCCD. Ảnh có thể bị mờ, chói hoặc thẻ quá nhỏ trong khung hình. Chụp lấy nét, tránh phản sáng và giữ đủ bốn góc.',
  'The identity card details could not be read completely. The photo may be blurred, obscured or cropped. Retake the correct side with all four corners visible.':
    'Chưa đọc đủ thông tin để xác nhận mặt CCCD. Ảnh có thể mờ, bị che hoặc cắt mất nội dung. Chụp lại đúng mặt, chữ rõ và đủ bốn góc; tránh để tay che thẻ.',
  'Upload multiple images or a single PDF for each document type':
    'Mỗi nhóm giấy tờ nhận nhiều ảnh hoặc một tệp PDF.',
  'Required when submitting': 'Bắt buộc khi gửi hồ sơ',
  'This field is required.': 'Vui lòng điền mục này.',
  'Choose a supported business type': 'Chọn một loại hình kinh doanh được hỗ trợ.',
  'Representative’s personal identification number': 'Số định danh cá nhân của người đại diện',
  'Business tax ID': 'Mã số thuế doanh nghiệp',
  '12 digits': '12 chữ số',
  '10 digits': '10 chữ số',
  "Enter the representative's 12-digit personal identification number":
    'Nhập số định danh cá nhân 12 chữ số của người đại diện.',
  'Enter the 10-digit business tax ID': 'Nhập mã số thuế doanh nghiệp 10 chữ số.',
  'This tax ID belongs to an approved organizer':
    'Mã số thuế này đã được sử dụng trong hồ sơ đối tác đã duyệt.',
  'This tax ID belongs to an approved or contract-pending Organizer':
    'Mã số thuế này đã được dùng trong hồ sơ đã duyệt hoặc đang chờ ký hợp đồng.',
  'Contact the reviewer. If the tax ID on this application is incorrect, ask the reviewer to reject it so you can start a new application with the correct tax ID.':
    'Hãy liên hệ người xét duyệt. Nếu mã số thuế trên hồ sơ này bị nhập sai, hãy đề nghị từ chối hồ sơ để bạn có thể tạo hồ sơ mới với mã đúng.',
  'Ownership, operation or other evidence': 'Chứng minh quyền sở hữu, vận hành hoặc giấy tờ khác',
  'Bank certificate (read-only)': 'Giấy xác nhận ngân hàng (chỉ xem)',
  PENDING: 'Chờ xác minh',
  VERIFIED: 'Đã xác minh',
  REJECTED: 'Bị từ chối',
  'Correct verification documents': 'Bổ sung giấy tờ xác minh',
  'JPG, PNG or PDF, up to 5 MB. Replacing a document preserves the previous version and does not submit your application.':
    'JPG, PNG hoặc PDF, tối đa 5 MB. Khi thay giấy tờ, bản cũ vẫn được giữ lại và hồ sơ chưa được gửi xét duyệt.',
  'Loading current documents…': 'Đang tải giấy tờ hiện hành…',
  'Reload documents': 'Tải lại giấy tờ',
  'New file': 'Tệp mới',
  Replace: 'Thay',
  'with this new file. Keep the previous version in history.':
    'bằng tệp mới này. Giữ bản cũ trong lịch sử.',
  'Replace current document': 'Thay giấy tờ hiện hành',
  'Add missing document': 'Bổ sung giấy tờ còn thiếu',
  'Loading operational status…': 'Đang tải trạng thái hoạt động…',
  'Reload operational status': 'Tải lại trạng thái hoạt động',
  'Organizer operations suspended': 'Hoạt động đối tác bị tạm ngừng',
  'Contact platform support for details.': 'Liên hệ bộ phận hỗ trợ để biết thêm chi tiết.',
  'Approval and sign-in are retained. Organizer management is unavailable.':
    'Tài khoản vẫn được duyệt và có thể đăng nhập. Chức năng quản lý đối tác đang bị khóa.',
  'Correct and resubmit application': 'Chỉnh sửa và gửi lại hồ sơ',
  'Refresh account permissions': 'Làm mới quyền tài khoản',
  'Refresh operational status': 'Làm mới trạng thái hoạt động',
  'Draft created. Save your details and upload your business license below.':
    'Đã tạo bản nháp. Hãy lưu thông tin và tải giấy phép kinh doanh bên dưới.',
  'Draft saved. You can return later; it has not been submitted for review.':
    'Đã lưu bản nháp. Bạn có thể quay lại sau; hồ sơ chưa được gửi xét duyệt.',
  'Corrections saved. The application has not been resubmitted.':
    'Đã lưu chỉnh sửa. Hồ sơ chưa được gửi lại.',
  'Application submitted. Your account permissions change only after approval.':
    'Đã gửi hồ sơ. Quyền tài khoản chỉ thay đổi sau khi được duyệt.',
  'Verification document uploaded successfully.': 'Đã tải giấy tờ xác minh lên thành công.',
  'Document saved. Previous versions are retained. Submit the corrected application when ready.':
    'Đã lưu giấy tờ và giữ lại các bản cũ. Hãy gửi lại hồ sơ khi đã chỉnh sửa đầy đủ.',
  'Correct the highlighted fields before saving or submitting.':
    'Vui lòng sửa các mục được đánh dấu trước khi lưu hoặc gửi.',
  'Enter your registration reason before submitting.': 'Vui lòng nhập lý do đăng ký trước khi gửi.',
  'Registration reason is required before submitting.': 'Cần nhập lý do đăng ký trước khi gửi.',
  'Registration reason must not exceed 2,000 characters.':
    'Lý do đăng ký không được vượt quá 2.000 ký tự.',
  'Enter a valid phone number (8–20 characters)': 'Nhập số điện thoại hợp lệ (8–20 ký tự)',
  'Enter a valid email address': 'Nhập địa chỉ email hợp lệ',
  'Choose a verification document.': 'Vui lòng chọn giấy tờ xác minh.',
  'Choose a document.': 'Vui lòng chọn giấy tờ.',
  'Choose a file.': 'Vui lòng chọn tệp.',
  'Choose a file with a safe filename.': 'Vui lòng chọn tệp có tên hợp lệ.',
  'Choose a JPG, PNG or PDF file.': 'Vui lòng chọn tệp JPG, PNG hoặc PDF.',
  'The document must be nonempty and no larger than 5 MB.':
    'Tệp phải có nội dung và không vượt quá 5 MB.',
  'Review the refreshed document list and choose the file again.':
    'Kiểm tra danh sách giấy tờ mới nhất và chọn lại tệp.',
  'Confirm replacement of the current document.': 'Vui lòng xác nhận thay giấy tờ hiện hành.',
  'Could not load your application.': 'Không tải được hồ sơ.',
  'Could not load verification documents.': 'Không tải được giấy tờ xác minh.',
  'Could not refresh application status.': 'Không làm mới được trạng thái hồ sơ.',
  'Could not refresh account permissions.': 'Không làm mới được quyền tài khoản.',
  'Upload failed.': 'Tải lên thất bại.',
  'Upload failed. Please try again.': 'Tải lên thất bại. Vui lòng thử lại.',
  'Request failed. Please try again.': 'Yêu cầu thất bại. Vui lòng thử lại.',
  'Load the business type catalog before saving or submitting.':
    'Hãy tải danh sách loại hình kinh doanh trước khi lưu hoặc gửi.',
  'Reload the application before correcting it.': 'Vui lòng tải lại hồ sơ trước khi chỉnh sửa.',
  'Application no longer exists. Reload this page.':
    'Hồ sơ không còn tồn tại. Vui lòng tải lại trang.'
};

export function translateOrganizer(
  message: string | null | undefined,
  language: 'vi' | 'en'
): string {
  if (!message) return '';
  if (language === 'vi') {
    const attempts = /^Incorrect email code\. Remaining attempts: ([0-5])$/.exec(message);
    if (attempts) return `Mã OTP không đúng. Còn ${attempts[1]} lần thử.`;
  }
  return translateUiText(language === 'vi'
    ? (organizerVietnamese[message.replace(/\s+/g, ' ').trim()] ?? message)
    : message, language);
}
