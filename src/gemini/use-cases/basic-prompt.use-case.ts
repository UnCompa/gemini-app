import { GoogleGenAI } from '@google/genai';
import { BasicPromptDto } from '../dto/basic-prompt.dto';

export const basicPromptUseCase = async (
  ai: GoogleGenAI,
  basicPromptDto: BasicPromptDto,
) => {
  const response = await ai.models.generateContent({
    model: 'gemini-2.0-flash',
    contents: basicPromptDto.prompt,
    config: {
      systemInstruction: 'Responde unicamente en Español, en foramto markdown',
    },
  });
  return response.text;
};
