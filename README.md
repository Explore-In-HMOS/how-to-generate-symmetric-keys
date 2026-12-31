> **Note:** To access all shared projects, get information about environment setup, and view other guides, please visit [Explore-In-HMOS Index](https://github.com/Explore-In-HMOS/hmos-index).
>
> **Catalog:** See this project with related samples on the [catalog website](https://explore-in-hmos.github.io/projects/how-to-generate-symmetric-keys/), or [browse all samples](https://explore-in-hmos.github.io/). New here? Read the [introduction article](https://medium.com/huawei-developers/600-open-source-samples-for-building-harmonyos-apps-24bbb370caf6).

# How to Generate Symmetric Keys

How to Generate Symmetric Keys is a basic codelab that users can generate 3DES(Triple DES) or HMAC(Hash-based Message
Authentication Code) symmetric keys using CryptoArchitectureKit

# Preview

<div>
  <img src="screenshots/output1.png" width="25%">
  <img src="screenshots/output2.png" width="25%">
  <img src="screenshots/output3.png" width="25%">
</div>

# Use Cases

- User can generate 3DES key
- User can generate HMAC key

# Tech Stack

- **Languages**: ArkTS, ArkUI
- **Frameworks**: HarmonyOS SDK 5.1.0(18)
- **Tools**: DevEco Studio Vers 5.1.0.842
- **Libraries**:
    - `@kit.ArkUI`
    - `@kit.AbilityKit`
    - `@kit.ArkTS`
    - `@kit.CryptoArchitectureKit`

# Directory Structure

```
entry/src/main/ets/   
|---components      
|   |---SymKeyBuilder.ets    
|---components      
|   |---GenerateButton.ets  
|   |---GeneratedText.ets                                              
|---entryability                   
|---entrybackupability   
|---pages
|   |---Index.ets     
```

# Constraints and Restrictions

## Supported Devices

- Huawei Watch 5

# License

**How to Generate Symmetric Keys** is distributed under the terms of the MIT License.
See the [license](/LICENSE) for more information.