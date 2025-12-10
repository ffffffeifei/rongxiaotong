import router from '@ohos.router';
import { Question } from '../viewmodels/Expert';

@Entry
@Component
struct QuestionInfoPage {
  @State info: Question = new Question();

  aboutToAppear() {
    let params = router.getParams();
    if (params) {
      this.info = params as Question;
    }
  }

  build() {
    Column() {
      // 标题栏
      Stack({ alignContent: Alignment.Start }) {
        Text('问答信息')
          .width('100%')
          .height(60)
          .fontSize(20)
          .width('100%')
          .textAlign(TextAlign.Center)

        Image($r('app.media.iv_back_selected')).width(40).height(40)
          .onClick(() => {
            router.back();
          }).margin({ left: 10 })
      }.height(60).width('100%').margin({ top: 10 })

      // 内容区域
      Scroll() {
        Column() {
          // 提问者气泡 (右侧)
          Row() {
            Column() {
              Text(`提问者(${this.info.questioner}):`)
                .fontSize(16)
                .fontWeight(FontWeight.Bold)
                .width('100%')
                .textAlign(TextAlign.End)
                .margin({ bottom: 10 })
              
              Text(this.info.question)
                .fontSize(16)
                .width('100%')
            }
            .backgroundColor('#D1E8FF') // 浅蓝色背景
            .padding(15)
            .borderRadius(10)
            .width('85%')
            .border({ width: 1, color: '#A0C0E0' }) // 边框
          }
          .width('100%')
          .justifyContent(FlexAlign.End) // 靠右对齐
          .padding({ left: 10, right: 10, top: 20, bottom: 20 })

          // 专家回答气泡 (左侧)
          if (this.info.status == 1 || this.info.answer) {
            Row() {
              Column() {
                Text(`专家(${this.info.expertName}):`)
                  .fontSize(16)
                  .fontWeight(FontWeight.Bold)
                  .width('100%')
                  .textAlign(TextAlign.Start)
                  .margin({ bottom: 10 })

                Text(this.info.answer)
                  .fontSize(16)
                  .width('100%')
                  .lineHeight(24) // 增加行高提升阅读体验
              }
              .backgroundColor('#FFFFFF') // 白色背景
              .padding(15)
              .borderRadius(10)
              .width('85%')
              .border({ width: 1, color: '#999999' }) // 灰色边框
            }
            .width('100%')
            .justifyContent(FlexAlign.Start) // 靠左对齐
            .padding({ left: 10, right: 10 })
          } else {
             // 暂无回答
             Row() {
               Text("等待专家回答...")
                 .fontColor(Color.Gray)
                 .fontSize(14)
             }.padding(20).width('100%').justifyContent(FlexAlign.Center)
          }

        }.width('100%').justifyContent(FlexAlign.Start)
      }
      .layoutWeight(1)
      .width('100%')
      .align(Alignment.Top)

    }
    .width('100%')
    .height('100%')
    .backgroundImage($r('app.media.bg'))
    .backgroundImageSize(ImageSize.Cover)
  }
}
