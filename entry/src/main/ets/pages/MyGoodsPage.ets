import router from '@ohos.router'
import { BusinessError } from '@ohos.base';
import http from '@ohos.net.http';
import { baseUrl } from '../apis/BaseData';
import { getMySells, getMyBuys, deleteOrder, getGoods } from '../apis/GoodsApi';
import { Datas, Goods, TypeItem, GoodItem } from '../viewmodels/Goods';
import promptAction from '@ohos.promptAction';

interface PageParams extends TypeItem<string> {
  manage?: boolean;
}

@Entry
@Component
struct MyGoodsPage {
  @State goodsSrc: Goods[] = [];
  @State pageNum: number = 1;
  private scroller: Scroller = new Scroller();
  @State type: string = 'goods';
  @State isManage: boolean = false;

  aboutToAppear() {
    //获取router页面路由传参
    let params = router.getParams() as PageParams;
    if (params) {
      this.type = params.type;
      if (params.manage) {
        this.isManage = params.manage;
      }
    }
    //查询数据
    this.getData();
  }

  getData() {
    let promise: Promise<http.HttpResponse>;
    if (this.isManage) {
       // 管理员模式：查看所有
       promise = getGoods(this.type, this.pageNum);
    } else {
       // 普通模式：查看我的
       if (this.type === 'goods') {
         promise = getMySells(this.pageNum);
       } else {
         promise = getMyBuys(this.pageNum);
       }
    }

    promise.then((res: http.HttpResponse) => {
      // 尝试解析 JSON
      try {
        let dataItems = JSON.parse(res.result.toString()) as Datas<GoodItem>;
        
        if (dataItems.code === 20000 && dataItems.data) {
          let goodDatas = dataItems.data;
          let list = goodDatas.list;
          this.goodsSrc = list;
        } else {
          promptAction.showToast({ message: dataItems.message || '获取数据失败' });
        }
      } catch (e) {
        console.error('MyGoodsPage JSON parse error:', e);
      }
    }).catch((err: BusinessError) => {
      console.error('MyGoodsPage getData catch:', err.message);
      promptAction.showToast({ message: '网络请求失败: ' + err.message });
    })
  }

  handleDelete(id: number) {
    AlertDialog.show({
      title: '提示',
      message: '确定要删除这条记录吗？',
      primaryButton: {
        value: '取消',
        action: () => {}
      },
      secondaryButton: {
        value: '确定',
        action: () => {
          deleteOrder(id.toString()).then((res: http.HttpResponse) => {
             let result = JSON.parse(res.result.toString()) as Datas<string>;
             if(result.code === 200) {
               promptAction.showToast({ message: '删除成功' });
               this.getData(); // 刷新列表
             } else {
               promptAction.showToast({ message: result.message || '删除失败' });
             }
          })
        }
      }
    })
  }

  build() {
    Flex({ direction: FlexDirection.Column }) {
      Stack({ alignContent: Alignment.Center }) {
        Text(this.type == 'goods' ? '商品货源' : '求购需求')
          .width('100%')
          .height(60)
          .fontSize(20)
          .textAlign(TextAlign.Center)

        Flex({ justifyContent: FlexAlign.SpaceBetween, alignItems: ItemAlign.Center }) {
          Image($r('app.media.iv_back_selected')).width(40).height(40)
            .onClick(() => {
              router.back();
            })

          Text('发布')
            .fontSize(16)
            .fontColor('#333333')
            .onClick(() => {
               promptAction.showToast({ message: '发布功能待开发' });
            })
        }
        .width('100%')
        .padding({ left: 10, right: 20 })
        .hitTestBehavior(HitTestMode.None)
      }.height(60).width('100%').margin({ top: 10 })

      Row() {
        if (this.goodsSrc.length === 0) {
          Flex({ justifyContent: FlexAlign.Center, alignItems: ItemAlign.Center }) {
            Text('暂无数据')
              .fontSize(18)
              .fontColor(Color.Gray)
          }
          .width('100%')
          .height('100%')
        } else {
          Scroll(this.scroller) {
            Flex({ wrap: FlexWrap.Wrap, justifyContent: FlexAlign.SpaceBetween }) {
              ForEach(this.goodsSrc, (item: Goods, i) => {
              Column() {
                Image(`http://106.52.75.114/file/order/${item.picture}`)
                  .width('100%')
                  .height(160)
                  .borderRadius(10)
                
                Flex({ direction: FlexDirection.Column }) {
                  // 1. ownName (发布人/求购人)
                  Text(`${item.ownName}`)
                    .height(20)
                    .lineHeight(20)
                    .fontSize(16)
                    .fontColor('#666666')
                    .margin({ top: 5 })
                    .maxLines(1)
                    .textOverflow({ overflow: TextOverflow.Ellipsis })

                  // 2. content (商品名字/要求)
                  Text(`${item.content}`)
                    .height(30)
                    .lineHeight(30)
                    .fontSize(18)
                    .maxLines(1)
                    .textOverflow({ overflow: TextOverflow.Clip })

                  // 3. Price + Edit + Delete
                  Flex({ justifyContent: FlexAlign.SpaceBetween, alignItems: ItemAlign.Center }) {
                    Text('￥' + item.price).fontColor(Color.Red).height(20).lineHeight(20)
                    
                    Row({ space: 10 }) {
                      Text('编辑')
                        .fontColor(Color.Blue)
                        .fontSize(14)
                        .onClick(() => {
                          // TODO: 跳转到编辑页面
                          promptAction.showToast({ message: '编辑功能待开发' });
                        })
                      
                      Text('删除')
                        .fontColor(Color.Red)
                        .fontSize(14)
                        .onClick(() => {
                          this.handleDelete(item.orderId);
                        })
                    }
                  }
                }
                .padding(5)
              }
              .width('47%')
              .height(260)
              .borderRadius(10)
              .backgroundColor('#ffffff')
              .opacity(0.8)
              .shadow({
                radius: 5,
                color: '#f2f2f2',
                offsetX: 5,
                offsetY: 5
              })
              .margin(5)
              .padding(10)
              .onClick(() => {
                 router.pushUrl({
                  url: 'pages/Detail',
                  params: {id: item.orderId}
                })
              })
            })
          }.padding({ bottom: 20 })
        }
        .width('100%')
        .height('100%')
        }
      }
      .height('100%')
    }
    .backgroundColor('#F1F3F5')
  }
}
