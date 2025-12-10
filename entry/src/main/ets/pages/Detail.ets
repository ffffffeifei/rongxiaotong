import router from '@ohos.router';
import http from '@ohos.net.http';
import { IDetailResponse, IGoods, IGoodsModel } from '../viewmodels/Detail';
import App from '@system.app';
import { addCart } from '../apis/cart';
import { IAddCartResponse } from '../viewmodels/Cart';
import { baseUrl } from '../apis/BaseData';
import { addToCar } from '../apis/CartApi';
import { Datas, Goods } from '../viewmodels/Goods';
import { promptAction } from '@kit.ArkUI';
import { geoLocationManager } from '@kit.LocationKit';
import { getlatlng } from '../apis/CityApi';

interface HmsLocation {
  lng: number;
  lat: number;
}

interface HmsSite {
  location: HmsLocation;
}

interface HmsGeocodeResponse {
  sites?: HmsSite[];
}

interface IParams {
  id: number
}

@Entry
@Component
struct Detail {
  // 要接收首页传递过来的商品主键ID? 在哪里收? aboutToAppear 如何收?
  // 需求根据用户的点击,显示对应的商品的详情
  @State isShow: boolean = false;
  @State gid: number = 0;
  // 在鸿蒙里面 在state 里面定义数据类型的时候,如果是对象,则需要为其指定初始值为非字面量的对象
  // 鸿蒙里面的规范,需要手工的进行实例对象传递
  // 我们要定义 IGoods 类型的类(构造函数),然后在使用 new IGoods(); 全部是使用第三方的工具实现的 i2c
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

  @State distance: string = '0';
  @State lat: number = 0; // Seller's lat
  @State lon: number = 0; // Seller's lon
  @State myLat: number = 0;
  @State myLon: number = 0;

  //该代码通过回调函数的方式获取服务器接口响应的内容
  //这样容易造成回调地狱（callback hell）
  //两种编程范式：
  //1.同步代码（代码从上倒下顺序执行）上面的代码不执行，下面的代码不会执行（阻塞，用户体验差）
  //2.异步代码：在代码里比较耗时的操作都将作为异步代码来运行，不会阻塞代码，但是会传递一个回调函数，当同步的代码执行完毕，如果耗时代码执行有结果后会通过回调函数把结果返回
  //3.但是如果我们在开发时，如果异步之间没有严格的依赖则没有问题，但如果异步代码之间有严格的依赖关系则会出问题
  //4.如何把异步嵌套的回调地狱使用同步的方式来避免
  //4.1 promise编程（pending->reject/fullfill）代码不优雅
  //4.2 async +
  getGoodsDetailByIdApi() {
    const xhr = http.createHttp();
    //接口前缀完全一样，要抽离出来
    const url = `${baseUrl}/order/selectById/${this.gid}`;

    xhr.request(url, {
      method: http.RequestMethod.GET,
    }, (error, data) => {
      if (error) {
        console.log(JSON.stringify(error));
      } else {
        const response = data.result as string;
        const goodsResponse = JSON.parse(response) as IDetailResponse;
        this.info = goodsResponse.data; // 商品的详情
        this.calculateDistance();
      }
    })
  }

  toRadians(degrees: number) {
    return degrees * (Math.PI / 180);
  }

  getDistance(lat1: number, lng1: number, lat2: number, lng2: number): string {
    const R = 6371; // km
    const dLat = this.toRadians(lat2 - lat1);
    const dLon = this.toRadians(lng2 - lng1);
    const phi1 = this.toRadians(lat1);
    const phi2 = this.toRadians(lat2);
    const a = Math.pow(Math.sin(dLat / 2), 2) + Math.pow(Math.sin(dLon / 2), 2) * Math.cos(phi1) * Math.cos(phi2);
    const c = 2 * Math.asin(Math.sqrt(a));
    const distance = R * c;
    return distance.toFixed(1);
  }

