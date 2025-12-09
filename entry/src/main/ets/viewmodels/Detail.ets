
export  interface IDetailResponse {
  flag: boolean;
  code: number;
  message: string;
  data: IGoods;
}

export  interface IGoods {
  orderId: number;
  title: string;
  price: string;
  content: string;
  orderStatus: number;
  type: string;
  picture: string;
  ownName: string;
  cooperationName: null;
  createTime: string;
  updateTime: string;
  address: string;
}

// 在面向对对象里面, interface 是不能被实例化,直接被实现

// implements 实现的意思

//   this.orderId: number = 1;
//   this.title: string = '';
//   this.price: string = '';
//   this.content: string = '';
//   this.orderStatus: number = 1;
//   this.type: string = '';
//   this.picture: string = '';
//   this.ownName: string = '';
//   this.cooperationName: null = null;
//   this.createTime: string = '';
//   this.updateTime: string = '';
//   this.address: string = '';
// }

// 1. 我们先在电脑里面装一个 i2c 的插件 interface 转换为 class

// 2. 安装一下 i2c 这个插件(依赖一个 npm 的包管理器)
// npm i interface2class -g

// 检查 npm 环境是否存在,如果报错,代表不存在,则需要先安装 npm 环境
// https://nodejs.cn/download/
// 这个软件下载后,全程下一步,不要做更改


// [$] npm -v                                       [10:33:18]
// 6.14.8

// 3. npm 是 nodejs 里面提供的一个专门管理包的工具(类似 java 里面的 Maven pyhthon pip)  https://www.npmjs.com/package/interface2class

export class IDetailResponseModel implements IDetailResponse {
  flag: boolean = false
  code: number = 0
  message: string = ''
  data: IGoods = new IGoodsModel({} as IGoods)

  constructor(model: IDetailResponse) {
    this.flag = model.flag
    this.code = model.code
    this.message = model.message
    this.data = model.data
  }
}
export class IGoodsModel implements IGoods {
  orderId: number = 0
  title: string = ''
  price: string = ''
  content: string = ''
  orderStatus: number = 0
  type: string = ''
  picture: string = ''
  ownName: string = ''
  cooperationName: null = null
  createTime: string = ''
  updateTime: string = ''
  address: string = ''

  constructor(model: IGoods) {
    this.orderId = model.orderId
    this.title = model.title
    this.price = model.price
    this.content = model.content
    this.orderStatus = model.orderStatus
    this.type = model.type
    this.picture = model.picture
    this.ownName = model.ownName
    this.cooperationName = model.cooperationName
    this.createTime = model.createTime
    this.updateTime = model.updateTime
    this.address = model.address
  }
}
