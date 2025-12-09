import { ICartItem, ICartListResponse, IDelResponse, IUpdateCartResponse } from "../viewmodels/Cart";
import { delCart, getCartList, updateCart } from "../apis/cart";
import { router } from "@kit.ArkUI";

@Component
export default struct Cart {

  @State
  cartList: ICartItem[] = [];

  @State
  isLogin: boolean = false;

  //新增
  // 是否全选
  @State
  isAllSelected: boolean = false;

  // 商品列表长度
  @State
  ItemLength: number = 0;

  // 默认收货地址
  @State
  defaultAddress: Address = {
    id: 0,
    ownName: '',
    consignee: 'admin',
    phone: '',
    addressDetail: '地址不详',
    isDefault: true
  }

  // 收货地址列表
  @State
  addresses: Address[] = [];

  // 选中的商品
  @State
  chs: IGoods[] = [];

  // 是否显示地址栏
  @State
  show: boolean = false;

  // 总价格
  @State
  totalPrice: number = 0;

  @State
  checkBoxNames: Array<string> = []

  //控制显示完成和编辑
  @State
  isFlag: boolean = true;

  // 选中的总数
  @State
  selectedCount: number = 0;

  //用户id
  @State
  userId: string = '';
  @State
  selectAddressIndex: number = 0;
  @StorageProp('token') token: string = ''
  //使用@Watch进行监听
  @Link @Watch('onPageVisibilityChange') pageVisible: boolean;

  onPageVisibilityChange() {
    this.getCarInfo()
    this.getAddress()
  }

  //获取购物车列表信息（页面初始化时触发）
  async aboutToAppear() {
    this.checkLoginStatus();
  }

  checkLoginStatus(){
    const token = AppStorage.get<string>('token');
    if(token) {
      this.isLogin = true;
      this.getUserCartList();
    } else {
      this.isLogin = false;
    }

  }

  async getUserCartList(){
    const response = await getCartList<ICartListResponse>();
    if(response.flag){


    }else{
      AlertDialog.show({message: response.message + ':' + response.data});
    }
  }

  // 商品详情页
  @Builder
  GoodsItem() {
    // 是否选中，当点击时选中或者取消选中
    Row() {
      Row() {
        Image( 1 > 2 ? $r('app.media.selected_on') : $r('app.media.selected_off'))
          .width(20).height(20)
      }.width(45).height('100%').justifyContent(FlexAlign.Center)
      .onClick(() => {
      })

      Image('http://106.52.75.114/file/order/0cb58391ab754653abe7958c6b4febc4.jpg').width(90)
        .border({ width: 0.5, color: '#CFCFCF', radius: 5 })
        .margin({ top: 8, bottom: 8, right: 8 })
      Column() {
        Text(item.title).fontSize(15).fontColor('#ff323232')
        Text(item.contnet)
          .fontSize(13)
          .fontColor('#ff6a6a6a')
          .borderRadius(5)
          .padding({
            left: 5,
            right: 5,
            top: 2,
            bottom: 2
          })
          .margin({ top: 5 })
        Blank()
        Row() {
          Text('￥' + item.price).fontSize(15).fontColor('#dc1c22')
          Blank()
          Row() {
            Text('－')
              .fontColor('#484848')
              .fontSize(10)
              .width(18)
              .height(18)
              .textAlign(TextAlign.Center)
              .onClick(() => {
                this.addOrSubtractOperation(item, index, -1)
              })
            Divider().strokeWidth(1).color('#a1a1a1').vertical(true).height(18)
            Text('' + item.count)
              .width(30)
              .height(18)
              .fontSize(13)
              .fontColor('#484848')
              .textAlign(TextAlign.Center)
            Divider().strokeWidth(1).color('#a1a1a1').vertical(true).height(18)
            Text('＋')
              .fontColor('#484848')
              .fontSize(14)
              .width(18)
              .height(18)
              .textAlign(TextAlign.Center)
              .onClick(() => {
                this.addOrSubtractOperation(item, index, 1)
              })
          }.border({ width: 1, color: '#a1a1a1', radius: 3 })
        }.width('100%').margin({ top: 5 }).alignItems(VerticalAlign.Bottom)
      }
      .layoutWeight(1)
      .height('100%')
      .padding({ top: 15, bottom: 15, right: 10 })
      .justifyContent(FlexAlign.Start)
      .alignItems(HorizontalAlign.Start)
    }.width('100%').height(120).backgroundColor(Color.White).margin({ bottom: 5 })
  }


