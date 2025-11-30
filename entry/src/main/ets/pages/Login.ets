import router from '@ohos.router'
import { loginApi } from '../apis/auth';
import { ILoginResponse, IPostData } from '../viewmodels/Auth';

@Entry
@Component
struct Login {
  @State username: string = 'expert';
  @State password: string = 'qst123456'

  build() {
    Stack() {
      Row() {
      }
      .width('100%')
      .height('100%')
      .backgroundImage($r('app.media.bj'))
      .opacity(0.35)
      .backgroundImageSize(ImageSize.Contain)

      Row() {
        Column() {
          Stack({ alignContent: Alignment.Start }) {
            Text('用户登录')
              .width('100%')
              .height(60)
              .fontSize(20)
              .width('100%')
              .textAlign(TextAlign.Center)
              .fontColor(Color.Grey)
            Image($r('app.media.iv_back_selected')).width(40).height(40)
              .onClick(() => {
                router.back();
              }).margin({ left: 10 })
          }.height(60).width('100%').margin({ top: 10 })

          Image($r('app.media.log')).width(140).height(140).margin({ top: 40 })
          Text('融销通').fontColor('#a4cd3d').fontSize(24).margin(15)
          Row() {
            Text('账 号:').fontSize(14).margin({ left: 15 }).fontColor(Color.Grey)
            TextInput({ placeholder: '请输入账号', text: '' })
              .borderWidth(0)
              .backgroundColor(Color.Transparent)
              .flexGrow(1)
              .placeholderColor(Color.Grey)
              .fontSize(12)
              .onChange((val) => {
                this.username = val;
              })
          }
          .width('80%')
          .height(50)
          .margin({ top: 40 })
          .backgroundColor('#ffffff')
          .borderRadius(10)

          Row() {
            Text('密 码:').fontSize(14).margin({ left: 15 }).fontColor(Color.Grey)
            TextInput({ placeholder: '请输入密码', text: '' })
              .borderWidth(0)
              .backgroundColor(Color.Transparent)
              .flexGrow(1)
              .placeholderColor(Color.Grey)
              .fontSize(12)
              .type(InputType.Password)
              .onChange((val) => {
                this.password = val;
              })
          }
          .width('80%')
          .height(50)
          .margin({ top: 30 })
          .backgroundColor('#ffffff')
          .borderRadius(10)

          Row() {
            Button("登  录", { type: ButtonType.Normal })
              .width('100%')
              .height(50)
              .borderRadius(8)
              .backgroundColor('#ffffff')
              .fontColor(Color.Grey)
              .fontSize(16)
              .onClick(async () => {
                //1. 如果要严谨一点,则需要提前校验用户名或者密码的合法性
                if (this.username.trim() == '') {
                  AlertDialog.show({ message: '用户名不能为空' });
                  return;
                }

                if (this.password.trim() == '') {
                  AlertDialog.show({ message: '密码不能为空' });
                  return;
                }

                //2. 调用登录接口(传递用户输入的用户名和密码)
                const path = '/user/login';
                const response = await loginApi<ILoginResponse, IPostData>(path, {
                  username: this.username,
                  password: this.password
                });

                console.log('login-data', JSON.stringify(response));
                // response.flag
                if(response.code == 20000){
                  // 3. 在客户端存储登录的凭证,然后在前往个人中心(首页)
                  // 由于 app 用户可能手工的上划关闭,这样 token 就失效, 因此我们需要把 token 设置为 持久存储
                  // 该如何实现?
                  AppStorage.setOrCreate('token', response.data);
                  router.pushUrl({
                    url: 'pages/Index'
                  })
                }else{
                  // 3.1 用户信息不正确
                  AlertDialog.show({message: response.message});
                }

              })
          }.width('80%').height(50).margin({ top: 40 })

          Row() {
            Row() {
              //Text("忘记密码").fontSize(14).margin({ right: 10 })
              Text("").fontSize(14).margin({ right: 10 })
            }

            Text("快速注册").fontSize(14).margin({ right: 10 })
              .onClick(() => {
                router.pushUrl({
                  url: 'pages/Register'
                })
              })
          }.width('90%').height(30).margin({ top: 30 }).justifyContent(FlexAlign.SpaceBetween)
        }
        .width('100%')
        .height('100%')
      }
      .height('100%')
      .backgroundColor('#e0ebf4')
      .opacity(0.9)

    }
  }
}