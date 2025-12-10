import router from '@ohos.router'
import { findAllUser, deleteUserInfo } from '../../apis/AdminApi'
import { IUserInfo } from '../../viewmodels/UserInfo'
import { Datas } from '../../viewmodels/Person'
import promptAction from '@ohos.promptAction'
import { BusinessError } from '@ohos.base'
import http from '@ohos.net.http'

interface UserListResult {
  list: IUserInfo[]
}

@Entry
@Component
struct ShowUsersPage {
  @State users: IUserInfo[] = []

  aboutToAppear() {
    this.getUsers()
  }

  onPageShow() {
    this.getUsers()
  }

  getUsers() {
    findAllUser().then((res: http.HttpResponse) => {
      if (res.responseCode === 200) {
        // Assuming the response structure is { code: number, data: { list: IUserInfo[] } } or similar
        let result = JSON.parse(res.result.toString()) as Datas<UserListResult>;
        if (result.code === 20000) {
           if (result.data && result.data.list) {
             this.users = result.data.list;
           }
        }
      }
    }).catch((err: BusinessError) => {
      console.error('Failed to get users', JSON.stringify(err));
    })
  }

  deleteUser(userName: string) {
    promptAction.showDialog({
      title: '提示',
      message: '确定要删除该用户吗？',
      buttons: [
        { text: '取消', color: '#000000' },
        { text: '确定', color: '#FF0000' }
      ]
    }).then((data) => {
      if (data.index === 1) {
        deleteUserInfo(userName).then((res: http.HttpResponse) => {
          let result = JSON.parse(res.result.toString()) as Datas<Object>;
          if (result.code === 20000) {
            promptAction.showToast({ message: '删除成功' });
            this.getUsers();
          } else {
            promptAction.showToast({ message: '删除失败: ' + result.message });
          }
        })
      }
    })
  }

  build() {
    Column() {
      // Header
      Stack({ alignContent: Alignment.Start }) {
        Text('用户管理')
          .width('100%')
          .height(60)
          .fontSize(20)
          .textAlign(TextAlign.Center)
        Image($r('app.media.iv_back_selected'))
          .width(40)
          .height(40)
          .margin({ left: 10 })
          .onClick(() => {
            router.back()
          })
      }
      .height(60)
      .width('100%')
      .margin({ top: 10 })

      // List Header
      Row() {
        Text('用户名').width('20%').textAlign(TextAlign.Center).fontSize(14)
        Text('昵称').width('20%').textAlign(TextAlign.Center).fontSize(14)
        Text('角色').width('15%').textAlign(TextAlign.Center).fontSize(14)
        Text('电话').width('25%').textAlign(TextAlign.Center).fontSize(14)
        Text('操作').width('20%').textAlign(TextAlign.Center).fontSize(14)
      }
      .width('100%')
      .height(40)
      .backgroundColor('#f0f0f0')

      // User List
      List() {
        ForEach(this.users, (item: IUserInfo) => {
          ListItem() {
            Row() {
              Text(item.userName).width('20%').textAlign(TextAlign.Center).fontSize(12).maxLines(1).textOverflow({ overflow: TextOverflow.Ellipsis })
              Text(item.nickName).width('20%').textAlign(TextAlign.Center).fontSize(12).maxLines(1).textOverflow({ overflow: TextOverflow.Ellipsis })
              Text(item.role).width('15%').textAlign(TextAlign.Center).fontSize(12).maxLines(1).textOverflow({ overflow: TextOverflow.Ellipsis })
              Text(item.phone).width('25%').textAlign(TextAlign.Center).fontSize(12).maxLines(1).textOverflow({ overflow: TextOverflow.Ellipsis })
              
              Row() {
                Text('修改')
                  .fontSize(12)
                  .fontColor(Color.Blue)
                  .onClick(() => {
                    router.pushUrl({
                      url: 'pages/admin/UserDetailPage',
                      params: { user: JSON.stringify(item) }
                    })
                  })
                Text('删除')
                  .fontSize(12)
                  .fontColor(Color.Red)
                  .margin({ left: 5 })
                  .onClick(() => {
                    this.deleteUser(item.userName)
                  })
              }
              .width('20%')
              .justifyContent(FlexAlign.Center)
            }
            .width('100%')
            .height(50)
            .border({ width: { bottom: 1 }, color: '#f1f1f1' })
          }
        })
      }
      .width('100%')
      .layoutWeight(1)
    }
    .width('100%')
    .height('100%')
  }
}