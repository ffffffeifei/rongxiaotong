import router from '@ohos.router';
import http from '@ohos.net.http';
import { IDetailResponse, IGoods, IGoodsModel } from '../viewmodels/Detail';
import { addCart } from '../apis/cart';
import { IAddCartResponse } from '../viewmodels/Cart';


interface IParams {
  id: number
}


@Entry
@Component
struct Detail {
  @State
  isShow: boolean = false;
  @State gid: number = 0;
  @State info: IGoods = new IGoodsModel({
    orderId: 0,
    title: '',
    price: '',
    content: '',
    orderStatus: 0,
    type: '',
    picture: '',
    ownName: '',
    cooperationName: null,
    createTime: '',
    updateTime: '',
    address: '',
  });

  getGoodsDetailByIdApi() {

    const xhr = http.createHttp();
    const url = `http://10.253.152.116:9090/order/selectById/${this.gid}`;

    xhr.request(url, {
      method: http.RequestMethod.GET,
    }, (error, data) => {
      if (error) {
        console.log(JSON.stringify(error));
      } else {
        const response = data.result as string;
        const goodsResponse = JSON.parse(response) as IDetailResponse;
        this.info = goodsResponse.data;
      }
    })
  }

  aboutToAppear(): void {
    const params = router.getParams() as IParams;
    this.gid = params.id;

    // 接下来根据 id 获取商品的详情
    this.getGoodsDetailByIdApi();

  }

  @Builder
  showInfo() {
    Column() {
      List() {
        ListItem() {
          Text(`买家姓名: ${this.info.ownName}`)
        }.padding({ left: 20, right: 20 }).height(60)

        ListItem() {
          Text(`买家地址: ${this.info.address}`)
        }.padding({ left: 20, right: 20 }).height(60)

        ListItem() {
          Row() {
            Button("取消").type(ButtonType.Normal).onClick(() => {
              this.isShow = false;
            })
          }.width('100%').justifyContent(FlexAlign.Center)
        }.padding({ left: 20, right: 20 }).height(60)
      }
      .divider({
        strokeWidth: 1,
        color: '#f1f1f1',
        startMargin: 20,
        endMargin: 20
      })
    }
  }

  build() {
    Stack({ alignContent: Alignment.Top }) {
      Stack({ alignContent: Alignment.Start }) {
        Text('详细信息')
          .width('100%')
          .height(60)
          .fontSize(20)
          .width('100%')
          .textAlign(TextAlign.Center)
        Image($r('app.media.iv_back_selected')).width(40).height(40)
          .onClick(() => {
            router.back();

          }).margin({ left: 10 })
      }.height(60).width('100%').margin({ top: 10 }).zIndex(1)

      Column() {
        Image(`http://106.52.75.114/file/order/${this.info.picture}`)
          .width('100%')
          .height(280)
          .margin({ bottom: 8 })
          .borderRadius(10)
        Flex({ justifyContent: FlexAlign.Start, alignItems: ItemAlign.Center }) {
          Text(this.info.title).fontSize(30)
        }.height(60)

        Divider().margin(10).color(Color.Gray)
        Flex({ justifyContent: FlexAlign.Start, alignItems: ItemAlign.Start }) {
          Text(this.info.content).fontSize(20)
        }.height(160).padding({ left: 10 })

        Flex({ justifyContent: FlexAlign.Start, alignItems: ItemAlign.Center }) {
          Text(`￥${this.info.price}`).fontSize(25).fontColor(Color.Red)
        }.height(40).padding({ left: 10 })

        Flex({ justifyContent: FlexAlign.SpaceBetween, alignItems: ItemAlign.Center }) {
          Text(`发布时间: ${this.info.createTime}`).fontSize(16)
          Text(`最近修改时间: ${this.info.updateTime}`).fontSize(16)
        }.height(50).padding({ left: 10 }).margin({ bottom: 10 })

        Flex({ justifyContent: FlexAlign.SpaceAround, alignItems: ItemAlign.Center }) {
          Row() {
            Image($r('app.media.map')).width(20).height(20).margin({ bottom: 5 })
            Column() {
              // Text(this.info.address)
              // Text(`${this.info.type=="needs"?"买家":"卖家"}距您${this.distance}公里`)
            }
            .onClick(() => {
              // let fromLat = AppStorage.get("lat") as number
              // let fromLon = AppStorage.get("lon") as number
              // let toLat = this.lat
              // let toLon = this.lon
              // if(fromLat&&fromLon&&toLat&&toLon){
              //   router.pushUrl({
              //     url:"pages/MapPage",
              //     params: {
              //       fromLat,
              //       fromLon,
              //       toLat,
              //       toLon
              //     }
              //   })
              // }

            })
          }

          Column() {
            Button('加入购物车')
              .visibility(this.info.type == 'goods' ? Visibility.Visible : Visibility.None)
              .backgroundColor(Color.Red)
              .onClick(async  () => {
                /*
                 * 添加商品到购物车
                 * 1. 应该先判定本地存储里面是否有 token  如果没有,则提示登录
                 * 如果有 token 则不需要登录,应该是调用加入购物车的接口
               * */
                const token = AppStorage.get<string>('token');
                if (token) {
                  // AlertDialog.show({ message: '加入购物车成功' })
                  // 调用购物车添加的接口
                  const response = await addCart<IAddCartResponse>(this.info.orderId);
                  if(response.flag){
                    AlertDialog.show({message: '添加成功'});
                  }else{
                    AlertDialog.show({message: response.message + ':' + response.data})
                  }


                } else {
                  AlertDialog.show({
                    title: '提示',
                    message: "请先登录！",
                    primaryButton: {
                      value: '确定',
                      action: () => {
                        //  如果要使用  router.pushUrl 做页面的跳转
                        // 满足两个条件
                        // 1. 当前跳转的页面必须使用 @Entry 进行修饰 代表是一个入口页面
                        // 2. 当前页面必须在 main_pages.json 文件里面进行注册
                        router.pushUrl({
                          url: 'pages/Login'
                        })
                      }
                    }
                  })
                }
              })
            Button('联系买家')
              .visibility(this.info.type == 'needs' ? Visibility.Visible : Visibility.None)
              .onClick(() => {
                this.isShow = true;
              })
              .bindSheet($$this.isShow, this.showInfo(), {
                height: "30%"
              })
          }
        }.margin({ bottom: 10 })

      }
      .zIndex(-1)
      .margin({
        top: 70,
        bottom: 10,
        left: 10,
        right: 10
      })

    }
    .width('100%')
    .height('100%')
  }
}
