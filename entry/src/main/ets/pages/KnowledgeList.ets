import router from '@ohos.router';
import { IKnowledgeItem, IKnowledgeListResponse, IKnowledgeItemDb, IKnowledgeItemModel } from '../viewmodels/Knowledge';
import { getKnowledgeList } from '../apis/knowledge';

@Entry
@Component
struct KnowledgeList {
  @State list: IKnowledgeItem[] = [];

  getImg(path: string): string | Resource{
    if (!path) {
      return $r('app.media.img_3');
    }
    if (path.startsWith('http')) {
      return path;
    }
    // As confirmed by user, Knowledge images are stored in /file/order/
    // Example: http://106.52.75.114/file/order/46c7034bfd8846a799a38f720495b851.png
    return `http://106.52.75.114/file/order/${path}`;
  }

  async aboutToAppear() {
    const response = await getKnowledgeList<IKnowledgeListResponse>(1);
    const data = response.data;
    const rawList: IKnowledgeItemDb[] = Array.isArray(data) ? data as IKnowledgeItemDb[] : (data.list as IKnowledgeItemDb[]);
    this.list = rawList.map((it) => new IKnowledgeItemModel({
      id: (it.knowledgeId ?? it.knowledge_id ?? it.id ?? 0) as number,
      title: (it.title ?? '') as string,
      summary: (it.summary ?? ((it.content ?? '') as string).slice(0, 100)) as string,
      author: (it.author ?? it.ownName ?? 'expert') as string,
      picture: ((it.picture ?? it.img ?? it.image ?? it.imgUrl ?? it.imageUrl ?? it.pic ?? it.picturePath ?? it.picPath) ?? '') as string,
      content: (it.content ?? '') as string,
      createTime: (it.createTime ?? it.create_time ?? (it.date ?? '')) as string
    } as IKnowledgeItem))
    console.log('knowledge-list', JSON.stringify(this.list));
  }

  @Builder
  itemCard(item: IKnowledgeItem) {
    Row() {
      Image(this.getImg(item.picture))
        .width(110)
        .height(80)
        .borderRadius(8)
        .objectFit(ImageFit.Cover)
        .margin({ right: 12 })
        .alt($r('app.media.img_3'))

      Column() {
        Text(item.title)
          .fontSize(16)
          .fontWeight(FontWeight.Bolder)
          .fontColor('#333333')
          .maxLines(1)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
        Text(item.summary)
          .maxLines(2)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
          .fontSize(13)
          .fontColor(Color.Grey)
          .margin({ top: 6 })
          .lineHeight(18)
        Text('作者:' + item.author)
          .fontSize(12)
          .fontColor(Color.Grey)
          .margin({ top: 6 })
      }.layoutWeight(1).alignItems(HorizontalAlign.Start)
    }
    .width('100%')
    .padding(12)
    .borderRadius(10)
    .backgroundColor(Color.White)
    .shadow(ShadowStyle.OUTER_DEFAULT_XS)
    .margin({ bottom: 12 })
    .onClick(() => {
      router.pushUrl({
        url: 'pages/KnowledgeDetail',
        params: { info: item }
      })
    })
  }

  build() {
    Column() {
      Stack({ alignContent: Alignment.Start }) {
        Text('农业知识')
          .width('100%')
          .height(56)
          .textAlign(TextAlign.Center)
          .fontSize(20)
        Image($r('app.media.iv_back_selected')).width(36).height(36)
          .onClick(() => {
            router.back();
          }).margin({ left: 10 })
      }.width('100%').height(56).margin({ top: 10 })

      if (this.list.length > 0) {
        List() {
          ForEach(this.list, (item: IKnowledgeItem) => {
            ListItem() {
              this.itemCard(item)
            }
          })
        }
        .width('100%')
        .layoutWeight(1)
        .padding({ top: 12, left: 12, right: 12 })
      } else {
        Column() {
          Text('暂无数据')
            .fontColor(Color.Grey)
            .margin({ top: 20 })
        }
        .width('100%')
        .height('100%')
        .margin({ top: 12, left: 12, right: 12 })
      }
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#f5f6f8')
  }
}
