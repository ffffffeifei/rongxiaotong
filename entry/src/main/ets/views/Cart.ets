
// 开发: 一般都是分文件进行管理,这种一般也叫做模块化开发
// 1. 每个模块都是独立(彼此之间没有联系)
// 2. 模块里面的成员默认都是私有,只能在当前的模块使用,如果要给其他的模块使用,则线暴露处理  export default
// 3. 其他的模块可以通过 import 进行导入使用


import { ICartItem, ICartListResponse, IDelResponse, IUpdateCartResponse } from "../viewmodels/Cart";
import { delCart, getCartList, updateCart } from "../apis/cart";
import { router } from "@kit.ArkUI";


// @单词 这个专业的术语叫做 装饰器, 来修饰下面的代码
// export default  代表是把当前的这个组件导出

// struct 类似 以前面向对象里面的 Class 关键字

@Component
export default struct Cart {

  @State
  cartList: ICartItem[] = [];

  @State
  isLogin: boolean = false;
  //获取购物车列表信息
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
      this.cartList = response.data;

    }else{
      AlertDialog.show({message: response.message + ':' + response.data});
    }
  }
  build() {
    Scroll() {
      if(this.isLogin){
        if(this.cartList.length > 0){
          Column() {
            Text("购物车基本信息展示");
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
          Button('购物车空空如也，赶快加入吧~')
            .onClick(()=>{
              router.pushUrl({
                url: 'pages/index'
              })
            })
        }

      }else {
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


