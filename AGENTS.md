# How to Generate Symmetric Keys

HarmonyOS smart watch codelab for Crypto Architecture Kit symmetric keys. One scrollable page with two buttons: "Generate 3DES Key" converts a fixed 24-byte blob with a `3DES192` key generator, "Generate HMAC Key" converts a fixed 64-character string with an `HMAC` generator; each shows the encoded key as hex. Part of the [Explore-In-HMOS sample catalog](https://github.com/Explore-In-HMOS/hmos-index).

## Project

| | |
|---|---|
| Platform | Smart wearable (HarmonyOS watch), `deviceTypes: ["wearable"]` |
| Language | ArkTS with ArkUI, Stage model, single page |
| SDK | HarmonyOS 5.1.0(18), compatible only; no `targetSdkVersion` in `build-profile.json5` |
| Kits | Crypto Architecture Kit (`cryptoFramework.createSymKeyGenerator`, `convertKey`, `getEncoded`), ArkTS (`buffer`), Basic Services Kit (`BusinessError`) |
| Permissions | None |
| Tested on | Huawei Watch 5 |

## Layout

| Path | Role |
|---|---|
| `entry/src/main/ets/common/SymKeyBuilder.ets` | `build3DESKey()` and `buildHmacKey()`: key material, conversion, hex encoding |
| `entry/src/main/ets/pages/Index.ets` | Two buttons and two result texts |
| `entry/src/main/ets/components/GenerateButton.ets` | `KeyButton` with an async `onGenerate` callback |
| `entry/src/main/ets/components/GeneratedText.ets` | Result text |

## How the keys are made

- Both keys come from `convertKey` on hard-coded bytes in `SymKeyBuilder.ets`, so every tap shows the same hex value. For random keys use `generateSymKey()` on the same generator.
- Never ship the hard-coded key material in real code; it is demo data.
- `build3DESKey` wraps errors as `Error('3DES Key Error: <code> - <message>')`; `buildHmacKey` lets errors propagate.

## Build and run

1. Open the repository root in DevEco Studio 5.1 or later; the first sync runs `ohpm install`.
2. Signing: `signingConfigs` in `build-profile.json5` is empty on purpose. Use File > Project Structure > Signing Configs > Automatically generate signature, or a manual profile with the watch UDID.
3. Build: Build > Build Hap(s), or `hvigorw assembleHap --mode module -p product=default` with the DevEco command line tools.
4. Run on a watch or the emulator. Device setup: [Run on a Smart Wearable](https://github.com/Explore-In-HMOS/hmos-index/blob/main/docs/GETTING_STARTED.md#5-run-on-a-smart-wearable).

## Conventions

- Write "HarmonyOS", never "HarmonyOS NEXT" or "Harmony OS", in code, strings and docs.
- The first line of `README.md` is the catalog index note; keep it first. README titles use "How To ..." with every word capitalized.
- Never commit signing material (`*.p12`, `*.cer`, `*.p7b`) or real key material.
- License: MIT, `Copyright (c) <year> Explore-In-HMOS`.
