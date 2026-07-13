import * as functions from 'firebase-functions';
import * as admin from 'firebase-admin';
import Anthropic from '@anthropic-ai/sdk';

if (!admin.apps.length) admin.initializeApp();

const anthropic = new Anthropic({
  apiKey: process.env.ANTHROPIC_API_KEY,
});

export const generateMealPlan = functions.https.onCall(async (data, context) => {
  if (!context.auth) {
    throw new functions.https.HttpsError('unauthenticated', 'Must be authenticated.');
  }

  const { goal, calorieTarget, date } = data as {
    goal: string;
    calorieTarget: number;
    date: string;
  };

  const prompt = `You are a certified nutritionist. Create a single day meal plan.
User goal: ${goal}
Daily calorie target: ${calorieTarget} kcal
Date: ${date}

Return ONLY valid JSON in this exact shape:
{
  "totalCalories": number,
  "meals": [
    {
      "type": "breakfast" | "lunch" | "dinner" | "snack",
      "name": string,
      "calories": number,
      "protein": number,
      "carbs": number,
      "fat": number,
      "ingredients": string[]
    }
  ]
}`;

  const response = await anthropic.messages.create({
    model: 'claude-sonnet-4-6',
    max_tokens: 1000,
    messages: [{ role: 'user', content: prompt }],
  });

  const text = response.content[0].type === 'text' ? response.content[0].text : '';
  const mealPlan = JSON.parse(text);

  await admin.firestore()
    .doc(`users/${context.auth.uid}/meal_plans/${date}`)
    .set({
      ...mealPlan,
      generatedAt: admin.firestore.FieldValue.serverTimestamp(),
    });

  return mealPlan;
});
