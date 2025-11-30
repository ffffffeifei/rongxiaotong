export  interface IUserInfoResponse {
  flag: boolean;
  code: number;
  message: string;
  data: IUserInfo;
}

export  interface IUserInfo {
  userName: string;
  password: string;
  nickName: string;
  realName: string;
  phone: string;
  identityNum: string;
  address: string;
  role: string;
  createTime: string;
  updateTime: string;
  integral: number;
  credit: number;
  avatar: string;
}
export class IUserInfoResponseModel implements IUserInfoResponse {
  flag: boolean = false
  code: number = 0
  message: string = ''
  data: IUserInfo = new IUserInfoModel({} as IUserInfo)

  constructor(model: IUserInfoResponse) {
    this.flag = model.flag
    this.code = model.code
    this.message = model.message
    this.data = model.data
  }
}
export class IUserInfoModel implements IUserInfo {
  userName: string = ''
  password: string = ''
  nickName: string = ''
  realName: string = ''
  phone: string = ''
  identityNum: string = ''
  address: string = ''
  role: string = ''
  createTime: string = ''
  updateTime: string = ''
  integral: number = 0
  credit: number = 0
  avatar: string = ''

  constructor(model: IUserInfo) {
    this.userName = model.userName
    this.password = model.password
    this.nickName = model.nickName
    this.realName = model.realName
    this.phone = model.phone
    this.identityNum = model.identityNum
    this.address = model.address
    this.role = model.role
    this.createTime = model.createTime
    this.updateTime = model.updateTime
    this.integral = model.integral
    this.credit = model.credit
    this.avatar = model.avatar
  }
}
