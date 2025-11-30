export interface IRegisterResponse {
  flag: boolean;
  code: number;
  message: string;
  data: null;
}
export  interface IRegister {
  avatar: string;
  nickName: string;
  password: string;
  userName: string;
}