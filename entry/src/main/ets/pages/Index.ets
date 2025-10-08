import { SymKeyBuilder } from '../common/SymKeyBuilder';
import { KeyButton } from '../components/GenerateButton';
import { GeneratedText } from '../components/GeneratedText';

@Entry
@Component
struct Index {
  @State threeDesKey: string = '';
  @State hmacKey: string = '';

  build() {
    Scroll() {
      Column() {
        // 3DES Key
        KeyButton({
          title: 'Generate 3DES Key',
          onGenerate: async () => {
            this.threeDesKey = await SymKeyBuilder.build3DESKey()
          }
        })
        GeneratedText({ code: `3DES Key (hex): ${this.threeDesKey}` })

        // HMAC Key
        KeyButton({
          title: 'Generate HMAC Key',
          onGenerate: async () => {
            this.hmacKey = await SymKeyBuilder.buildHmacKey()
          }
        })
        GeneratedText({ code: `HMAC Key (hex): ${this.hmacKey}` })
      }
      .width('100%')
      .padding('10%')
      .align(Alignment.Center)
    }
  }
}
