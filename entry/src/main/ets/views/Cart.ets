//开发：一般都是分文件进行管理，这种叫做模块化开发
//1.每个模块都是独立（彼此之间没有联系）
//2.模块里面的成员默认都是私有，只能在当前的模块使用，如果要给其他模块使用，则是暴露处理 export default
//3.其他的模块可以通过import进行导入使用
//@单词 这个专业的术语叫做装饰器，来修饰下面的代码
//export default 代表把前的这个之间导出

//struct 类似class
@Component
export default struct Cart{
  build() {
    Column(){
      Text("Cart")
    }
  }
}