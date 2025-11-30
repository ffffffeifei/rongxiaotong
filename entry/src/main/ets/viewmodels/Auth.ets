/*
 * 响应数据
 */

export interface ILoginResponse {
  code: number;
  data: string;
  flog: boolean;
  message: string;
}
export class ILoginResponseModel implements ILoginResponse {
  code: number = 0
  data: string = ''
  flog: boolean = false
  message: string = ''

  constructor(model: ILoginResponse) {
    this.code = model.code
    this.data = model.data
    this.flog = model.flog
    this.message = model.message
  }
}

/*
 * post请求参数
 */

export interface IPostData {
  username: string;
  password: string;
}

export class IPostDataModel implements IPostData {
  username: string = '';
  password: string = '';

  constructor(model: IPostData) {
    this.username = model.username
    this.password = model.password
  }
}