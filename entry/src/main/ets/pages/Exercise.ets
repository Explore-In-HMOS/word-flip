import { preferences } from '@kit.ArkData';
import { BusinessError } from '@kit.BasicServicesKit';
import { router } from '@kit.ArkUI';

@Observed
class Word {
  title: string = ''
  description: string = ''
  status: 'learned' | 'not_learned' = 'not_learned'
}

@Entry
@Component
struct Third {
  @State selectedWord: Word = new Word();
  @State showDescription: boolean = false;
  @State rotateY: number = 0;
  @State rotateAngle: number = 0
  @State lastWordIndex: number = -1;
  private wordList: Word[] = [];
  aboutToAppear() {
    this.loadWordsFromStorage();
  }
  selectRandomWord() {
    if (this.wordList.length === 0) {
      console.warn('[selectRandomWord] Word list empty.');
      return;
    }

    let index: number;

    if (this.wordList.length === 1) {
      index = 0;
    } else {
      do {
        index = Math.floor(Math.random() * this.wordList.length);
      } while (index === this.lastWordIndex);
    }

    this.selectedWord = this.wordList[index];
    this.lastWordIndex = index;
    this.showDescription = false;
  }

  async loadWordsFromStorage(): Promise<void> {
    const context = getContext(this);
    const prefs: preferences.Preferences = await preferences.getPreferences(context, 'words-storage');
    const allEntries = await prefs.getAll() as Record<string, string>;
    const loadedWords: Word[] = [];

    for (const key of Object.keys(allEntries)) {
      const raw = allEntries[key];
      try {
        const word: Word = JSON.parse(raw);
        if (word.status === 'not_learned') {
          loadedWords.push(word);
        }
      } catch (e) {
        console.error(`[LOAD ERROR] for ${key} JSON parse error`);
      }
    }

    this.wordList = loadedWords;
    if (this.wordList.length > 0) {
      this.selectRandomWord();
    } else {
      console.warn('[LOAD] No word.');
    }
  }
  rotateAndNext() {
    animateTo({
      duration: 500,
      curve: Curve.EaseInOut
    }, () => {
      this.rotateAngle = 0;
    });

    setTimeout(() => {
      this.showDescription = false;
      this.selectRandomWord();
    }, 250);
  }


  async updateWordStatus(title: string, status: 'learned' | 'not_learned') {
    const context = getContext(this);
    const prefs: preferences.Preferences = await preferences.getPreferences(context, 'words-storage');

    const raw = await prefs.get(title, '');
    if (!raw) return;

    try {
      const word: Word = typeof raw === 'string' ? JSON.parse(raw) : { title: '', description: '', status: 'new' };
      word.status = status;

      await prefs.put(title, JSON.stringify(word));
      await prefs.flush();

      const index = this.wordList.findIndex(w => w.title === title);
      if (index >= 0) {
        this.wordList[index].status = status;
      }

      console.info(`[STATUS UPDATE] '${title}' -> ${status}`);
    } catch (e) {
      console.error(`[STATUS ERROR] '${title}' güncellenemedi`);
    }
  }


  build() {
    Row() {
      Column() {
        Row(){
          Button(){
            Image($r('app.media.round'))
              .width('100%')
          }
          .width('11%')
          .height('11%')
          .onClick(() =>{
            router.pushUrl({url: 'pages/Second'}).then(() => {
            }).catch((err: BusinessError) => {
              console.error(`error code is ${err.code}, error message is ${err.message}`)
            })
          })
        }
        Row() {
          Stack() {
            if (!this.showDescription) {
              Text(this.selectedWord.title)
                .fontSize(15)
                .fontColor(Color.Black)
                .padding(20)
                .fontWeight(FontWeight.Bold)
                .align(Alignment.Center)
            } else {
              Text(this.selectedWord.description)
                .fontSize(15)
                .fontColor(Color.Black)
                .padding(20)
                .fontWeight(FontWeight.Bold)
                .align(Alignment.Center)
                .rotate({ x: 0, y: 1, z: 0, angle: 180 })
            }
          }
          .width('75%')
          .height('40%')
          .border({ width: 2, color: Color.Gray, radius: 10 })
          .backgroundColor(Color.White)
          .margin(10)
          .rotate({ x: 0, y: 1, z: 0, angle: this.rotateAngle })
          .animation({ duration: 500, curve: Curve.EaseInOut })

          .width('75%')
          .height('40%')
          .border({ width: 2, color: Color.Gray, radius: 10 })
          .backgroundColor(Color.White)
          .margin(10)
          .rotate({ x: 0, y: 1, z: 0, angle: this.rotateAngle })
          .animation({ duration: 500, curve: Curve.EaseInOut })
        }
        Row() {
          Flex({justifyContent: FlexAlign.SpaceEvenly}){
            Button(){
              Image($r('app.media.close'))
                .width('55%')
            }
            .type(ButtonType.Capsule)
            .backgroundColor('#0D9FFB')
            .width('13%')
            .height('13%')
            .onClick(() => {
              this.updateWordStatus(this.selectedWord.title, 'not_learned');
              this.rotateAndNext();
            })

            Button() {
              Image($r('app.media.refresh'))
                .width('60%')
            }
            .type(ButtonType.Capsule)
            .backgroundColor('#0D9FFB')
            .width('35%')
            .height('15%')
            .onClick(() => {
              animateTo({
                duration: 500,
                curve: Curve.EaseInOut
              }, () => {
                this.rotateAngle += 180;
              });
              setTimeout(() => {
                this.showDescription = !this.showDescription;
              }, 250);
            })
            .backgroundColor('#0D9FFB')
            .width('14%')
            .height('14%')

            Button(){
              Image($r('app.media.check'))
                .width('60%')
            }
            .type(ButtonType.Capsule)
            .backgroundColor('#0D9FFB')
            .width('13%')
            .height('13%')
            .onClick(() => {
              this.updateWordStatus(this.selectedWord.title, 'learned');
              this.rotateAndNext();
            })

          }
        }
      }
      .width('100%')
    }
    .height('100%')
  }
}