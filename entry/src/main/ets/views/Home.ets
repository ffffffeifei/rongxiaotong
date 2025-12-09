import http from '@ohos.net.http';
import { IGoodsItem } from '../models/Home';
import { IGoodsResponse } from '../viewmodels/Home';
import { promptAction, router } from '@kit.ArkUI';
import { baseUrl } from '../apis/BaseData';
import { getLocation, getMyIP } from '../apis/CityApi';
import { Results } from '../viewmodels/Result';
import { CityInfo } from '../viewmodels/CityInfo';

//目前做的这些页面，或者是qpp应用 都有路由的概念

//路由的概念最先是后端，指的是一个url地址对应于一个应用程序

@Component
export default struct Home {
  @State cityName: string = '青岛市';
  @State word: string = '';
  @State imageSrc: Resource [] = [];
  private scroller: Scroller = new Scroller();

  @State
  goodsList: IGoodsItem[] = [];

  // 定义一个方法,调用接口
  // 该接口返回的商品信息,存在两种类型的商品,一种是卖的商品(卖家) 一种是求购信息(买家)
  getGoodsListApi() {
    const xhr = http.createHttp();
    const url = `${baseUrl}/order/All/1`;

    xhr.request(url, {
      method: http.RequestMethod.GET,
    }, (error, data) => {
      if (error) {
        console.log(JSON.stringify(error));
      } else {
        const response = data.result as string;
        const goodsResponse = JSON.parse(response) as IGoodsResponse;

        this.goodsList = goodsResponse.data.list;
      }
    })


  }


  // 一般叫做 生命周期函数  也有的地方叫做 钩子函数 hooks
  async aboutToAppear() {
    this.initializeImageData()
    this.getGoodsListApi()
    let resultIP = await getMyIP()
    let regex: RegExp = new RegExp('\n');
    let ip = resultIP.result.toString().replace(regex, "");
    let resultLatLng = await getLocation(ip)
    let getResult = JSON.parse(resultLatLng.result.toString()) as Results<CityInfo>
    this.cityName = getResult.result!.cityName
  }



  initializeImageData() {
    this.imageSrc = [
      $r('app.media.banner_00'),
      $r('app.media.banner_01'),
      $r('app.media.banner_02'),
      $r('app.media.banner_03'),
      $r('app.media.banner_04'),
      $r('app.media.banner_05')
    ]
  }

