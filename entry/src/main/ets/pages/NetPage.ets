import { http } from '@kit.NetworkKit';
import { IGoodsItem } from '../models/Home';
import { get } from '../utils/request';
import { IGoods, IGoodsModel ,IDetailResponse } from '../viewmodels/Detail';
import { IGoodsResponse } from '../viewmodels/Home';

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

  @State
  goodsList: IGoodsItem[] = [];

  /*
    商品详情
   */
  async getDataFromServerApi(){
    const path = '/order/selectById/1';
    const response = await get<IDetailResponse>(path);
    this.info = response.data;
    //[object Promise] 如何从Promise里面获取服务器响应的内容？ await （等待），等待异步的成果结果（pending-->fullfill/reject）

    //await在使用的时候代表要获取异步操作成功的结果，不能直接使用
    //需要使用 async 关键字来表明这个 await 是等一个异步操作
    // const response = await xhr.request(url,{method: http.RequestMethod.GET});
    // console.log('api-data',response.result as string);
    // const IDetailResponse = JSON.parse(response.result as string) as IDetailResponse ;
    // this.info = IDetailResponse.data;
  }
  /*
  获取商品列表信息
   */
  async getGoodsListByApi(){
    const path = '/order/All/1';
    const response = await get<IGoodsResponse>(path);
    this.goodsList = response.data.list;
  }

  async getGoodsList(){
    const path = '/order/All/1';
    const response = await getGoodsListByAxios<IGoodsResponse>(path);
    console.log('axios-data',JSON.stringify(response));
  }
  aboutToAppear(): void {
    //this.getGoodsListByApi();
  }

  build() {
    Column(){

      ForEach(this.goodsList,(item: IGoodsItem, index:number) => {
        Text(`商品名称： ${item.title} 商品价格：${item.price}`)
      })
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


function getGoodsListByAxios<T>(path: string) {
  throw new Error('Function not implemented.');
}
