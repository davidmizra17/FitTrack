import * as functions from 'firebase-functions';
import * as admin from 'firebase-admin';

if (!admin.apps.length) admin.initializeApp();

export const onExercisePublished = functions.firestore
  .document('exercises/{exerciseId}')
  .onCreate(async (snap, context) => {
    const exercise = snap.data();
    if (!exercise) return;

    // Auto-approve at MVP scale after basic validation
    const requiredFields = ['name', 'primaryMuscle', 'equipment'];
    const isValid = requiredFields.every((f) => exercise[f]);

    await admin.firestore()
      .doc(`exercises/${context.params.exerciseId}`)
      .update({
        isApproved: isValid,
        communityUsageCount: 0,
      });
  });
