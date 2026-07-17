import jwt, { SignOptions } from 'jsonwebtoken';
import { env } from '../config/env';

export type SubjectType = 'user' | 'admin';

export interface JwtPayload {
  id: number;
  subjectType: SubjectType;
  role?: string;
}

export function signUserToken(payload: Omit<JwtPayload, 'subjectType'>): string {
  const opts: SignOptions = { expiresIn: env.jwt.userExpiresIn as SignOptions['expiresIn'] };
  return jwt.sign({ ...payload, subjectType: 'user' }, env.jwt.userSecret, opts);
}

export function signAdminToken(payload: Omit<JwtPayload, 'subjectType'>): string {
  const opts: SignOptions = { expiresIn: env.jwt.adminExpiresIn as SignOptions['expiresIn'] };
  return jwt.sign({ ...payload, subjectType: 'admin' }, env.jwt.adminSecret, opts);
}

export function verifyUserToken(token: string): JwtPayload {
  return jwt.verify(token, env.jwt.userSecret) as JwtPayload;
}

export function verifyAdminToken(token: string): JwtPayload {
  return jwt.verify(token, env.jwt.adminSecret) as JwtPayload;
}