  async calculateDistance() {
    try {
      // 1. Get My Location
      try {
        let location = await geoLocationManager.getCurrentLocation();
        this.myLat = location.latitude;
        this.myLon = location.longitude;
        AppStorage.setOrCreate('lat', this.myLat);
        AppStorage.setOrCreate('lon', this.myLon);
      } catch (e) {
        const stLat = AppStorage.get('lat') as number;
        const stLon = AppStorage.get('lon') as number;
        if (stLat && stLon) {
          this.myLat = stLat;
          this.myLon = stLon;
        } else {
          this.myLat = 23.125178; // 广州演示坐标
          this.myLon = 113.280637;
        }
      }

      // 2. Get Seller Location from Address
      if (this.info.address) {
        let res = await getlatlng(this.info.address);
        let data = JSON.parse(res.result.toString()) as HmsGeocodeResponse;
        // Assuming structure of getlatlng response (Site Kit Geocoding)
        if (data.sites && data.sites.length > 0) {
          this.lat = data.sites[0].location.lat;
          this.lon = data.sites[0].location.lng;

          // 3. Calculate Distance
          this.distance = this.getDistance(this.myLat, this.myLon, this.lat, this.lon);
        }
      }
    } catch (err) {
      console.error("Distance error: " + JSON.stringify(err));
    }
  }

  async openMap() {
    if (!this.lat || !this.lon) {
      if (this.info.address) {
        let res = await getlatlng(this.info.address);
        let data = JSON.parse(res.result.toString()) as HmsGeocodeResponse;
        if (data.sites && data.sites.length > 0) {
          this.lat = data.sites[0].location.lat;
          this.lon = data.sites[0].location.lng;
        }
      }
    }
    if (!this.myLat || !this.myLon) {
      const stLat = AppStorage.get('lat') as number;
      const stLon = AppStorage.get('lon') as number;
      if (stLat && stLon) {
        this.myLat = stLat;
        this.myLon = stLon;
      }
    }
    router.pushUrl({
      url: "pages/MapPage",
      params: {
        fromLat: this.myLat,
        fromLon: this.myLon,
        toLat: this.lat,
        toLon: this.lon
      }
    })
  }

  aboutToAppear(): void {
    // 注意: 由于传递的参数的类型是用户自定义的, router 模块  getParams 需要开发者为其指定类型
    const params = router.getParams() as IParams; // 接收路由跳转时候传递的参数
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
              Text(this.info.address)
              Text(`${this.info.type=="needs"?"买家":"卖家"}距您${this.distance}公里`)
            }
          }
          .onClick(() => {
            this.openMap();
          })

          Column() {
            Button('加入购物车')
              .visibility( this.info.type == 'goods' ? Visibility.Visible : Visibility.None )
              .backgroundColor(Color.Red)
              .onClick(async () => {
                /*
                 * 添加商品到购物车
                 * 1.应该先判定本地存储里面是否有token 如果没有，则提示登录
                 * 如果有 token 则不需要登陆，应该是调用加入购物车的接口
               * */
                const token = AppStorage.get<string>('token');
                if(token){
                  let id = this.info.orderId
                  addToCar(this.info.orderId.toString()).then((res) => {
                    let rst = JSON.parse(res.result.toString()) as Datas<Goods>;
                    if (rst.code == 20000) {
                      promptAction.showToast({ message: "加入购物车成功！", duration: 2000 })
                    } else {
                      promptAction.showToast({ message: "加入购物车失败！", duration: 2000 })
                    }
                  })
                  // AlertDialog.show({message: '加入购物车成功'})
                  //
                  // //调用购物车接口
                  // const response = await addCart<IAddCartResponse>(this.info.orderId);
                  // if(response.flag){
                  //   AlertDialog.show({message: '添加成功'})
                  // }else {
                  //   AlertDialog.show({message: response.message + ':' + response.data})
                  // }
                } else {
                  AlertDialog.show({
                    title: '提示',
                    message: "请先登录！",
                    primaryButton: {
                      value: '确定',
                      action: () => {
                        router.pushUrl({
                          url: 'pages/Login'
                        })
                      }
                    }
                  })
                }
              })
            Button('联系买家')
              .visibility( this.info.type == 'needs' ? Visibility.Visible : Visibility.None )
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

