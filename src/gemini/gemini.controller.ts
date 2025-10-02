import { Content, GenerateContentResponse } from '@google/genai';
import {
  Body,
  Controller,
  Get,
  HttpStatus,
  Param,
  ParseUUIDPipe,
  Post,
  Res,
  UploadedFiles,
  UseInterceptors,
} from '@nestjs/common';
import { FilesInterceptor } from '@nestjs/platform-express';
import { Response } from 'express';
import { BasicPromptDto } from './dto/basic-prompt.dto';
import { ChatPromptDto } from './dto/chat-prompt.dto';
import { GeminiService } from './gemini.service';

@Controller('gemini')
export class GeminiController {
  constructor(private readonly geminiService: GeminiService) {}

  async outputStreamResponse(
    res: Response,
    stream: AsyncGenerator<GenerateContentResponse, any, any>,
  ) {
    let streamText = '';
    res.setHeader('Content-Type', 'text/plain');
    res.status(HttpStatus.OK);

    for await (const chuck of stream) {
      const text = chuck.text;
      streamText += text;
      res.write(text);
    }
    res.end();
    return streamText;
  }
  @Post('basic-prompt')
  basicPrompt(@Body() data: BasicPromptDto) {
    return this.geminiService.basicPrompt(data);
  }

  @Post('basic-prompt-stream')
  @UseInterceptors(FilesInterceptor('files'))
  async basicPromptStream(
    @Body() data: BasicPromptDto,
    @Res() res: Response,
    @UploadedFiles() files: Express.Multer.File[],
  ) {
    data.files = files;
    console.info(files);
    const textResponse = await this.geminiService.basicPromptStream(data);

    void this.outputStreamResponse(res, textResponse);
  }
  @Post('chat-stream')
  @UseInterceptors(FilesInterceptor('files'))
  async chattStream(
    @Body() data: ChatPromptDto,
    @Res() res: Response,
    @UploadedFiles() files: Express.Multer.File[],
  ) {
    data.files = files;
    console.info(files);
    const textResponse = await this.geminiService.chatPromptStream(data);

    const modelResponse = await this.outputStreamResponse(res, textResponse);

    const modelContent: Content = {
      role: 'model',
      parts: [{ text: modelResponse }],
    };
    const userContent: Content = {
      role: 'user',
      parts: [{ text: data.prompt }],
    };
    this.geminiService.sendMessage(data.chatId, userContent);
    this.geminiService.sendMessage(data.chatId, modelContent);
  }

  @Get('chat-history/:chatId')
  chatHistory(@Param('chatId', ParseUUIDPipe) chatId: string) {
    return this.geminiService.getHistory(chatId).map((message) => {
      return {
        role: message.role,
        text: message.parts?.reduce((acc, text) => acc + text.text, ''),
      };
    });
  }
}
