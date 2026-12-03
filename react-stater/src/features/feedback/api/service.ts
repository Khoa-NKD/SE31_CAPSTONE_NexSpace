import { apiClient, ApiError } from '@/lib/api-client';
import type {
  FeedbackInfoResponse,
  SubmitFeedbackPayload,
  SubmitFeedbackResponse
} from './types';

export function extractFeedbackErrorCode(err: unknown): string | undefined {
  if (err instanceof ApiError && err.data && typeof err.data === 'object') {
    const payload = err.data as { errors?: { code?: string } };
    return payload.errors?.code;
  }
  return undefined;
}

export const feedbackService = {
  async getFeedbackInfo(token: string): Promise<FeedbackInfoResponse> {
    return apiClient.post<FeedbackInfoResponse>('/v1/public/reviews/feedback-info', { token });
  },

  async submitFeedback(payload: SubmitFeedbackPayload): Promise<SubmitFeedbackResponse> {
    return apiClient.post<SubmitFeedbackResponse>('/v1/public/reviews/submit', payload);
  }
};