  build() {
    Scroll() {
      if(this.isLogin){
        if(this.cartList.length > 0){
          Column() {
            Text("购物车")
              .width('100%')
              .height('40%')
              .fontSize(20)
              .width('100%')
              .textAlign(TextAlign.Center)
            Row() {
              Row() {

              }
            }
            ForEach(this.cartList, (item: ICartItem, index: number) => {
              Column() {
                Text('商品名称：' + item.title);
                Text('商品的价格：￥：' + item.price);
                Button('+')
                  .onClick(async () => {
                    item.count++;
                    if (item.count > 100) {
                      AlertDialog.show({ message: '最大的购买容量为99' });
                      return;
                    }
                    const response = await updateCart<IUpdateCartResponse>(item.shoppingId, item.count)
                    if (response.flag) {
                      //更新一下购物车信息
                      this.getUserCartList()
                    } else {
                      AlertDialog.show({ message: response.message + ':' + response.data })
                    }
                  })
                Text('数量：' + item.count);
                Button('-')
                  .onClick(async () => {
                    item.count--;
                    if (item.count < 1) {
                      AlertDialog.show({ message: '最少购买1件' });
                      return;
                    }
                    const response = await updateCart<IUpdateCartResponse>(item.shoppingId, item.count)
                    if (response.flag) {
                      //更新一下购物车信息
                      this.getUserCartList();
                    } else {
                      AlertDialog.show({ message: response.message + ':' + response.data })
                    }
                  })


                Button('删除')
                  .onClick(async () => {
                    const response = await delCart<IDelResponse>(item.shoppingId);
                    if (response.flag) {
                      this.getUserCartList();
                    } else {
                      AlertDialog.show({ message: response.data + ':' + response.message })
                    }
                  });
              }.margin({
                top: 10,
                bottom: 10
              })
              .border({ width: 2, color: '#ccc' })
            })

          }
          .width('100%')
        } else {
          //已登录 购物车为空
          Column(){
            //图片
            Image($r('app.media.illustration_3x'))
              .width(200)
              .height(200)

            Text('购物车是空的！')
              .fontSize(24)
              .fontWeight(400)
              .fontColor('#000000')
              .height(50)
              .lineHeight(50)

            Text('快去看看吧！')
              .fontSize(16)
              .fontColor('#666666')
              .height(30)
              .lineHeight(30)

            Button('去购物')
              .width(260)
              .height(60)
              .backgroundColor('#059669')
              .fontColor(Color.White)
              .fontSize(16)
              .borderRadius(12)
              .margin({ top: 30 })
              .fontWeight(400)
              .onClick(() => {
                router.pushUrl({
                  url: 'pages/Index',
                })
              })
          }
          .width('100%')
          .height('100%')
          .justifyContent(FlexAlign.Center)
          .alignItems(HorizontalAlign.Center)
        }
      }
      else {
        //未登录
        Column(){
          Image($r('app.media.illustration_3x'))
            .width(200)
            .height(200)

          Text('未登录')
            .fontSize(24)
            .height(50)
            .lineHeight(50)
            .fontWeight(400)
            .fontColor('#000000')

          Text('请先登录')
            .fontSize(16)
            .fontColor('#FFFFFF')
            .height(30)
            .lineHeight(30)

          Button('去登录')
            .fontSize(16)
            .fontColor('#FFFFFF')
            .backgroundColor('#059669')
            .height(60)
            .width(260)
            .borderRadius(12)
            .margin({ top: 30 })
            .fontWeight(400)
            .onClick(() => {
              router.pushUrl({
                url: 'pages/Login'
              })
            })
        }
        .width('100%')
        .height('100%')
        .justifyContent(FlexAlign.Center)
        .alignItems(HorizontalAlign.Center)
      }
    }
    .width('100%')
    .height('100%')
  }
}


