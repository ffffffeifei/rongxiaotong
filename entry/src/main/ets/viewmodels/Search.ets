export interface Datas<T> {
  flag: boolean
  code: number
  message: string
  data?: T
}

export class Goods{
  orderId:number=0
  title:string=''
  price:number=0
  content:string=''
  orderStatus:number=0
  type:string=''
  picture:string=''
  ownName:string=''
  cooperationName:null=null
  createTime:string=''
  updateTime:string=''
  address:string=''
}

export class GoodItem {
  total: string = ''
  list: Goods[] = []
}