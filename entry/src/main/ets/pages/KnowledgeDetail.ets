import router from '@ohos.router';
import { IKnowledgeItem, IKnowledgeItemModel, IKnowledgeDetailResponse } from '../viewmodels/Knowledge';
import { getKnowledgeDetail } from '../apis/knowledge';

interface IParams {
  info?: IKnowledgeItem
  id?: number
}

@Entry
@Component
struct KnowledgeDetail {
  @State info: IKnowledgeItem = new IKnowledgeItemModel({
    id: 0,
    title: '',
    summary: '',
    author: '',
    picture: '',
    content: '',
    createTime: ''
  });

  async aboutToAppear() {
    const params = router.getParams() as IParams;
    if (params && params.info) {
      this.info = new IKnowledgeItemModel(params.info);
    } else if (params && params.id) {
      const resp = await getKnowledgeDetail<IKnowledgeDetailResponse>(params.id);
      this.info = resp.data;
    }
  }

  getImg(path: string): string | Resource{
    if (!path) {
      return $r('app.media.img_3');
    }
    if (path.startsWith('http')) {
      return path;
    }
    // As confirmed by user, Knowledge images are stored in /file/order/
    return `http://106.52.75.114/file/order/${path}`;
  }

  formatDate(str: string): string {
    if (!str) return '';
    const s = str.replace('T', ' ');
    const parts = s.split(' ');
    const date = parts[0];
    return date.length >= 10 ? date.substring(0, 10) : date;
  }

  build() {
    Column() {
      Stack({ alignContent: Alignment.Start }) {
        Text('详细信息')
          .width('100%')
          .height(56)
          .textAlign(TextAlign.Center)
          .fontSize(20)
        Image($r('app.media.iv_back_selected')).width(36).height(36)
          .onClick(() => {
            router.back();
          }).margin({ left: 10 })
      }.width('100%').height(56).margin({ top: 10 })

      Column() {
        Text(this.info.title)
          .fontSize(18)
          .fontWeight(FontWeight.Medium)
          .textAlign(TextAlign.Center)
          .margin({ top: 8 })

        Row() {
          Text('作者:' + this.info.author)
            .fontSize(12)
            .fontColor(Color.Grey)
          Blank()
          Text('日期:' + this.formatDate(this.info.createTime))
            .fontSize(12)
            .fontColor(Color.Grey)
        }.width('100%').margin({ top: 6 })

        Image(this.getImg(this.info.picture))
          .width('100%')
          .height(280)
          .margin({ top: 12 })
          .borderRadius(10)
          .alt($r('app.media.img_3'))

        Text(this.info.content)
          .fontSize(14)
          .lineHeight(24)
          .textAlign(TextAlign.JUSTIFY)
          .padding(12)
          .backgroundColor('#eef7d6')
          .borderRadius(8)
          .margin({ top: 12 })
      }
      .margin({ left: 12, right: 12 })
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#f5f6f8')
  }
}
