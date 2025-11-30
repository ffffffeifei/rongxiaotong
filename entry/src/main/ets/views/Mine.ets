import { getUserInfo } from "../apis/auth";
import { IUserInfoModel, IUserInfoResponse } from "../viewmodels/UserInfo";
import { router } from "@kit.ArkUI";

@Component

export default struct Mine {

  @State
  token: string = '';

  @State
  isLogin: boolean = false;

  @State
  userInfo: IUserInfoModel = new IUserInfoModel({
    userName: '',
    password: '',
    nickName: '',
    realName: '',
    phone: '',
    identityNum: '',
    address: '',
    role: '',
    createTime: '',
    updateTime: '',
    integral: 0,
    credit: 0,
    avatar: ''
  })
  async aboutToAppear() {
    this.token = AppStorage.get<string>('token') as string;
    if(this.token){
      //3.获取用户的基本信息在页面展示
      this.isLogin = true;
      const response = await getUserInfo<IUserInfoResponse>();
      this.userInfo = new IUserInfoModel(response.data);
    }else{
      this.isLogin = false;
    }
  }
  build() {
    Column() {
      //1.如果用户没有登陆，则显示一个登陆页面
      //2.如果用户已经登陆，则显示个人的基本信息和退出
      //关键：如何判定用户是否已经登陆（持久化存储的 token）
      if(this.isLogin){
        Column(){
          Text('用户的基本信息');
          Text('用户名：' + this.userInfo.userName);
          Text('手机号：' + this.userInfo.phone)
          Image('http://106.52.75.114/file/order/' + this.userInfo.avatar)
            .width(100)
            .height(100)


          Button('退出').onClick(()=>{
            AlertDialog.show({message: '退出'})
            AppStorage.set<string>('token', '');
            
            router.pushUrl({
              url: 'pages/Index'
            })
          })
        }
      }
      else {
          Text('用户的基本信息');
          Button('登录').onClick(() => {
            //AlertDialog.show({message: '登录'})
            router.pushUrl({
              url: 'pages/Login'
            })
          })
      }
    }
  }
}