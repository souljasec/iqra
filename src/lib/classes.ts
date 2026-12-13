import { env } from 'cloudflare:workers';

/**
 * Puts a user in a class (run both as one batch). Joining also switches them to the class's
 * language, so its texts show at once; they can switch back any time, and joining a class they
 * are already in changes nothing. An unknown class does nothing.
 */
export const joinClass = (classId: number, userId: number) => [
  env.DB.prepare(
    `UPDATE users SET learning = (SELECT lang FROM classes WHERE id = ?1)
     WHERE id = ?2 AND EXISTS (SELECT 1 FROM classes WHERE id = ?1)
       AND NOT EXISTS (SELECT 1 FROM class_members WHERE class_id = ?1 AND user_id = ?2)`,
  ).bind(classId, userId),
  env.DB.prepare('INSERT OR IGNORE INTO class_members (class_id, user_id) SELECT id, ?2 FROM classes WHERE id = ?1').bind(classId, userId),
];
