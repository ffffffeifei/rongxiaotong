export interface IAddCartResponse {
  flag: boolean;
  code: number;
  message: string;
  data: null;
}

export interface ICartListResponse {
  flag: boolean;
  code: number;
  message: string;
  data: ICartItem[];
}

export interface ICartItem {
  shoppingId: number;
  orderId: number;
  title: string;
  content: string;
  price: string;
  picture: string;
  ownName: string;
  count: number;
  isSelected?: boolean;  //选中状态
}

export interface IUpdateCartResponse {
  flag: boolean;
  code: number;
  message: string;
  data: null;
}

export interface IDelResponse {
  flag: boolean;
  code: number;
  message: string;
  data: null;
}


export class Address {
  id: number = 0
  ownName: string = ''
  consignee: string = ''
  phone: string = ''
  addressDetail: string = ''
  isDefault: boolean = true
}

