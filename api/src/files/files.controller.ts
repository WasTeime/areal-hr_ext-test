import {
  Controller,
  Post,
  Get,
  Delete,
  Param,
  UploadedFile,
  UseInterceptors,
} from '@nestjs/common';
import { FileInterceptor } from '@nestjs/platform-express';
import { FilesService } from './files.service';
import { ApiResponse } from '../common/response';

@Controller('files')
export class FilesController {
  constructor(private readonly filesService: FilesService) {}

  @Post('upload')
  @UseInterceptors(FileInterceptor('file'))
  async upload(@UploadedFile() file: any) {
    try {
        const fileName = await this.filesService.uploadFile(file);
        return ApiResponse.success({ fileName }, 200);
    } catch (e) {
        return ApiResponse.error('Ошибка загрузки файла');
    }
  }

  @Get(':fileName')
    async getUrl(@Param('fileName') fileName: string) {
    try {
        let url = await this.filesService.getFileUrl(fileName);
        return ApiResponse.success({ url });
    } catch (e) {
        return ApiResponse.error(`Файл ${fileName} не найден`, 404);
    }
    }

    @Delete(':fileName')
    async delete(@Param('fileName') fileName: string) {
    try {
        await this.filesService.deleteFile(fileName);
        return ApiResponse.success({ message: `Файл ${fileName} удалён` });
    } catch (e) {
        return ApiResponse.error(`Файл ${fileName} не найден`, 404);
    }
    }
}