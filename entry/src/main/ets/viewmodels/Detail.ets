export interface IDetailResponse {
  flag: boolean;
  code: number;
  message: string;
  data: IGoods;
}

export interface IGoods {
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

//在面对对象里面，interface是不能被实例化，直接被实现
//1.安装一个i2c插件 将interface转化为class
// i2c 插件依赖于一个 npm 的包管理器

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