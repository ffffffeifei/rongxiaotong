import { http } from '@kit.NetworkKit';
import { IGoods, IGoodsModel ,IDetailResponse } from '../viewmodels/Detail';

@Entry
@Component
struct NetPage {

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


  async getDataFromServerApi(){
    const url = 'http://10.253.149.243:9090/order/selectById/1';
    const xhr = http.createHttp();
    //[object Promise] 如何从Promise里面获取服务器响应的内容？ await （等待），等待异步的成果结果（pending-->fullfill/reject）

    //await在使用的时候代表要获取异步操作成功的结果，不能直接使用
    //需要使用 async 关键字来表明这个 await 是等一个异步操作
    const response = await xhr.request(url,{method: http.RequestMethod.GET});
    console.log('api-data',response.result as string);
    const IDetailResponse = JSON.parse(response.result as string) as IDetailResponse ;
    this.info = IDetailResponse.data;
  }

  build() {
    Column(){
      Text('网络http模块的封装')
      Text(`商品名称：${this.info.title}`)
      Button('点击发生网络请求获取数据').onClick((event: ClickEvent) => {
        this.getDataFromServerApi();
        
      })
    }
    .height('100%')
    .width('100%')
  }
}