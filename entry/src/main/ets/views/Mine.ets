@Component

export default struct Mine {

  @State
  token: string = '';

  @State
  isLogin: boolean = false;

  aboutToAppear(): void {
    this.token = AppStorage.get<string>('token') as string;
    if(this.token){
      //3.获取用户的基本信息在页面展示
      this.isLogin = true;
    }else{
      this.isLogin = false;
    }
  }
  build() {
    Column() {
      //1.如果用户没有登陆，则显示一个登陆页面
      //2.如果
      if(this.isLogin){
        Column(){
          Text('用户的基本信息');
          Button('退出')
        }
      }
      else {

      }
    }
  }
}