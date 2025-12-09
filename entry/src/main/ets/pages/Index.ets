import Cart from '../views/Cart';
import Home from '../views/Home';
import Mine from '../views/Mine';
import { SearchView } from '../views/Searchs';
import { router } from '@kit.ArkUI';
import { MyInfo } from '../views/MyInfo';


// 使用 AppStorage.setOrCreate('token', response.data); 存储的值如果需要持久存储,则我们需要使用另外的一个
// api 做一下持久化的声明即可 PersistentStorage = Persistent(持久\永久) + Storage(存储)
PersistentStorage.persistProp<string>('token', '');

// @ entry 修饰的组件一般叫做 页面组件,可以被路由导航

@Entry
@Component
struct Index {

  @State isPageVisible: boolean = true;
  @State currentIndex: number = 0;

  @Builder tabBuilder(title: string, targetIndex: number, selectedImg: Resource, normalImg: Resource) {
    Column() {
      Image(this.currentIndex === targetIndex ? selectedImg : normalImg)
        .size({ width: 25, height: 25 })
      Text(title)
        .fontColor(this.currentIndex === targetIndex ? '#69de9e' : '#ccc')
    }
    .width('100%')
    .height(50)
    .justifyContent(FlexAlign.Center)
  }


  build() {
    Column() {
      Tabs({ barPosition: BarPosition.End, index: this.currentIndex }) {
        TabContent() {
          //1.  每个选项的内容应该是很多的,不会只是一个文件,一般我们把每个选项的内容会单独的抽离到一个文件夹下面进行单独的管理
          // 这种方式也叫做 模块化开发(组件化开发)
          // 就是把功能模块单独的提取出来,放到某个目录下进行管理
          // Text('首页的内容').fontSize(30)
          Home();

        }
        .tabBar(this.tabBuilder('首页', 0, $r('app.media.icon_tab_home_active'), $r('app.media.icon_tab_home') ))
        // 2. tabBar 不单单只是文字,有的时候,我们需要为其设置图片+文字的布局,该如何实现?

        TabContent() {
          SearchView()
        }
        .tabBar(this.tabBuilder('搜索', 1, $r('app.media.icon_tab_search_active'), $r('app.media.icon_tab_search') ))

        TabContent() {
          Cart()
        }
        .tabBar(this.tabBuilder('购物车', 2, $r('app.media.icon_tab_cart_active'), $r('app.media.icon_tab_cart') ))

        TabContent() {
          MyInfo()
        }
        .tabBar(this.tabBuilder('我的', 3, $r('app.media.icon_tab_mine_active'), $r('app.media.icon_tab_mine') ))
      }
      .onChange((index: number) => {
        this.currentIndex = index
      })
    }
    .width('100%')
    .height('100%')
  }
}