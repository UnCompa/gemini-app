import { Content, GoogleGenAI } from '@google/genai';
import { Injectable } from '@nestjs/common';
import { BasicPromptDto } from './dto/basic-prompt.dto';
import { ChatPromptDto } from './dto/chat-prompt.dto';
import { basicPromptStreamUseCase } from './use-cases/basic-prompt-stream.use-case';
import { basicPromptUseCase } from './use-cases/basic-prompt.use-case';
import { chatPromptStreamUseCase } from './use-cases/chat-prompt-stream.use-case';

@Injectable()
export class GeminiService {
  private ai = new GoogleGenAI({ apiKey: process.env.GEMINI_API_KEY });

  private chatHistory = new Map<string, Content[]>();

  async chatPromptStream(chatPromptDto: ChatPromptDto) {
    const history = this.getHistory(chatPromptDto.chatId);
    return chatPromptStreamUseCase(this.ai, chatPromptDto, {
      history: history,
    });
  }
  async basicPrompt(basicPromptDto: BasicPromptDto) {
    return basicPromptUseCase(this.ai, basicPromptDto);
  }

  async basicPromptStream(basicPromptDto: BasicPromptDto) {
    return basicPromptStreamUseCase(this.ai, basicPromptDto);
  }

  sendMessage(chatId: string, message: Content) {
    const history = this.getHistory(chatId);
    history?.push(message);
    this.chatHistory.set(chatId, history);
  }

  getHistory(chatId: string) {
    return structuredClone(this.chatHistory.get(chatId)) ?? [];
  }
}
