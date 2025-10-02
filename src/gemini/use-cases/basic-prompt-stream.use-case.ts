/* eslint-disable @typescript-eslint/no-unsafe-assignment */
/* eslint-disable @typescript-eslint/no-unsafe-member-access */
import {
  createPartFromUri,
  createUserContent,
  GoogleGenAI,
} from '@google/genai';
import { BasicPromptDto } from '../dto/basic-prompt.dto';

export const basicPromptStreamUseCase = async (
  ai: GoogleGenAI,
  basicPromptDto: BasicPromptDto,
) => {
  try {
    const { files = [], prompt } = basicPromptDto;
    /* 
    const firstImage = files[0]!;
    const uint8Array = new Uint8Array(firstImage.buffer);

    const image = await ai.files.upload({
      file: new Blob([uint8Array], { type: firstImage.mimetype }),
    });
 */
    const images = await Promise.all(
      files.map(async (file) => {
        const uint8Array = new Uint8Array(file.buffer);

        const image = await ai.files.upload({
          file: new Blob([uint8Array], { type: file.mimetype }),
        });
        return image;
      }),
    );

    const response = await ai.models.generateContentStream({
      model: 'gemini-2.0-flash',
      //contents: basicPromptDto.prompt,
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
