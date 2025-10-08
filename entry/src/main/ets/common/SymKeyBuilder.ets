import { cryptoFramework } from '@kit.CryptoArchitectureKit';
import { buffer } from '@kit.ArkTS';
import { BusinessError } from '@kit.BasicServicesKit';

export class SymKeyBuilder {

  static gen3DESKeyBlob(): cryptoFramework.DataBlob {
    const arr = [
      0xba, 0x3d, 0xc2, 0x71, 0x21, 0x1e, 0x30, 0x56,
      0xad, 0x47, 0xfc, 0x5a, 0x46, 0x39, 0xee, 0x7c,
      0xba, 0x3b, 0xc2, 0x71, 0xab, 0xa0, 0x30, 0x72
    ]; // 24 byte = 192 bit
    return { data: new Uint8Array(arr) };
  }

  static async build3DESKey(): Promise<string> {
    const symKeyGenerator = cryptoFramework.createSymKeyGenerator('3DES192');
    const keyBlob = SymKeyBuilder.gen3DESKeyBlob();
    try {
      const key = await symKeyGenerator.convertKey(keyBlob);
      const encodedKey = key.getEncoded();
      return Array.from(encodedKey.data).map(b => b.toString(16).padStart(2, '0')).join('');
    } catch (e) {
      let err: BusinessError = e as BusinessError;
      throw new Error(`3DES Key Error: ${err.code} - ${err.message}`);
    }
  }

  static async buildHmacKey(): Promise<string> {
    const keyMessage = '12345678abcdefgh12345678abcdefgh12345678abcdefgh12345678abcdefgh';
    const keyBlob: cryptoFramework.DataBlob = {
      data : new Uint8Array(buffer.from(keyMessage, 'utf-8').buffer)
    };
    const symKeyGenerator = cryptoFramework.createSymKeyGenerator('HMAC');
    const key = await symKeyGenerator.convertKey(keyBlob);
    const encodedKey = key.getEncoded();
    return Array.from(encodedKey.data).map(b => b.toString(16).padStart(2, '0')).join('');
  }
}
