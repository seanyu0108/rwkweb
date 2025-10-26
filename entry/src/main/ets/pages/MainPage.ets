import { webview } from '@kit.ArkWeb';
import { router } from '@kit.ArkUI';

interface BannerInfo {
  imageUrl: string
  linkUrl: string
}

@Extend(Button)
function ButtonSty(callback: () => void) {
  .width(40)
  .height(40)
  .backgroundColor('#FFFFFF')
  .onClick(callback)
}

@Entry
@Component
struct MainPage {
  @State message: string = 'Hello World';
  //创建控制器，数据绑定
  private webviewController: webview.WebviewController = new webview.WebviewController();
  data: BannerInfo[] = [{
    "imageUrl": "app.media.course_cover_3",
    "linkUrl": "https://developer.huawei.com/consumer/cn/training/course/live/C301743583014691001"
  },
    {
      "imageUrl": "app.media.course_cover_1",
      "linkUrl": "https://developer.huawei.com/consumer/cn/training/course/live/C301743583014691001"
    },
    {
      "imageUrl": "app.media.course_cover_2",
      "linkUrl": "https://developer.huawei.com/consumer/cn/training/course/live/C301743583014691001"
    }
  ]

  build() {
    Scroll() {
      Column() {
        Row({ space: 8 }) {
          Button({ type: ButtonType.Circle }) {
            Image($r("app.media.ic_left"))
              .width(24)
              .height(24)
          }
          .ButtonSty(() => {
            this.webviewController.backward()
          })

          Button({ type: ButtonType.Circle }) {
            Image($r("app.media.ic_right"))
              .width(24)
              .height(24)
          }
          .ButtonSty(() => {
            this.webviewController.forward()
          })

          Button({ type: ButtonType.Circle }) {
            Image($r('app.media.ic_refresh'))
              .width(24)
              .height(24)
          }
          .ButtonSty(() => {
            this.webviewController.refresh()
          })

          Button({ type: ButtonType.Capsule }) {
            Text("返回起始页")
              .height(30)
              .width(100)
              .textAlign(TextAlign.Center)
          }
          .onClick(() => {
            router.pushUrl({
              url: "pages/Index"
            })
          })
        }
        .alignItems(VerticalAlign.Center)
        .justifyContent(FlexAlign.Start)
        .height(56)
        .width('100%')
        .backgroundColor('#F1F3F5')
        .padding({ left: 16 })

        Swiper() {
          ForEach(this.data, (item: BannerInfo, index) => {
            Image($r(item.imageUrl))
              .width("100%")
              .height(200)
          })
        }
        .autoPlay(true)

        Web({ src: $rawfile("index.html"), controller: this.webviewController })
        //开启DomStorage 存储
        // 当需要加载的网页使用的DOM Storage(sessionStorage与localStorage)时
        // 需要配置属性接口domStorageAccess(true)
          .domStorageAccess(true)

      }
      .justifyContent(FlexAlign.Start)
      .height('100%')
    }

  }
}