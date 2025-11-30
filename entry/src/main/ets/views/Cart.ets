
// 开发: 一般都是分文件进行管理,这种一般也叫做模块化开发
// 1. 每个模块都是独立(彼此之间没有联系)
// 2. 模块里面的成员默认都是私有,只能在当前的模块使用,如果要给其他的模块使用,则线暴露处理  export default
// 3. 其他的模块可以通过 import 进行导入使用

import { updateManager } from "@kit.StoreKit";
import { ICartItem, ICartListResponse } from "../viewmodels/Cart";
import { getCartList } from "../apis/cart";

// @单词 这个专业的术语叫做 装饰器, 来修饰下面的代码
// export default  代表是把当前的这个组件导出

// struct 类似 以前面向对象里面的 Class 关键字

@Component
export default struct Cart {

  @State
  cartList: ICartItem[] = [];

  //获取购物车列表信息
  async aboutToAppear() {
    this.getUserCartList;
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
    Column() {
      Text("购物车基本信息展示");
      ForEach(this.cartList, (item: ICartItem, index: number) => {
        Column(){
          Text('商品名称：' + item.title);
          Text('商品的价格：￥：' + item.price);
          Button('+')
            // .onClick(async () => {
            //   item.count++,
            //   if(item.count > 100){
            //     AlertDialog.show({message: '最大的购买容量为99'});
            //     return;
            //   }
            //   const response = await updateCart<>(item.shoppingId, item.count)
            //   if(response.flag){
            //     //更新一下购物车信息
            //     this.getUserCartList()
            //   }else {
            //     AlertDialog.show({message: response.message + ':' + response.data})
            //   }
            // })
          Text('数量：' + item.count);
          Button('-')
          //   .onClick(async () => {
          //     item.count--,
          //     if(item.count < 1){
          //       AlertDialog.show({message: '最少购买一件'});
          //       return;
          //     }
          // //const response = await updateCart<>(item.shoppingId, item.count)
          // //.eif(response.flag){
          //   //更新一下购物车信息
          //   this.getUserCartList()
          // }else {
          //   AlertDialog.show({message: response.message + ':' + response.data})
          // }
          // })
        }.margin({
          top: 10,
          bottom: 10
        })
        .border({width: 2, color: '#ccc'})
      })

    }
  }
}


