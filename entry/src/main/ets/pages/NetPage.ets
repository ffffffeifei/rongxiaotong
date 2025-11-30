import { it } from '@ohos/hypium';
import { getGoodsListByAxios } from '../apis/netcs';
import { IGoodsItem } from '../models/Home';
import { get } from '../utils/request';
import { IDetailResponse, IGoods, IGoodsModel } from '../viewmodels/Detail';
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

  /**
   * 商品详情
   */
  async getDataFromServerApi() {
    const path = '/order/selectById/103';
    const response = await get<IDetailResponse>(path);
    this.info = response.data;
  }

  /**
   * 获取商品列表信息
   */
  async getGoodsListByApi() {
    const path = '/order/All/1';
    const response = await get<IGoodsResponse>(path);
    this.goodsList = response.data.list;
  }

  async  getGoodsList(){
    const path = '/order/All/1';
    const response = await getGoodsListByAxios<IGoodsResponse>(path); // 服务器响应的内容
    console.log('axios-data', JSON.stringify(response));
  }

  aboutToAppear(): void {
    this.getGoodsList();

  }

  build() {
    Column() {

      ForEach(this.goodsList, (item: IGoodsItem, index: number) => {
        Text(`商品名称: ${item.title} 商品价格: ${item.price}`)
      })

      Text('网络http模块的封装')
      Text(`商品的名称: ${this.info.title}`)
      Button('点击发生网络请求获取数据').onClick((event: ClickEvent) => {
        this.getDataFromServerApi();
      })

    }
    .width('100%')
    .height('100%')
  }
}