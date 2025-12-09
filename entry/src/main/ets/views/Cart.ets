import { ICartItem, ICartListResponse, IDelResponse, IUpdateCartResponse, IAddCartResponse, Datas } from "../viewmodels/Cart";
import { delCart, getCartList, updateCart } from "../apis/cart";
import { router } from "@kit.ArkUI";
import { IGoods } from "../viewmodels/Detail";
import { Address } from "../viewmodels/Address";
import promptAction from '@ohos.promptAction';
import { buyGoods, deleteCarGoods, getAllAddress, getCarInfoList, getDefaultAddress, updateCarGoodsInfo } from '../apis/CartApi';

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
  itemLength: number = 0;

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
  isEdit: boolean = true;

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
  @Prop @Watch('onPageVisibilityChange') pageVisible: boolean=false;

  //页面可见性变化时重新加载数据
  onPageVisibilityChange() {
    if(this.isLogin) {
      this.getUserCartList();
      this.getAddress();
    }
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
      this.getAddress();
    } else {
      this.isLogin = false;
    }
  }

  async getUserCartList(){
    getCarInfoList().then((res) => {
      let datas = JSON.parse(res.result.toString()) as Datas<ICartItem[]>
      if (datas.data !== null && datas.data !== undefined) {
        let carData = datas!.data
        if (carData !== undefined) {
          carData.forEach((item) => {
            this.cartList.push(item)
          })
        }
      }
      this.itemLength = this.cartList.length
      this.cartList.forEach(item => {
        let a = item
      })
      let data = this.cartList
    })
  }

  // 获取默认地址和所有地址
  getAddress() {
    //获取默认地址
    getDefaultAddress().then((res) => {
      let datas = JSON.parse(res.result.toString()) as Datas<Address>
      let address = datas.data
      if (address !== null && address !== undefined) {
        this.defaultAddress = address
      }
    })
    //获取所有地址
    getAllAddress().then((res) => {
      let datas = JSON.parse(res.result.toString()) as Datas<Address[]>
      let list = datas.data
      if (list !== null && list !== undefined) {
        for (let item of list) {
          this.addresses.push(item)
        }
      }
    })
  }

  //处理地址数据
  showAddress(str: string) {
    let n = str.length
    if (n > 15) {
      return str.substring(0, 15) + '...'
    }
    return str;

  }

  //转化对象
  selectOperation(item: ICartItem, index: number) {
    this.cartList.splice(index, 1, item)
    this.calculateTotalPrice()
  }

  // 计算合计
  calculateTotalPrice() {
    let total = 0
    this.selectedCount = 0
    for (const item of this.cartList) {
      if (item.isSelected) {
        this.selectedCount++
        total += parseFloat(item.price) * parseInt(item.count.toString())
      }
    }
    this.totalPrice = total
    this.isAllSelected = this.selectedCount === this.cartList.length
  }

  // 加/减操作
  addOrSubtractOperation(item: ICartItem, index: number, type: -1 | 1) {
    if (item.count == 1 && type === -1) {
      return
    }
    item.count += type
    //替换元素
    this.cartList.splice(index, 1, item)
    this.calculateTotalPrice()
    this.updateCarGoodsNum(item);
  }

  //修改商品的购买数量
  updateCarGoodsNum(item: ICartItem) {
    updateCarGoodsInfo(item.shoppingId, item.count).then((res) => {
      console.info("=============data=====", JSON.stringify(res))
    })
  }

  //删除操作
  doDeleteGoods() {
    AlertDialog.show({
      title: '提示',
      message: this.isAllSelected ? '清空购物车？' : '删除已选中的商品？',
      primaryButton: {
        value: '取消',
        action: () => {
          console.info('Callback when the second button is clicked')
        }
      },
      secondaryButton: {
        value: '确定',
        action: async () => {
          //提交后端删除数据
          for (let item of this.cartList) {
            if (item.isSelected) {
              this.selectedCount = 0
              //异步操作
              await deleteCarGoods(item.shoppingId)
            }
          }
          if (this.isAllSelected) {
            this.cartList = []
            this.totalPrice = 0
            this.isAllSelected = false
            this.getUserCartList()
          } else {
            const newArray: ICartItem[] = []
            for (const item of this.cartList) {
              if (!item.isSelected) {
                newArray.push(item)
              }
            }
            this.cartList = newArray
            this.calculateTotalPrice()
          }
        }
      }
    });
  }

  // 商品详情页
  @Builder
  GoodsItem(item: ICartItem, index: number) {
    // 是否选中，当点击时选中或者取消选中
    Row() {
      Row() {
        Image( item.isSelected ? $r('app.media.selected_on') : $r('app.media.selected_off'))
          .width(20).height(20)
      }.width(45).height('100%').justifyContent(FlexAlign.Center)
      .onClick(() => {
        item.isSelected = !item.isSelected
        this.selectOperation(item, index)
      })

      Image('http://106.52.75.114/file/order/'+ item.picture).width(90)
        .border({ width: 0.5, color: '#CFCFCF', radius: 5 })
        .margin({ top: 8, bottom: 8, right: 8 })
      Column() {
        Text(item.title).fontSize(15).fontColor('#ff323232')
        Text(item.content)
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
    Column() {
      if(this.isLogin){
        if(this.cartList.length > 0){
          Column() {
            Text('购物车')
              .width('100%')
              .height('40%')
              .fontSize(20)
              .width('100%')
              .textAlign(TextAlign.Center)
            Row() {
              Row() {
                if (this.defaultAddress !== null && this.defaultAddress != undefined &&this.defaultAddress.id!=0) {
                  Image($r('app.media.dingwei')).width(15).aspectRatio(1).margin({ left: 0, right: 5 })
                  Text(this.showAddress(this.defaultAddress.addressDetail))
                    .fontSize(15)
                    .onClick(() => {
                      this.show = true
                    })
                }else{
                  Text("无默认收货地址信息")
                    .fontSize(15)
                }
              }.margin({
                left: 5
              })

              Blank()
              Image($r('app.media.edit2')).width(15).aspectRatio(1).margin({ left: 0, right: 5 })
              Text(this.isEdit ? '编辑' : '完成').fontSize(16).fontColor('#17e198')
                .onClick(() => {
                  this.isEdit = !this.isEdit;
                })

            }.height('60%').width('100%')
            .padding({ left: 0, right: 20 })
            .backgroundColor('#f3f3f3')
          }
          .height("12%")

          Stack() {
            Column() {
              Row() {
                Text("共 " + this.cartList.length + " 种").margin({ left: 20 }).width('100%')
                  .fontSize(17)
              }.height(50).backgroundColor('rgba(255,255,255,0.5)')
              .margin({ bottom: 5 })

              List() {
                ForEach(this.cartList, (item: ICartItem, index: number) => {
                  ListItem() {
                    this.GoodsItem(item, index)
                  }
                  .shadow(ShadowStyle.OUTER_DEFAULT_XS) //设置阴影
                })
              }
              .height('70%')
              .layoutWeight(1)
              .onAppear(() => {

              })
              .visibility(this.show ? Visibility.Hidden : Visibility.Visible)


              //显示用户地址
              Panel(this.show) {
                Column() {
                  Text('更换地址').height(50)
                  Divider()
                  List() {
                    ForEach(this.addresses, (item: Address, index) => {
                      ListItem() {
                        Row() {
                          Radio({ value: item.id.toString(), group: 'addgroup' }).checked(item.isDefault)
                            .onChange((isChecked: boolean) => {
                              if (isChecked) {
                                this.selectAddressIndex = index;
                              }
                            })
                          Text(item.addressDetail)
                          Text(item.phone)
                        }.width('100%').height(50)
                      }.padding(10)
                    })
                  }

                  Button("选择地址", { type: ButtonType.Normal })
                    .width('90%')
                    .onClick(() => {
                      this.defaultAddress = this.addresses[this.selectAddressIndex];
                      this.show = false;
                    })
                    .borderRadius(10)
                    .height(40)
                    .margin({ top: 20 })
                }
              }
              .type(PanelType.Foldable)
              .mode(PanelMode.Half)
              //.dragBar(true) // 默认开启
              // .halfHeight(900) // 默认一半
              .fullHeight(700)
              .onChange((width: number, height: number, mode: PanelMode) => {
                console.info(`width:${width},height:${height},mode:${mode}`)
              })
            }

          }.padding({ bottom: 70 })
          .height('75%')

          Row() {
            Row() {
              Image(this.isAllSelected ? $r('app.media.selected_on') : $r('app.media.selected_off'))
                .width(22)
                .height(22)
              Text('全选').fontSize(15).margin({ left: 5, top: 3 })
            }.onClick(() => {
              let temp = this.cartList;
              this.cartList = [];
              this.isAllSelected = !this.isAllSelected
              for (const item of temp) {
                item.isSelected = this.isAllSelected
                this.cartList.push(item)
              }
              this.calculateTotalPrice()
            })

            Blank()
            if (this.totalPrice > 0 && this.isEdit) {
              Text('合计：').fontSize(15).fontColor('#808080')
              Text('￥').fontSize(15).fontColor('#dc1c22').baselineOffset(-2)
              Text('' + this.totalPrice.toFixed(2)).fontSize(15).fontColor('#dc1c22')
            }
            if (this.isEdit) {
              Text(this.selectedCount == 0 ? '结算' : '结算(' + this.selectedCount + ')')
                .enabled(this.selectedCount == 0 ? false : true)
                .width(80)
                .height(32)
                .backgroundColor('#17e198')
                .fontColor(Color.White)
                .fontSize(16)
                .textAlign(TextAlign.Center)
                .borderRadius(20)
                .margin({ left: 10 })
                .onClick(() => {
                  if (this.defaultAddress === null || this.defaultAddress.id === 0) {
                    promptAction.showToast({
                      message: '请先创建默认收货地址',
                      duration: 2000
                    })
                    return;
                  } else {
                    let buyItems: ICartItem[] = []
                    let noBuyItems: ICartItem[] = []
                    this.cartList.forEach((item: ICartItem) => {
                      let a = item
                      if (item.isSelected) {
                        buyItems.push(item)
                      } else {
                        noBuyItems.push(item)
                      }
                    })
                    let userId = this.defaultAddress.id;
                    buyGoods(userId, this.totalPrice, buyItems).then((res) => {
                      let data = (JSON.parse(res.result.toString())) as Datas<ICartItem>
                      if (data.code === 20000) {
                        this.cartList = noBuyItems;
                        router.replaceUrl({ url: 'pages/BuyResultPage' })
                      }
                      promptAction.showToast({
                        message: data.message,
                        duration: 2000
                      })
                    })
                  }
                })
            } else {
              Text("删除")
                .width(80)
                .height(32)
                .backgroundColor(Color.White)
                .fontColor(Color.Gray)
                .fontSize(15)
                .textAlign(TextAlign.Center)
                .borderRadius(20)
                .onClick(() => {
                  this.doDeleteGoods();
                })
            }
          }
          .visibility(this.show ? Visibility.Hidden : Visibility.Visible)
          .width('100%')
          .height('13%')
          .backgroundColor('rgba(255,255,255,0.2)')
          .padding({ left: 20, right: 20 })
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


