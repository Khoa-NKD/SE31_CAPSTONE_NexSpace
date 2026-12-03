export type FeedbackDimensionKey =
  | 'staffAttitude'
  | 'facilities'
  | 'quietness'
  | 'cleanliness'
  | 'spaceComfort';

export interface FeedbackDimensionMeta {
  key: FeedbackDimensionKey;
  label: string;
  description: string;
}

export const FEEDBACK_DIMENSIONS: FeedbackDimensionMeta[] = [
  {
    key: 'staffAttitude',
    label: 'Thái độ nhân viên và hỗ trợ',
    description: 'Sự thân thiện, chuyên nghiệp và tốc độ hỗ trợ khi bạn cần.'
  },
  {
    key: 'facilities',
    label: 'Cơ sở hạ tầng và thiết bị',
    description: 'Chất lượng Wi-Fi, ổ cắm điện, màn hình, điều hòa và thiết bị đi kèm.'
  },
  {
    key: 'quietness',
    label: 'Mức độ yên tĩnh',
    description: 'Khả năng tập trung và kiểm soát tiếng ồn xung quanh.'
  },
  {
    key: 'cleanliness',
    label: 'Mức độ sạch sẽ',
    description: 'Vệ sinh bàn làm việc, khu vực chung và nhà vệ sinh.'
  },
  {
    key: 'spaceComfort',
    label: 'Không gian và sự thoải mái',
    description: 'Ánh sáng, bàn ghế công thái học và cảm giác dễ chịu tổng thể.'
  }
];

export interface FeedbackInfoResponse {
  workspaceId: number;
  workspaceName: string;
  resourceName: string | null;
  bookingCode: string;
  startTime: string;
  endTime: string;
  alreadyReviewed: boolean;
}

export interface SubmitFeedbackPayload {
  token: string;
  content: string;
  dimensionRatings: Record<FeedbackDimensionKey, number>;
}

export interface SubmitFeedbackResponse {
  reviewId: number;
  rating: number;
  submittedAt: string;
}

