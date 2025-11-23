import preferences from '@ohos.data.preferences';
import { common } from '@kit.AbilityKit';

class Word {
  title: string = '';
  description: string = '';
  status: 'learned' | 'not_learned' = 'not_learned';
}

@Component
export struct AddWord {
  @State newTitle: string = '';
  @State newDescription: string = '';
  @State saveMessage: string = '';
  controller: TextInputController = new TextInputController()
  @Consume('pathStack') pathStack: NavPathStack;

  async saveWordToStorage(word: Word) {
    const context: common.UIAbilityContext = this.getUIContext().getHostContext() as common.UIAbilityContext;
    const prefs = await preferences.getPreferences(context, 'words-storage');
    const int = word.title;
    await prefs.put(int, JSON.stringify(word));
    await prefs.flush();
  }

  async logAllSavedWords(): Promise<void> {
    const context: common.UIAbilityContext = this.getUIContext().getHostContext() as common.UIAbilityContext;
    const prefs: preferences.Preferences = await preferences.getPreferences(context, 'words-storage');
    const allEntries = await prefs.getAll() as Record<string, string>;

    const input = Object.keys(allEntries);
    console.info(`[STORAGE] Kayıtlı kelime sayısı: ${input.length}`);

    for (const inputAll of input) {
      const raw = allEntries[inputAll];
      try {
        const word: Word = JSON.parse(raw);
        console.info(`[WORD] ${word.title} - ${word.description}`);
      } catch (e) {
        console.error(`[ERROR] ${inputAll} için JSON parse hatası: ${raw}`);
      }
    }
  }

  build() {
    NavDestination() {
      Row() {
        Column() {
          Flex({ justifyContent: FlexAlign.Center, alignItems: ItemAlign.Center, direction: FlexDirection.Column }) {
            Image($r('app.media.round'))
              .width('11%')
              .onClick(() => {
                this.pathStack.pushPathByName('Second', null)
              })
            TextInput({ text: this.newTitle, placeholder: 'New word', controller: this.controller })
              .placeholderColor(Color.Grey)
              .placeholderFont({ size: 14, weight: 400 })
              .caretColor(Color.Blue)
              .width('85%')
              .height(40)
              .margin({
                top: 15
              })
              .fontSize(14)
              .fontColor(Color.White)
              .inputFilter('[a-z]', (e) => {
                console.info(JSON.stringify(e))
              })
              .onChange((value: string) => {
                this.newTitle = value
              })
            TextInput({ text: this.newDescription, placeholder: 'Meaning', controller: this.controller })
              .placeholderColor(Color.Grey)
              .placeholderFont({ size: 14, weight: 400 })
              .caretColor(Color.Blue)
              .width('85%')
              .height(40)
              .fontSize(14)
              .fontColor(Color.White)
              .margin({
                top: 10
              })
              .inputFilter('[a-z]', (e) => {
                console.info(JSON.stringify(e))
              })
              .onChange((value: string) => {
                this.newDescription = value
              })
            Button() {
              Text('Save')
                .fontSize(15)
                .fontWeight(FontWeight.Bold)
            }
            .type(ButtonType.Capsule)
            .backgroundColor('#0D9FFB')
            .width('30%')
            .height('15%')
            .margin({
              top: 15
            })
            .onClick(() => {
              if (this.newTitle && this.newDescription) {
                const newWord: Word = {
                  title: this.newTitle,
                  description: this.newDescription,
                  status: 'not_learned'
                };

                this.saveWordToStorage(newWord);
                AlertDialog.show({
                  title: '',
                  message: 'Saved!',
                  confirm: {
                    value: 'Ok',
                    action: () => {
                    },
                  }
                })
                this.logAllSavedWords();
                this.newTitle = '';
                this.newDescription = '';
              } else {
                this.saveMessage = 'Please fill both.';
              }
            })
          }
          .width('100%')
        }
        .height('100%')
      }
    }.hideTitleBar(true)
    .hideBackButton(true)
  }
}