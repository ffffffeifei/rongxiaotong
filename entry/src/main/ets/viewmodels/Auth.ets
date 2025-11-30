/**
 * 响应数据
 */
export interface ILoginResponse {
  code: number;
  data: string;
  flag: boolean;
  message: string;
}

export class ILoginResponseModel implements ILoginResponse {
  code: number = 0
  data: string = ''
  flag: boolean = false
  message: string = ''

  constructor(model: ILoginResponse) {
    this.code = model.code
    this.data = model.data
    this.flag = model.flag
    this.message = model.message
  }
}


/**
 * post 请求参数
 */

export interface IPostData {
  username: string;
  password: string;
}

export class IPostDataModel implements IPostData {
  username: string = ''
  password: string = ''

  constructor(model: IPostData) {
    this.username = model.username
    this.password = model.password
  }
}
