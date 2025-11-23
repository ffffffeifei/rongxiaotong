import router from '@ohos.router';
import http from '@ohos.net.http';
import { IDetailResponse, IGoods, IGoodsModel } from '../viewmodels/Detail';

interface IParams {
  id: number
}

@Entry
@Component
struct Detail {
  // 要接收首页传递过来的商品主键ID? 在哪里收? aboutToAppear 如何收?
  // 需求根据用户的点击,显示对应的商品的详情
  @State message: string = '商品详情页';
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

  getGoodsDetailByIdApi() {
    const xhr = http.createHttp();
    const url = `http://10.253.149.243:9090/order/selectById/${this.gid}`;

    xhr.request(url, {
      method: http.RequestMethod.GET,
    }, (error, data) => {
      if (error) {
        console.log(JSON.stringify(error));
      } else {
        const response = data.result as string;
        const goodsResponse = JSON.parse(response) as IDetailResponse;
        this.info = goodsResponse.data; // 商品的详情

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

  build() {
    Row() {
      Column() {
        Text(`id: ${this.gid}`)

        Text(`商品的名称: ${this.info.title} 商品的价格: ${this.info.price}`)

        // 现在希望通过程序的方式进行返回
        Button('返回').onClick((event: ClickEvent) => {
          router.back(); // 1. 返回的意思 自动返回到来的页面
          // router.pushUrl({
          //   url: 'pages/Index'
          // })
        })
      }
      .width('100%')
    }
    .height('100%')
  }
}
