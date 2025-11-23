import Cart from '../views/Cart';
import Home from '../views/Home';
import Mine from '../views/Mine';
import Searchs from '../views/Searchs';

//@Entry修饰的叫做页面组件，可以被路由导航
@Entry
@Component
struct Index {
  @State currentIndex: number = 0;
  @Builder tabBuilder(title: string, targetIndex: number, selectedImg: Resource, normalImg: Resource) {
    Column() {
      Image(this.currentIndex === targetIndex ? selectedImg : normalImg)
        .size({ width: 25, height: 25 })
      Text(title)
        .fontColor(this.currentIndex === targetIndex ? '#1698CE' : '#6B6B6B')
    }
    .width('100%')
    .height(50)
    .justifyContent(FlexAlign.Center)
  }
  build() {
    Column() {
      Tabs({ barPosition: BarPosition.End , index: this.currentIndex}){
        TabContent() {
          //每个选项的内容很多，不会只有一个文件，一般我们会把每个选项的内容单独抽离到一个文件夹中
          //故要使用模块化开发
          Home();
        }
        .tabBar(this.tabBuilder('首页', 0, $r('app.media.icon_tab_home_active'), $r('app.media.home')));
        //tarBar还有图片

        TabContent() {
          Searchs();
        }
        .tabBar(this.tabBuilder('搜索',1,$r('app.media.icon_tab_search_active'),$r('app.media.icon_tab_search')));

        TabContent() {
          Cart();
        }
        .tabBar(this.tabBuilder('购物车',2, $r('app.media.icon_tab_cart_active'), $r('app.media.icon_tab_cart')))

        TabContent() {
          Mine();
        }
        .tabBar(this.tabBuilder('我的', 3, $r('app.media.icon_tab_mine_active'), $r('app.media.icon_tab_mine_active')))
      }
      .onChange((index: number) => {
        this.currentIndex = index
      })
    }
    .height('100%')
    .width('100%')
  }
}