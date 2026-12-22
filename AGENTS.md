# WordFlip

Smart wearable (HarmonyOS watch) flashcard app for vocabulary. A start screen with a `Particle` background leads to a menu with three actions: New word (enter a word and its meaning), Exercise (a random not-yet-learned card that flips with a rotate animation to reveal the meaning, then marked learned or not learned) and Word List (all words, filtered by learned or not learned with a `Select`). Words are stored locally in preferences. Part of the [Explore-In-HMOS sample catalog](https://github.com/Explore-In-HMOS/hmos-index).

## Project

| | |
|---|---|
| Platform | Smart wearable (HarmonyOS watch), `deviceTypes: ["wearable"]` |
| Language | ArkTS with ArkUI, Stage model, `Navigation` with a `navDestination` builder; pages share the stack through `@Provide`/`@Consume('pathStack')` |
| SDK | Compatible 5.0.1(13), no `targetSdkVersion` (`build-profile.json5`); project `modelVersion` 5.1.0 |
| Kits | ArkData (`preferences`; `AddWord.ets` imports the legacy `@ohos.data.preferences`), ArkUI (`Particle`, `Select` with a `ContentModifier`) |
| Permissions | None |
| Tested on | Huawei Watch 5 |

## Layout

All paths under `entry/src/main/ets/pages/`.

| Path | Role |
|---|---|
| `Index.ets` | `Navigation` root with the particle start screen; routes `Second`, `WordList`, `Exercise`, `AddWord` |
| `Second.ets` | Menu: New word, Exercise, Word List |
| `AddWord.ets` | Two `TextInput`s; saves a `Word` with status `not_learned` |
| `Exercise.ets` | Loads `not_learned` words, picks one at random, flip animation, learned/not learned buttons update the stored status |
| `WordList.ets` | Lists all words filtered by status |

## Data model

- Preferences file `words-storage`; key = the word's `title`, value = JSON `{ title, description, status }` with `status` `learned` or `not_learned`.
- Saving a word with an existing title overwrites it. `Word` is declared separately in `AddWord.ets`, `Exercise.ets` and `WordList.ets`; keep the three in sync.

## Build and run

1. Open the repository root in DevEco Studio 5.1 or later and let it sync.
2. Signing: `signingConfigs` in `build-profile.json5` is empty. Use File > Project Structure > Signing Configs > Automatically generate signature, or a manual profile with the watch UDID.
3. Build: Build > Build Hap(s), or `hvigorw assembleHap --mode module -p product=default`.
4. The keyboard and preferences do not work in the Previewer; use the emulator or a watch: [Run on a Smart Wearable](https://github.com/Explore-In-HMOS/hmos-index/blob/main/docs/GETTING_STARTED.md#5-run-on-a-smart-wearable).

## Conventions

- Use `@kit.ArkData` for new preference code rather than `@ohos.data.preferences`.
- Write "HarmonyOS", never "HarmonyOS NEXT" or "Harmony OS", in code, strings and docs.
- The first line of `README.md` is the catalog index note; keep it first.
- Never commit signing material (`*.p12`, `*.cer`, `*.p7b`).
- License: MIT, `Copyright (c) <year> Explore-In-HMOS`.
