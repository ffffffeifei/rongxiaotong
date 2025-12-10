import http from '@ohos.net.http';
import { IGoodsItem } from '../models/Home';
import { IGoodsResponse } from '../viewmodels/Home';
import { promptAction, router } from '@kit.ArkUI';
import { baseUrl } from '../apis/BaseData';
import { getCity, getLocation, getMyIP } from '../apis/CityApi';
import { Results } from '../viewmodels/Result';
import { CityInfo } from '../viewmodels/CityInfo';
import { geoLocationManager } from '@kit.LocationKit';
import { BusinessError } from '@kit.BasicServicesKit';

interface HmsAddress {
  locality?: string;
  adminArea?: string;
}

interface HmsSite {
  address: HmsAddress;
}

interface HmsResponse {
  sites?: HmsSite[];
}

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

    try {
      // 1. 检查位置服务是否开启 (模拟器环境下可能判断不准，先尝试直接获取)
      // let isLocationEnabled = geoLocationManager.isLocationEnabled();
      // if (!isLocationEnabled) {
      //   promptAction.showToast({ message: '请开启系统位置服务', duration: 3000 });
      //   this.cityName = "定位未开启";
      //   return;
      // }

      // 2. 获取当前位置
      // 增加参数优先获取快速定位，防止超时
      let requestInfo: geoLocationManager.CurrentLocationRequest = {
        'priority': geoLocationManager.LocationRequestPriority.FIRST_FIX,
        'scenario': geoLocationManager.LocationRequestScenario.UNSET,
        'maxAccuracy': 0
      };
      
      let location = await geoLocationManager.getCurrentLocation(requestInfo);
      AppStorage.setOrCreate('lat', location.latitude);
      AppStorage.setOrCreate('lon', location.longitude);
      
      // 3. 调用HMS逆地理编码接口
      let result = await getCity(location.latitude, location.longitude);
      
      // 4. 解析返回结果
      let data = JSON.parse(result.result.toString()) as HmsResponse;
      if (data.sites && data.sites.length > 0) {
        let address = data.sites[0].address;
        // 优先显示locality(城市)，如果没有则显示adminArea(省份/直辖市)
        this.cityName = address.locality || address.adminArea || "定位失败";
        // 成功提示
        // promptAction.showToast({ message: `定位成功: ${this.cityName}` });
      } else {
         this.cityName = "未知地点";
      }
    } catch (err) {
      console.error("Location error: " + JSON.stringify(err));
      // 错误提示，帮助定位问题
      let errorMsg = '定位失败';
      if (err.code === 3301000) { // 或者是具体的错误码
         errorMsg = '定位失败: 请授予应用定位权限';
      } else if (err.code === 3301100 || JSON.stringify(err).includes('3301100')) {
         // errorMsg = '定位失败: 位置服务未开启';
         // 模拟器特化处理：如果定位服务未开启，强制使用广州坐标进行演示
         try {
             promptAction.showToast({ message: '检测到模拟器定位关闭，自动使用测试坐标(广州)', duration: 2000 });
             // 使用用户截图中的坐标
             let lat = 23.125178;
             let lng = 113.280637;
             AppStorage.setOrCreate('lat', lat);
             AppStorage.setOrCreate('lon', lng);
             let result = await getCity(lat, lng);
             let data = JSON.parse(result.result.toString()) as HmsResponse;
             if (data.sites && data.sites.length > 0) {
                let address = data.sites[0].address;
                this.cityName = address.locality || address.adminArea || "定位失败";
             }
             return; // 成功回退，不再向下执行
         } catch (e) {
             console.error("Fallback error: " + JSON.stringify(e));
             errorMsg = '定位失败: 位置服务未开启且备用方案失败';
         }
      } else {
         errorMsg = `定位出错: ${JSON.stringify(err.message)}`;
      }
      promptAction.showToast({ message: errorMsg, duration: 3000 });
      this.cityName = "定位失败";
    }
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
