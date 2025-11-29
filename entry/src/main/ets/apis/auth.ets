import httpd from '../utils/httpd';

/*
  *泛型 T 代表的服务器端响应的内容的类型约束
  * D 代表的是客户端传递给服务器参数的类型的约束
  *
*/
export const loginApi = <T, D>(path: string, data: D) : Promise<T> =>{
  return httpd({
    url: path,
    method: 'post',
    data: data
  })//post处理的时候一般会提交额外的请求参数体
}