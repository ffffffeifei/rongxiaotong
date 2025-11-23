export  interface IResponse {
  flag: boolean;
  code: number;
  message: string;
  data: IData;
}

export interface IData {
  total: number;
  list: IGoodsItem[];
  pageNum: number;
  pageSize: number;
  size: number;
  startRow: number;
  endRow: number;
  pages: number;
  prePage: number;
  nextPage: number;
  isFirstPage: boolean;
  isLastPage: boolean;
  hasPreviousPage: boolean;
  hasNextPage: boolean;
  navigatePages: number;
  navigatepageNums: number[];
  navigateFirstPage: number;
  navigateLastPage: number;
}

export interface IGoodsItem {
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