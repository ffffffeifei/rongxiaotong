export interface IRegisterResponse {
  flag: boolean;
  code: number;
  message: string;
  data: string;
}

export interface IRegister {
  avatar: string;
  nickName: string;
  password: string;
  userName: string;
}