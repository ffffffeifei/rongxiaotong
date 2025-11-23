
// 开发: 一般都是分文件进行管理,这种一般也叫做模块化开发
// 1. 每个模块都是独立(彼此之间没有联系)
// 2. 模块里面的成员默认都是私有,只能在当前的模块使用,如果要给其他的模块使用,则线暴露处理  export default
// 3. 其他的模块可以通过 import 进行导入使用

// @单词 这个专业的术语叫做 装饰器, 来修饰下面的代码
// export default  代表是把当前的这个组件导出

// struct 类似 以前面向对象里面的 Class 关键字

@Component
export default struct Cart {
  build() {
    Column() {
      Text("Cart");
    }
  }
}