import router from '@ohos.router'
import promptAction from '@ohos.promptAction';
import { IRegister, IRegisterResponse } from '../viewmodels/Register';
import { register } from '../apis/auth';

@Entry
@Component
struct Register {
  @State username: string = '';
  @State password: string = '';
  @State nickName: string = ''
  @State repassword: string = '';

  build() {
    Stack() {
      Row() {
      }
      .width('100%')
      .height('100%')

      .opacity(0.35)
      .backgroundImageSize(ImageSize.Contain)

      Row() {
        Column() {
          Stack({ alignContent: Alignment.Start }) {
            Text('用户注册')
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

          Row() {
            Text('账 号:').fontSize(14).margin({ left: 15 }).fontColor(Color.Grey)
            TextInput({ placeholder: '请输入账号' })
              .borderWidth(0)
              .backgroundColor(Color.Transparent)
              .flexGrow(1)
              .placeholderColor(Color.Grey)
              .fontSize(12)
              .onChange((val) => {
                this.username = val
              })
          }
          .width('90%')
          .height(50)
          .margin({ top: 40 })
          .backgroundColor('#ffffff')
          .borderRadius(10)

          Row() {
            Text('用户名:').fontSize(14).margin({ left: 15 }).fontColor(Color.Grey)
            TextInput({ placeholder: '请输入用户名称' })
              .borderWidth(0)
              .backgroundColor(Color.Transparent)
              .flexGrow(1)
              .placeholderColor(Color.Grey)
              .fontSize(12)
              .onChange((val) => {
                this.nickName = val;
              })
          }
          .width('90%')
          .height(50)
          .margin({ top: 40 })
          .backgroundColor('#ffffff')
          .borderRadius(10)

          Row() {
            Text('密 码:').fontSize(14).margin({ left: 15 }).fontColor(Color.Grey)
            TextInput({ placeholder: '请输入密码' })
              .borderWidth(0)
              .backgroundColor(Color.Transparent)
              .flexGrow(1)
              .placeholderColor(Color.Grey)
              .fontSize(12)
              .type(InputType.Password)
              .onChange((val) => {
                this.password = val
              })
          }
          .width('90%')
          .height(50)
          .margin({ top: 30 })
          .backgroundColor('#ffffff')
          .borderRadius(10)

          Row() {
            Text('确认密码:').fontSize(14).margin({ left: 15 }).fontColor(Color.Grey)
            TextInput({ placeholder: '请再次输入密码' })
              .borderWidth(0)
              .backgroundColor(Color.Transparent)
              .flexGrow(1)
              .placeholderColor(Color.Grey)
              .fontSize(12)
              .type(InputType.Password)
              .onChange((val) => {
                this.repassword = val
              })
          }
          .width('90%')
          .height(50)
          .margin({ top: 30 })
          .backgroundColor('#ffffff')
          .borderRadius(10)

          Row() {
            Button("注   册", { type: ButtonType.Normal })
              .width('100%')
              .height(50)
              .borderRadius(8)
              .backgroundColor('#ffffff')
              .fontColor(Color.Grey)
              .fontSize(16)
              .onClick(async () => {
                // 1. 校验信息的合法性
                if (this.username.trim() == '') {
                  AlertDialog.show({ message: '用户名不能为空' });
                  return;
                }

                if (this.nickName.trim() == '') {
                  AlertDialog.show({ message: '用户昵称不能为空' });
                  return;
                }

                if (this.password.trim() == '') {
                  AlertDialog.show({ message: '密码不能为空' });
                  return;
                }

                if (this.repassword.trim() == '') {
                  AlertDialog.show({ message: '确认密码不能为空' });
                  return;
                }

                if (this.repassword.trim() != this.password.trim()) {
                  AlertDialog.show({ message: '密码和确认密码必须一致' });
                  return;
                }

                // const postData = ;

                console.log('post-data', JSON.stringify({
                  "avatar": "bedd8511502f4736a8629ac5c3a2e84a.png", // 默认头像
                  "nickName": this.nickName,
                  "password": this.password,
                  "userName": this.username
                }));

                // 2. 准备提交的数据
                const response = await register<IRegisterResponse, IRegister>({
                  "avatar": "bedd8511502f4736a8629ac5c3a2e84a.png", // 默认头像
                  "nickName": this.nickName,
                  "password": this.password,
                  "userName": this.username
                });
                if (response.flag) {
                  AlertDialog.show({ message: response.message })
                  router.pushUrl({
                    url: 'pages/Login'
                  })
                } else {
                  AlertDialog.show({ message: response.message + ':' + response.data })
                }

              })
          }.width('90%').height(50).margin({ top: 30 })

          Row() {
            Text("已有账号").fontSize(14).margin({ right: 10 })
            Text("登录").fontSize(14).margin({ right: 10 })
              .onClick(() => {
                router.back();
              })
          }.width('90%').height(30).margin({ top: 30 }).justifyContent(FlexAlign.End)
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