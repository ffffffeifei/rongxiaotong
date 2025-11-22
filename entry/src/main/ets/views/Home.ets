import http from '@ohos.net.http'
import { IGoodsItem, IGoodsResponse } from '../viewmodels/Home';

@Component
export default struct Home {

  @State
  goodsList: IGoodsItem[] = [];
  imgPrefix: string = 'http://106.52.75.114/file/order/';

  getGoodsListApi(){
    //在这个方法里做网络请求
    const xhr = http.createHttp();//创建一个可以做网络请求的对象
    const url = 'http://10.252.112.189:9090/order/All/1';//接口地址
    //请求方式 get
    //回调函数(错误优先的函数)
    xhr.request(url, {
      method: http.RequestMethod.GET,
      //如果post请求，还可以传递
      //extraData => body参数
    },(error, data)=>{
      if(error){
        console.log(JSON.stringify(error)); //控制台只输出字符
      }else{
        const response = data.result as string; //才是服务器响应的信息
        const goodsResponse = JSON.parse( response ) as IGoodsResponse;

        console.log('api-data', JSON.stringify(goodsResponse));

        this.goodsList = goodsResponse.data.list;

      }

    })
  }

  aboutToAppear(): void {
    console.log('aboutToAppear');
    this.getGoodsListApi();
  }

  build() {
    Column() {
      Text("Home");
      Text("顶部搜索");
      Text("轮播图");
      Text("金刚区");

      ForEach(this.goodsList, (item: IGoodsItem, index: number)=>{
        Text(`商品名称: ${item.title}- 商品的价格: ${item.price}`);
        Image(`${this.imgPrefix}${item.picture}`)
          .width(30)
          .height(30)
      })

    }
  }
}