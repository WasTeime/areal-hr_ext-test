import { Injectable } from '@nestjs/common';
import * as Minio from 'minio';

@Injectable()
export class FilesService {
  private readonly client: Minio.Client;
  private readonly bucket = process.env.MINIO_BUCKET_DOCUMENTS || 'documents';

  constructor() {
    this.client = new Minio.Client({
      endPoint: process.env.MINIO_ENDPOINT || 'minio',
      port: 9000,
      useSSL: false,
      accessKey: process.env.MINIO_ROOT_USER,
      secretKey: process.env.MINIO_ROOT_PASSWORD,
    });

    this.initBucket();
  }

  private async initBucket() {
    const exists = await this.client.bucketExists(this.bucket);
    if (!exists) {
      await this.client.makeBucket(this.bucket);
    }
  }

  async uploadFile(file: Express.Multer.File): Promise<string> {
    const fileName = `${Date.now()}-${file.originalname}`;

    await this.client.putObject(
      this.bucket,
      fileName,
      file.buffer,
      file.size,
      { 'Content-Type': file.mimetype },
    );

    return fileName;
  }

  async getFileUrl(fileName: string): Promise<string> {
    return this.client.presignedGetObject(this.bucket, fileName, 60 * 60);
  }

  async deleteFile(fileName: string): Promise<void> {
    await this.client.removeObject(this.bucket, fileName);
  }
}