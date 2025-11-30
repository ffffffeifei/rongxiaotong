import { delCart, getCartList, updateCart } from "../apis/cart";
import { ICartItem, ICartListResponse, IDelResponse, IUpdateCartResponse } from "../viewmodels/Cart";
import router from "@ohos.router";

@Component
export default struct Cart {
  @State
  cartList: ICartItem[] = [];
  @State
  isLogin: boolean = false;

  async aboutToAppear() {
    this.checkLoginStatus();

  }

  checkLoginStatus() {
    const token = AppStorage.get<string>('token');
    if (token) {
      this.isLogin = true;
      this.getUserCartList();
    } else {
      this.isLogin = false;
    }
  }

  async getUserCartList() {
    const response = await getCartList<ICartListResponse>();
    if (response.flag) {
      // 购物车列表
      this.cartList = response.data;

    } else {
      AlertDialog.show({ message: response.message + ':' + response.data });
    }
  }

  build() {
    Scroll() {
      if(this.isLogin){
        if(this.cartList.length > 0){
          Column() {
            Text('购物车基本信息展示')
            ForEach(this.cartList, (item: ICartItem, index: number) => {
              Column() {
                Text('商品名称: ' + item.title)
                Text('商品的价格: ¥:' + item.price);
                Button('+')
                  .onClick(async () => {
                    item.count++;
                    if (item.count > 100) {
                      AlertDialog.show({ message: '最多购买99件' });
                      return;
                    }
                    const response = await updateCart<IUpdateCartResponse>(item.shoppingId, item.count)
                    if (response.flag) {
                      // 更新一下购物车信息
                      this.getUserCartList();
                    } else {
                      AlertDialog.show({ message: response.message + ':' + response.data })
                    }
                  })
                Text('数量: ' + item.count)
                Button('-')
                  .onClick(async () => {
                    item.count--;
                    if (item.count < 1) {
                      AlertDialog.show({ message: '最少购买1件' });
                      return;
                    }
                    const response = await updateCart<IUpdateCartResponse>(item.shoppingId, item.count)
                    if (response.flag) {
                      // 更新一下购物车信息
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
                  })
              }.margin({
                top: 10,
                bottom: 10
              })
              .border({ width: 2, color: '#ccc' })
            })

          }
          .width('100%')
        }else{
          Button('购物车空空如也,赶快加入吧~')
            .onClick(()=>{

            })
        }
      }else{
        Button('前往登录')
          .onClick(()=>{
            router.pushUrl({
              url: 'pages/Login'
            })
          })
      }

    }
    .width('100%')
    .height('100%')
  }
}