import Cart from '../views/Cart';
import Home from '../views/Home';
import Mine from '../views/Mine';
import Searchs from '../views/Searchs';

@Entry
@Component
struct Index {
  @State currentIndex: number = 0;

  @Builder tabBuilder(title: string, targetIndex: number, selectedImg: Resource, normalImg: Resource) {
    Column() {
      Image(this.currentIndex === targetIndex ? selectedImg : normalImg)
        .size({ width: 25, height: 25 })
      Text(title)
        .fontColor(this.currentIndex === targetIndex ? '#69DE9E' : '#ccc')
    }
    .width('100%')
    .height(50)
    .justifyContent(FlexAlign.Center)
  }

  build() {
    Column() {
      Tabs( { barPosition: BarPosition.End,index: this.currentIndex} ) {
        TabContent() {
          Home();
        }
        .tabBar(this.tabBuilder('首页', 0, $r('app.media.icon_tab_home_active'), $r('app.media.icon_tab_home')))

        TabContent() {
          Searchs();
        }
        .tabBar(this.tabBuilder('搜索', 1, $r('app.media.icon_tab_search_active'), $r('app.media.icon_tab_search')))

        TabContent() {
          Cart();
        }
        .tabBar(this.tabBuilder('购物车', 2, $r('app.media.icon_tab_cart_active'), $r('app.media.icon_tab_cart')))

        TabContent() {
          Mine();
        }
        .tabBar(this.tabBuilder('我的', 3, $r('app.media.icon_tab_mine_active'), $r('app.media.icon_tab_mine')))
      }
      .onChange((index: number) => {
        this.currentIndex = index
      })
    }
    .height('100%')
    .width('100%')
  }
}