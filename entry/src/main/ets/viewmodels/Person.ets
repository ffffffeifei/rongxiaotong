export class PersonInfo {
  address: string = ''
  avatar: string = ''
  createTime: string = ''
  credit: number = 0
  identityNum: string = ''
  integral: number = 0
  nickName: string = ''
  password: string = ''
  phone:string=''
  realName:string=''
  role:string=''
  updateTime:string=''
  userName:string=''
}

export interface Datas<T> {
  flag: boolean
  code: number
  message: string
  data?: T
}

export class UploadBody{
  headers:object|null =null
  body:string=""
}