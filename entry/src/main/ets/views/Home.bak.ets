// 这个模块是鸿蒙内置的核心模块,导入即可使用 内置 sdk
// http 模块是专门做网络请求
import http from '@ohos.net.http'
// 如果是单个暴露的,则需要使用 {  } 按需导入
import { IGoodsItem, IGoodsResponse } from '../viewmodels/Home';


@Component
export default struct Home {
  // 首页完成接口联调
  // 1. 完成一下首页里面的商品列表接口的调用
  // 1.1 如果在做鸿蒙的开发,要做网络请求,必须先在项目里面配置网络权限

  // 如果希望这个数据是响应式
  @State
  goodsList: IGoodsItem [] = [];
  imgPrefix: string = 'http://106.52.75.114/file/order/';


  getGoodsListApi() {
    // 这个方法里面做网络请求
    const xhr = http.createHttp(); // 创建一个可以做网络请求的对象

    // 接口地址 千万注意 10.191.64.98 这个地址是大家自己使用 ipconfig 命令获取自己电脑的局域网IP地址
    const url = 'http://10.253.152.116:9090/order/All/1'; // localhost 地址 本机的回环地址,只能在本机使用
    // 接口地址要使用 局域网IP地址,或者是公网地址
    // Windows 电脑: 命令行 ipconfig
    // Linux 电脑: 命令行 ifconfig 10.191.64.98


    // 请求的方式 get
    // 回调函数 (错误优先的函数,常说的第一个参数是error参数,如果有错误,就是错误信息,没有错误是 null)
    xhr.request(url, {
      method: http.RequestMethod.GET,
      // 如果是 post 请求,还可以传递
      // extraData => body 参数
    }, (error, data) => {
      if (error) {
        console.log(JSON.stringify(error)); // 控制台只能输出字符
      } else {
        const response = data.result as string; // 才是服务器响应的信息 我们现在的这个项目 响应的数据是 json 格式的字符
        const goodsResponse = JSON.parse(response) as IGoodsResponse; // 可以把json格式的字符串转换为 arkts 里面的对象, 或者是对象数组 arkts 是强类型的语言 // goodsResponse 就是这个接口返回的对象
        // console.log( 'api-data', JSON.stringify(goodsResponse));
        // 把数据在页面上显示出来
        // 数据驱动 ,数据响应式
        this.goodsList = goodsResponse.data.list; // [  {}, {} ]
      }
    })


  }

  // 在鸿蒙的组件里面有一个特殊的方法,这个方法名称固定好的,会在组件被加载的时候自动执行
  aboutToAppear(): void {
    console.log('aboutToAppear');
    this.getGoodsListApi();
  }

  build() {
    Column() {
      // 完成首页的布局
      // Text("Home");
      //  顶部导航 start
      Text('顶部搜索')
      //  顶部导航 end

      // 轮播图 start
      Text('轮播图')
      // 轮播图 end

      // 金刚区 start
      Text('金刚区')
      // 金刚区 end

      // 商品列表 start
      // 做商品的遍历 鸿蒙里面如果做遍历操作?
      ForEach(this.goodsList, (item: IGoodsItem, index: number)=>{
        Text(`商品名称: ${item.title}- 商品的价格: ${item.price}`);
        Image(`${this.imgPrefix}${item.picture}`)
          .width(30)
          .height(30)
      })
      // 商品列表 end

    }
  }
}