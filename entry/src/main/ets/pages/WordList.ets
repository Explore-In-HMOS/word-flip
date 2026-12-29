import { preferences } from '@kit.ArkData'
import { common } from '@kit.AbilityKit'

class Word {
  title: string = ''
  description: string = ''
  status: 'learned' | 'not_learned' = 'not_learned'
}

class MyMenuItemContentModifier implements ContentModifier<MenuItemConfiguration> {
  modifierText: string = ''

  constructor(text: string) {
    this.modifierText = text;
  }

  applyContent(): WrappedBuilder<[MenuItemConfiguration]> {
    return wrapBuilder(menuItemBuilder)
  }
}

@Builder
function menuItemBuilder(configuration: MenuItemConfiguration) {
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

@Component
export struct WordList {
  private wordList: Word[] = []
  @State filteredList: Word[] = []
  @State selectedFilter: string = 'learned'
  @Consume('pathStack') pathStack: NavPathStack;

  aboutToAppear() {
    this.loadWordsFromStorage()
  }

  async loadWordsFromStorage() {
    const context: common.UIAbilityContext = this.getUIContext().getHostContext() as common.UIAbilityContext;
    const prefs = await preferences.getPreferences(context, 'words-storage');
    const allEntries = await prefs.getAll() as Record<string, string>;

    const words: Word[] = []

    for (const input of Object.keys(allEntries)) {
      const raw = allEntries[input]
      try {
        const word: Word = JSON.parse(raw)
        words.push(word)
      } catch (e) {
        console.error(`[LOAD ERROR] ${input}`)
      }
    }

    this.wordList = words
    this.filterWords(this.selectedFilter)
  }

  filterWords(status: string) {
    this.filteredList = this.wordList.filter(word => word.status === status)
  }

  build() {
    NavDestination() {
      Row() {
        Column() {
          Row() {
            Image($r('app.media.round'))
              .width('11%')
              .onClick(() => {
                this.pathStack.pushPathByName('Second', null)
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

          List() {
            Repeat<Word>(this.filteredList)
              .each((entry: RepeatItem<Word>) => {
                ListItem() {
                  Column() {
                    Text(entry.item.title).fontSize(18).fontWeight(FontWeight.Bold)
                    Text(entry.item.description).fontSize(14).fontColor(Color.Grey)
                  }
                  .padding(15)
                  .width('100%')
                }
              })
              .key((item: Word): string => item.title)
              .virtualScroll()
          }
          .layoutWeight(1)
          .width('100%')
        }
        .height('70%')
        .width('100%')
        .padding({
          bottom: 15
        })
      }
      .height('100%')
    }.hideTitleBar(true)
    .hideBackButton(true)
  }
}
