@Component
export struct Second {
  @Consume('pathStack') pathStack: NavPathStack;

  build() {
    NavDestination() {
      Row() {
        Column() {
          Flex({ direction: FlexDirection.Column, justifyContent: FlexAlign.SpaceEvenly }) {

            Button() {
              Text('New word')
                .fontSize(15)
                .fontWeight(FontWeight.Bold)
            }
            .backgroundColor('#559e83')
            .width('45%')
            .height('20%')
            .onClick(() => {
              this.pathStack.pushPathByName('AddWord', null)
            })

            Button() {
              Text('Exercise')
                .fontSize(15)
                .fontWeight(FontWeight.Bold)
            }
            .backgroundColor('#ae5a41')
            .width('45%')
            .height('20%')
            .onClick(() => {
              this.pathStack.pushPathByName('Exercise', null)

            })

            Button() {
              Text('Word List')
                .fontSize(15)
                .fontWeight(FontWeight.Bold)
            }
            .backgroundColor('#3e505b')
            .width('45%')
            .height('20%')
            .onClick(() => {
              this.pathStack.pushPathByName('WordList', null)
            })
          }
        }
        .width('100%')
      }
      .height('100%')
    }.hideTitleBar(true)
    .hideBackButton(true)
  }
}