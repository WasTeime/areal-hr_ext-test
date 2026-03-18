export class ApiResponse<T> {
  statusCode: number;
  body?: T;
  error?: string;

  constructor(statusCode: number, body?: T, error?: string) {
    this.statusCode = statusCode;
    if (body !== undefined) this.body = body;
    if (error !== undefined) this.error = error;
  }

  static success<T>(body: T, statusCode = 200): ApiResponse<T> {
    return new ApiResponse(statusCode, body);
  }

  static error(error: string, statusCode = 500): ApiResponse<undefined> {
    return new ApiResponse(statusCode, undefined, error);
  }
}