  build() {
    Column() {
      Column() {
        Text('基于HarmonyOS的数智农业融销管系统').fontColor(Color.White)
          .fontSize(19)
          .margin({ top: 15 })
        Row() {
          Row() {
            Text(this.cityName)
              .padding({ left: 5 })
            Text().height(35).border({ width: 1, color: '#C6C9CD' })
              .margin({ left: 5 })
            Image($r('app.media.Search_1')).width(20).height(20).margin({ left: 10 })
            TextInput({ placeholder: '搜索' })
              .onChange((val: string) => {
                this.word = val;
              })
              .layoutWeight(1)
              .borderWidth(0)
              .borderRadius(1)
              .backgroundColor(Color.White)
              .height(50)
              .placeholderColor(Color.Gray)
            Button('确定').margin({ right: 10 }).backgroundColor(Color.Transparent)
              .fontColor(Color.Gray)
          }.backgroundColor(Color.White).width('95%')
          .margin(10).borderRadius(5)
        }

      }
      .backgroundImage($r('app.media.topbg'))

      Flex({ direction: FlexDirection.Column, alignItems: ItemAlign.Center, justifyContent: FlexAlign.Center }) {
        Swiper() {
          ForEach(this.imageSrc, (item: Resource) => {
            Image(item).borderRadius(20)
          }, (item: Resource, index) => index.toString())
        }.autoPlay(true)
        .loop(true)
        .duration(1000)
      }.width('95%').height(150).margin({ right: 20, left: 20 })


      Flex({ justifyContent: FlexAlign.SpaceAround }) {
        Column() {
          Image($r('app.media.image1')).width(70).aspectRatio(1).margin({ bottom: 10 })
            .fillColor(Color.White)
          Text('商品货源').fontSize(14)
        }.onClick(() => {
          router.pushUrl({
            url: 'pages/GoodsPage',
            params: {
              type: 'goods'
            }
          })
        })

        Column() {
          Image($r('app.media.icon2')).width(70).aspectRatio(1).margin({ bottom: 10 })
          Text('求购需求').fontSize(14)
        }.onClick(() => {
          router.pushUrl({
            url: 'pages/GoodsPage',
            params: {
              type: 'needs'
            }
          })
        })

        Column() {
          Image($r('app.media.icon3')).width(70).aspectRatio(1).margin({ bottom: 10 })
          Text('农业知识').fontSize(14)
        }.onClick(() => { //添加到KnowledgePage的跳转
          router.pushUrl({ url: "pages/KnowledgeList" })
        })

        Column() {
          Image($r('app.media.icon4')).width(70).aspectRatio(1).margin({ bottom: 10 })
          Text('专家指导').fontSize(14)
        }.onClick(() => { //添加到专家模块的跳转
          if (AppStorage.get<string>('token')) {
            router.pushUrl({ url: "pages/ExpertPage" })
          } else {
            promptAction.showToast({ message: "请先登录！", duration: 2000 })
          }
        })
      }.margin({ top: 20, bottom: 20 })

      Scroll(this.scroller) {
        Flex({ wrap: FlexWrap.Wrap, justifyContent: FlexAlign.SpaceBetween }) {
          ForEach(this.goodsList, (item: IGoodsItem, index: number) => {
            Column() {
              Image('http://106.52.75.114/file/order/' + item.picture )
                .height(100).width('100%')
              // es6 反引号 字符串模板拼接
              // Image(`http://106.52.75.114/file/order/${item.picture}` )

              Column() {
                Row() {
                  // item.type 属性的值如果是 goods 代表是出售的商品(卖家的行为)
                  // item.type 属性的值如果是 needs 代表是求购的商品(买家的行为)
                  Image(item.type == 'goods' ? $r('app.media.gong') : $r('app.media.xu')).width(30).height(30)
                  Text(item.title)
                    .height(30)
                    .lineHeight(30)
                    .margin({ left: 10 })
                    .fontSize(18)
                    .fontWeight(FontWeight.Bolder)
                    .textOverflow({ overflow: TextOverflow.Ellipsis })
                }.margin({ top: 5 })

                Row() {
                  Text(item.content)
                    .textOverflow({ overflow: TextOverflow.Clip })
                    .maxLines(1)
                    .width('100%')
                    .height(30)
                    .lineHeight(30)
                }

                Row() {
                  Text(`￥${item.price}`).fontColor(Color.Red).fontSize(18)
                }.height(20).justifyContent(FlexAlign.SpaceBetween).width('100%')
              }.layoutWeight(1).width('100%').alignItems(HorizontalAlign.Start)

            }
            .shadow(ShadowStyle.OUTER_DEFAULT_XS) //设置阴影
            .width('47%')
            .height(200)
            .borderRadius(5)
            .borderWidth(1)
            .borderColor('#ffffff')
            .margin(5)
            .padding(10)
            .onClick(() => { //添加到商品/需求详情的跳转
              //无法跳转的排查
              //1.控制台打印
              //console.log('click-data...')
              //url必须合法且存在
              //2.pages必须是由entry修饰,并且在resources/base/profile/main_pages.json里有页面信息

              router.pushUrl({
              //  url: 'pages/GoodsInfoPage',
              url: 'pages/Detail',
              params: {id: item.orderId}
              })
            })
          })

        }.width('100%')
      }
      .scrollable(ScrollDirection.Vertical)
      .height(400)
      .margin({ top: 10, right: 10, left: 10 })
      .padding({bottom: 80})
      .onScrollEdge(() => {
        if (this.word == '') {
          //this.getAllGoods(this.pageNum + 1)
        } else {
          //this.getGoodsByParam(this.pageNum + 1)
        }
      })

    }
  }
}