import * as functions from 'firebase-functions';
import * as admin from 'firebase-admin';

if (!admin.apps.length) admin.initializeApp();

export const onSessionCompleted = functions.firestore
  .document('users/{uid}/workout_sessions/{sessionId}')
  .onCreate(async (snap) => {
    const session = snap.data();
    if (!session?.exercises) return;

    const communityExerciseIds: string[] = (session.exercises as Array<{
      source: string;
      exerciseId: string;
    }>)
      .filter((e) => e.source === 'community')
      .map((e) => e.exerciseId);

    if (communityExerciseIds.length === 0) return;

    const batch = admin.firestore().batch();
    for (const id of communityExerciseIds) {
      const ref = admin.firestore().doc(`exercises/${id}`);
      batch.update(ref, {
        communityUsageCount: admin.firestore.FieldValue.increment(1),
      });
    }
    await batch.commit();
  });
