import { AppHandshake, DeviceHandshake, makeEphemeral, type Credential } from "./secure-core.js";

export {
  importLongTermKey,
  SecureError,
  SECURE_APP_HELLO_SIZE,
  SECURE_CONFIRM_SIZE,
  SECURE_DEVICE_HELLO_SIZE,
  SECURE_FRAME_MAX,
  SECURE_KEY_ID_SIZE,
  SECURE_LONG_TERM_SIZE,
  SECURE_OVERHEAD,
  SECURE_TOKEN_SIZE,
  SECURE_VERSION,
} from "./secure-core.js";
export type {
  AppHandshake,
  Credential,
  CredentialRequest,
  DeviceHandshake,
  Established,
  LongTermKey,
  OpenResult,
  SecureChannel,
  SecureErrorReason,
} from "./secure-core.js";

/** Begins a session as the app, with a fresh ephemeral key. Send `hello` of the result first. */
export async function startAppHandshake(credential: Credential): Promise<AppHandshake> {
  return AppHandshake.start(credential, await makeEphemeral());
}

/** Begins a session as the device, from the first message of the app. */
export function receiveAppHello(message: Uint8Array): DeviceHandshake {
  return DeviceHandshake.receive(message);
}
