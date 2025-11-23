import { router } from '@kit.ArkUI';
import http from '@ohos.net.http';
import { IDetailResponse , IGoods, IGoodsModel} from '../viewmodels/Detail';

interface IParams {
  id: number;
}

@Entry
@Component
struct Detail {
  @State message: string = '商品详情页';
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
    address: ''
  });

  getGoodsDetailByIdApi() {
    const xhr = http.createHttp();
    const url = `http://172.20.10.2:9090/order/selectById/${this.gid}`;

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
    this.getGoodsDetailByIdApi();
  }

  build() {
    Row() {
      Column() {
        Text(`id:${this.gid}`)
        Text(`商品的名称：${this.info.title} 商品的价格：${this.info.price}`)
        Button('返回').onClick((Event: ClickEvent) => {
          router.back();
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