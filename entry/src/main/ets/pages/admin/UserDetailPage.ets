import router from '@ohos.router';
import promptAction from '@ohos.promptAction';
import { updateUserInfo } from '../../apis/AdminApi';
import { IUserInfo } from '../../viewmodels/UserInfo';
import { Datas } from '../../viewmodels/Person';
import { BusinessError } from '@ohos.base';
import http from '@ohos.net.http';

@Entry
@Component
struct UserDetailPage {
  @State user: IUserInfo = {} as IUserInfo;

  aboutToAppear() {
    let params = router.getParams() as Record<string, string>;
    if (params && params.user) {
      this.user = JSON.parse(params.user);
    }
  }

  build() {
    Column() {
      Stack({ alignContent: Alignment.Start }) {
        Text('修改用户信息')
          .width('100%')
          .height(60)
          .fontSize(20)
          .textAlign(TextAlign.Center)
        Image($r('app.media.iv_back_selected')).width(40).height(40)
          .onClick(() => {
            router.back();
          }).margin({ left: 10 })
      }.height(60).width('100%').margin({ top: 10 })

      Column() {
        List() {
          ListItem() {
            Row() {
              Text('用户名:').width(100)
              Text(this.user.userName).fontColor(Color.Gray)
            }
          }.padding({ left: 20, right: 20 }).height(60)

          ListItem() {
            Row() {
              Text('昵称:').width(100)
              TextInput({ text: this.user.nickName }).onChange((val) => {
                this.user.nickName = val
              }).layoutWeight(1).borderWidth(0).backgroundColor(Color.Transparent)
            }
          }.padding({ left: 20, right: 20 }).height(60)

          ListItem() {
            Row() {
              Text('真实姓名:').width(100)
              TextInput({ text: this.user.realName }).onChange((val) => {
                this.user.realName = val
              }).layoutWeight(1).borderWidth(0).backgroundColor(Color.Transparent)
            }
          }.padding({ left: 20, right: 20 }).height(60)

          ListItem() {
            Row() {
              Text('手机号:').width(100)
              TextInput({ text: this.user.phone }).onChange((val) => {
                this.user.phone = val
              }).layoutWeight(1).borderWidth(0).backgroundColor(Color.Transparent)
            }
          }.padding({ left: 20, right: 20 }).height(60)

          ListItem() {
            Row() {
              Text('身份证:').width(100)
              TextInput({ text: this.user.identityNum }).onChange((val) => {
                this.user.identityNum = val
              }).layoutWeight(1).borderWidth(0).backgroundColor(Color.Transparent)
            }
          }.padding({ left: 20, right: 20 }).height(60)

          ListItem() {
            Row() {
              Text('地址:').width(100)
              TextInput({ text: this.user.address }).onChange((val) => {
                this.user.address = val
              }).layoutWeight(1).borderWidth(0).backgroundColor(Color.Transparent)
            }
          }.padding({ left: 20, right: 20 }).height(60)

          ListItem() {
            Row() {
              Text('角色:').width(100)
              TextInput({ text: this.user.role }).onChange((val) => {
                this.user.role = val
              }).layoutWeight(1).borderWidth(0).backgroundColor(Color.Transparent)
            }
          }.padding({ left: 20, right: 20 }).height(60)

        }.divider({ strokeWidth: 1, color: '#f1f1f1', startMargin: 20, endMargin: 20 })
        .borderRadius(10)
        .margin(5)
        .backgroundColor('#ffffff')
      }
      .width('100%')
      .layoutWeight(1)

      Row() {
        Button("保存")
          .fontColor(Color.White)
          .backgroundColor(Color.Red)
          .type(ButtonType.Normal)
          .width('100%')
          .borderRadius(20)
          .onClick(() => {
             updateUserInfo(this.user).then((res: http.HttpResponse) => {
               let result = JSON.parse(res.result.toString()) as Datas<Object>;
               if (result.code === 20000) {
                 promptAction.showToast({ message: '修改成功' });
                 setTimeout(() => {
                   router.back();
                 }, 1000)
               } else {
                 promptAction.showToast({ message: '修改失败: ' + result.message });
               }
             }).catch((err: BusinessError) => {
                promptAction.showToast({ message: '请求失败' });
             })
          })
      }.alignItems(VerticalAlign.Bottom).padding(10).backgroundColor('#ffffff')
      .width('100%')
    }
    .height('100%')
    .backgroundImageSize(ImageSize.Cover)
  }
}