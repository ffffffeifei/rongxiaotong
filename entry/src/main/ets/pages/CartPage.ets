

@Entry
@Component
export struct CarInfo {

  // 商品详情页
  @Builder
  GoodsItem() {
    // 是否选中，当点击时选中或者取消选中
    Row() {
      Row() {
        Image( 1 > 2 ? $r('app.media.selected_on') : $r('app.media.selected_off'))
          .width(20).height(20)
      }.width(45).height('100%').justifyContent(FlexAlign.Center)
      .onClick(() => {
      })

      Image('http://106.52.75.114/file/order/0cb58391ab754653abe7958c6b4febc4.jpg').width(90)
        .border({ width: 0.5, color: '#CFCFCF', radius: 5 })
        .margin({ top: 8, bottom: 8, right: 8 })
      Column() {
        Text('标题').fontSize(15).fontColor('#ff323232')
        Text('详细信息')
          .fontSize(13)
          .fontColor('#ff6a6a6a')
          .borderRadius(5)
          .padding({
            left: 5,
            right: 5,
            top: 2,
            bottom: 2
          })
          .margin({ top: 5 })
        Blank()
        Row() {
          Text('￥12.00').fontSize(15).fontColor('#dc1c22')
          Blank()
          Row() {
            Text('－')
              .fontColor('#484848')
              .fontSize(10)
              .width(18)
              .height(18)
              .textAlign(TextAlign.Center)
            Divider().strokeWidth(1).color('#a1a1a1').vertical(true).height(18)
            Text('12')
              .width(30)
              .height(18)
              .fontSize(13)
              .fontColor('#484848')
              .textAlign(TextAlign.Center)
            Divider().strokeWidth(1).color('#a1a1a1').vertical(true).height(18)
            Text('＋')
              .fontColor('#484848')
              .fontSize(14)
              .width(18)
              .height(18)
              .textAlign(TextAlign.Center)
          }.border({ width: 1, color: '#a1a1a1', radius: 3 })
        }.width('100%').margin({ top: 5 }).alignItems(VerticalAlign.Bottom)
      }
      .layoutWeight(1)
      .height('100%')
      .padding({ top: 15, bottom: 15, right: 10 })
      .justifyContent(FlexAlign.Start)
      .alignItems(HorizontalAlign.Start)
    }.width('100%').height(120).backgroundColor(Color.White).margin({ bottom: 5 })
  }

  build() {
    Column() {

        Column() {
          Text('购物车')
            .width('100%')
            .height('40%')
            .fontSize(20)
            .width('100%')
            .textAlign(TextAlign.Center)
          Row() {
            Row() {
              Text("无默认收货地址信息，请先添加收货地址")
                .fontSize(15)
            }.margin({
              left: 5
            })

            Blank()
            Image($r('app.media.edit2')).width(15).aspectRatio(1).margin({ left: 0, right: 5 })
            Text(1 > 0 ?'完成':'编辑').fontSize(16).fontColor('#17e198')
              .onClick(()=>{})

          }.height('60%').width('100%')
          .padding({ left: 0, right: 20 })
          .backgroundColor('#f3f3f3')
        }
        .height("12%")

        Stack() {
          Column() {
            Row() {
              Text("共 12 种").margin({ left: 20 }).width('100%')
                .fontSize(17)
            }.height(50).backgroundColor('rgba(255,255,255,0.5)')
            .margin({ bottom: 5 })

            List() {
              ForEach([1, 2], () => {
                ListItem() {
                  this.GoodsItem()
                }
                .shadow(ShadowStyle.OUTER_DEFAULT_XS) //设置阴影
              })
            }
            .height('70%')
            .layoutWeight(1)
            .onAppear(() => {

            })
          }

        }.padding({ bottom: 70 })
        .height('75%')
        // 底部全选按钮，总价，结算及删除按钮
        Row() {
          Row() {
            Image(1 > 2? $r('app.media.selected_on') : $r('app.media.selected_off'))
              .width(22)
              .height(22)
            Text('全选').fontSize(15).margin({ left: 5, top: 3 })
          }.onClick(() => {

          })

          Blank()

          Text('合计：').fontSize(15).fontColor('#808080')
          Text('￥').fontSize(15).fontColor('#dc1c22').baselineOffset(-2)
          Text('12').fontSize(15).fontColor('#dc1c22')

          // if (this.totalPrice > 0 && !this.isEdit) {
          //
          // }
          // if (!this.isEdit) {
          //   Text(this.selectedCount == 0 ? '结算' : '结算(' + this.selectedCount + ')')
          //     .enabled(this.selectedCount == 0 ? false : true)
          //     .width(80)
          //     .height(32)
          //     .backgroundColor('#17e198')
          //     .fontColor(Color.White)
          //     .fontSize(16)
          //     .textAlign(TextAlign.Center)
          //     .borderRadius(20)
          //     .margin({ left: 10 })
          // }
          // else {
          //   Text("删除")
          //     .width(80)
          //     .height(32)
          //     .backgroundColor(Color.White)
          //     .fontColor(Color.Gray)
          //     .fontSize(15)
          //     .textAlign(TextAlign.Center)
          //     .borderRadius(20)
          // }
        }
        .width('100%')
        .height('13%')
        .backgroundColor('rgba(255,255,255,0.2)')
        .padding({ left: 20, right: 20 })
    }
    .width('100%')
    .height('100%')
    .backgroundImageSize(ImageSize.Cover)
  }
}