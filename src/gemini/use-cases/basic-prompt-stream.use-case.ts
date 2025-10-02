import {
  createPartFromUri,
  createUserContent,
  GoogleGenAI,
} from '@google/genai';
import { BasicPromptDto } from '../dto/basic-prompt.dto';
import { geminiUploadFiles } from '../helpers/gemini-upload-files';

export const basicPromptStreamUseCase = async (
  ai: GoogleGenAI,
  basicPromptDto: BasicPromptDto,
) => {
  try {
    const { files = [], prompt } = basicPromptDto;
    const images = await geminiUploadFiles(ai, files);

    const response = await ai.models.generateContentStream({
      model: 'gemini-2.0-flash',
      contents: [
        createUserContent([
          prompt,
          ...images.map((image) =>
            createPartFromUri(image.uri ?? '', image.mimeType ?? ''),
          ),
        ]),
      ],
      config: {
        systemInstruction:
          'Responde unicamente en Español, en foramto markdown',
      },
    });
    return response;
  } catch (error) {
    throw Error(`Error al generar el stream: ${error}`);
  }
};
