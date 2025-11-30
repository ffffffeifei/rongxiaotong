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