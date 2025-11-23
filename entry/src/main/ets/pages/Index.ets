import { AddWord } from './AddWord';
import { Exercise } from './Exercise';
import { Second } from './Second';
import { WordList } from './WordList';

@Entry
@Component
struct Index {
  @State message: string = 'Word Flip';
  @Provide('pathStack') pathStack: NavPathStack = new NavPathStack()

  @Builder
  PageMap(name: string) {
    if (name === 'Second') {
      Second()
    } else if (name === 'WordList') {
      WordList()
    } else if (name === 'Exercise') {
      Exercise()
    } else if (name === 'AddWord') {
      AddWord()
    }
  }

  build() {
    Navigation(this.pathStack) {
      Stack() {
        Particle({
          particles: [
            {
              emitter: {
                particle: {
                  type: ParticleType.POINT,
                  config: {
                    radius: 10
                  },
                  count: 500,
                  lifetime: 10000,
                  lifetimeRange: 100
                },
                emitRate: 10,
                position: [0, 0],
                shape: ParticleEmitterShape.RECTANGLE
              },
              color: {
                range: ['#043362', '#0D9FFB'],
                updater: {
                  type: ParticleUpdater.CURVE,
                  config: [
                    {
                      from: Color.White,
                      to: '#69c389',
                      startMillis: 0,
                      endMillis: 3000,
                      curve: Curve.EaseIn
                    },
                    {
                      from: '#b9e5ff',
                      to: '#daf1ff',
                      startMillis: 1000,
                      endMillis: 4000,
                      curve: Curve.EaseIn
                    },
                    {
                      from: '#ffec9b',
                      to: Color.Gray,
                      startMillis: 2000,
                      endMillis: 6000,
                      curve: Curve.EaseIn
                    },
                  ]
                }
              },
              opacity: {
                range: [0.0, 1.0],
                updater: {
                  type: ParticleUpdater.CURVE,
                  config: [
                    {
                      from: 0.0,
                      to: 1.0,
                      startMillis: 0,
                      endMillis: 3000,
                      curve: Curve.EaseIn
                    },
                    {
                      from: 1.0,
                      to: 0.0,
                      startMillis: 5000,
                      endMillis: 10000,
                      curve: Curve.EaseIn
                    }
                  ]
                }
              },
              scale: {
                range: [0.0, 0.0],
                updater: {
                  type: ParticleUpdater.CURVE,
                  config: [
                    {
                      from: 0.0,
                      to: 0.5,
                      startMillis: 0,
                      endMillis: 3000,
                      curve: Curve.EaseIn
                    }
                  ]
                }
              },
              acceleration: {
                speed: {
                  range: [3, 9],
                  updater: {
                    type: ParticleUpdater.RANDOM,
                    config: [1, 20]
                  }
                },
                angle: {
                  range: [90, 90]
                }
              }

            }
          ]
        }).width(300).height(300)
        Row() {
          Column() {
            Text(this.message)
              .fontSize(30)
              .fontWeight(FontWeight.Bold)
            Row() {
              Button() {
                Text('Start')
                  .fontWeight(FontWeight.Bold)
              }
              .type(ButtonType.Capsule)
              .margin({
                top: 15
              })
              .backgroundColor('#0D9FFB')
              .width('30%')
              .height('15%')
              .onClick(() => {
                this.pathStack.pushPathByName('Second', null)
              })
            }
          }
          .width('100%')
        }
        .height('100%')
      }
    }
    .mode(NavigationMode.Stack)
    .hideTitleBar(true)
    .hideBackButton(true)
    .navDestination(this.PageMap)
  }
}