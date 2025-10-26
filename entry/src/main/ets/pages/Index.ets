
import { router } from '@kit.ArkUI';

@Entry
@Component
export struct Index {
  @State timer: number = 5
  timeId: number = -1

  // 组件生命周期
  aboutToAppear(): void {
    // setTimeout  定时器只运行一次
    // setInterval 定时器会一直运行
    this.timeId = setInterval(() => {
      this.timer--
      if (this.timer <= 0) {
        router.pushUrl({
          url: "pages/MainPage"
        })
        clearInterval(this.timeId)
      }
    }, 1000)
  }

  build() {
    Stack({ alignContent: Alignment.TopEnd }) {
      Image($r("app.media.knowledge_map_banner"))
        .width("100%")
        .objectFit(ImageFit.Fill)
        .height("100%")


      Text(this.timer + "跳过")
        .backgroundColor(Color.Blue)
        .fontColor(Color.White)
        .textAlign(TextAlign.Center)
        .width(200)
        .padding(10)
        .borderRadius(20)
        .onClick(() => {
          clearInterval(this.timeId)
          router.pushUrl({
            url: "pages/MainPage"
          })
        })
        .margin({top:20,right:80})
    }.width("100%")
    .height("100%")
  }
}