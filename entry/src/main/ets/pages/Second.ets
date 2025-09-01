import { BusinessError } from '@kit.BasicServicesKit'
import { router } from '@kit.ArkUI'

@Entry
@Component
struct Second {
  build() {
    Row(){
      Column(){
        Flex({ direction:FlexDirection.Column ,justifyContent: FlexAlign.SpaceEvenly}){

          Button(){
            Text("New word")
              .fontSize(15)
              .fontWeight(FontWeight.Bold)
          }
          .backgroundColor("#559e83")
          .width('45%')
          .height('20%')
          .onClick(() => {
            router.pushUrl({url: 'pages/AddWord'}).then(() => {
            }).catch((err: BusinessError) => {
              console.error(`error code is ${err.code}, error message is ${err.message}`)
            })
          })
          Button(){
            Text("Exercise")
              .fontSize(15)
              .fontWeight(FontWeight.Bold)
          }
          .backgroundColor("#ae5a41")
          .width('45%')
          .height('20%')
          .onClick(() => {
            router.pushUrl({url: 'pages/Third'}).then(() => {
            }).catch((err: BusinessError) => {
              console.error(`error code is ${err.code}, error message is ${err.message}`)
            })
          })
          Button(){
            Text("Word List")
              .fontSize(15)
              .fontWeight(FontWeight.Bold)
          }
          .backgroundColor("#3e505b")
          .width('45%')
          .height('20%')
          .onClick(() => {
            router.pushUrl({url: 'pages/WordList'}).then(() => {
            }).catch((err: BusinessError) => {
              console.error(`error code is ${err.code}, error message is ${err.message}`)
            })
          })
        }
      }
      .width('100%')
    }
    .height('100%')
  }
}