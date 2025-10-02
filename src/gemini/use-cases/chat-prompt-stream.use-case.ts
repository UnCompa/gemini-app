import { Content, createPartFromUri, GoogleGenAI } from '@google/genai';
import { ChatPromptDto } from '../dto/chat-prompt.dto';
import { geminiUploadFiles } from '../helpers/gemini-upload-files';

interface ChatOptions {
  history?: Content[];
  model?: string;
  systemInstruction?: string;
}

export const chatPromptStreamUseCase = async (
  ai: GoogleGenAI,
  chatPromptDto: ChatPromptDto,
  options: ChatOptions,
) => {
  try {
    const { files = [], prompt } = chatPromptDto;
    const uploadFiles = await geminiUploadFiles(ai, files);
    const {
      systemInstruction = 'Responde unicamente en Español, en formato markdown',
      model = 'gemini-2.0-flash',
      history = [],
    } = options;

    const chat = ai.chats.create({
      model: model,
      config: {
        systemInstruction,
      },
      history: history,
    });

    return chat.sendMessageStream({
      message: [
        prompt,
        ...uploadFiles.map((file) =>
          createPartFromUri(file.uri ?? '', file.mimeType ?? ''),
        ),
      ],
    });
  } catch (error) {
    throw Error(`Error al generar el stream: ${error}`);
  }
};
