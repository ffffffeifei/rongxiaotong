export interface IAddCartResponse {
  flag: boolean;
  code: number;
  message: string;
  data: null;
}

export interface Datas<T> {
  flag: boolean
  code: number
  message: string
  data?: T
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
  isSelected: boolean;  //选中状态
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


