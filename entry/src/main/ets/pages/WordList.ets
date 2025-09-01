import { preferences } from '@kit.ArkData'
import { MenuItemModifier, router } from '@kit.ArkUI'
import { BusinessError } from '@kit.BasicServicesKit'

class Word {
  title: string = ''
  description: string = ''
  status: 'learned' | 'not_learned' = 'not_learned'
}

class MyMenuItemContentModifier implements ContentModifier<MenuItemConfiguration> {
  modifierText: string = ""
  constructor(text: string) {
    this.modifierText = text;
  }
  applyContent(): WrappedBuilder<[MenuItemConfiguration]> {
    return wrapBuilder(MenuItemBuilder)
  }
}

@Builder
function MenuItemBuilder(configuration: MenuItemConfiguration) {
  Row() {
    Text((configuration.contentModifier as MyMenuItemContentModifier).modifierText)
      .fontSize(16)
      .fontColor(Color.White)
      .margin(10)
  }
  .onClick(() => {
    configuration.triggerSelect(configuration.index, configuration.value.toString())
  })
}


@Entry
@Component
struct WordList {
  private wordList: Word[] = []
  @State filteredList: Word[] = []
  @State selectedFilter: string = "learned"

  aboutToAppear() {
    this.loadWordsFromStorage()
  }

  async loadWordsFromStorage() {
    const context = getContext(this);
    const prefs = await preferences.getPreferences(context, 'words-storage');
    const allEntries = await prefs.getAll() as Record<string, string>;

    const words: Word[] = []

    for (const key of Object.keys(allEntries)) {
      const raw = allEntries[key]
      try {
        const word: Word = JSON.parse(raw)
        words.push(word)
      } catch (e) {
        console.error(`[LOAD ERROR] ${key}`)
      }
    }

    this.wordList = words
    this.filterWords(this.selectedFilter)
  }

  filterWords(status: string) {
    this.filteredList = this.wordList.filter(word => word.status === status)
  }

  build() {
    Row() {
      Column() {
        Row(){
          Image($r('app.media.round'))
            .width('11%')
            .onClick(() => {
              router.pushUrl({url: 'pages/Second'}).then(() => {
              }).catch((err: BusinessError) => {
                console.error(`error code is ${err.code}, error message is ${err.message}`)
              })
            })
          Select([
            { value: 'Learned' },
            { value: 'Not learned' }
          ])
            .value(this.selectedFilter === 'learned' ? 'Learned' : 'Not learned')
            .onSelect((index: number, text?: string) => {
              if (text === 'Learned') {
                this.selectedFilter = 'learned'
              } else if (text === 'Not learned') {
                this.selectedFilter = 'not_learned'
              }
              this.filterWords(this.selectedFilter)
            })
            .margin(10)
        }

        Scroll() {
          Column() {
            ForEach(this.filteredList, (item: Word) => {
              Column() {
                Text(item.title).fontSize(18).fontWeight(FontWeight.Bold)
                Text(item.description).fontSize(14).fontColor(Color.Grey)
              }.padding(15)
            })
          }
        }
        .scrollable(ScrollDirection.Vertical)
      }
      .height('70%')
      .width('100%')
      .padding({
        bottom: 15
      })
    }
    .height('100%')
  }
}
