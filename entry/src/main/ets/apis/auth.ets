import httpd from '../utils/httpd';

/**
 * T 代表的是服务器端响应的内容的类型约束
 * D 代表的是客户端传递给服务器参数的类型的约束
 */
export const loginApi = <T, D>(path: string, data: D): Promise<T> => {
  // post 处理的时候,一般是会提交额外的请求体参数
  return httpd({
    url: path,
    method: 'post',
    data: data,
  })
}


/**
 * 登录用户的基本信息(这个接口是要用户登录之后才可以访问)
 * 这种类型的接口叫做: 鉴权接口
 * 需要在请求头里面传递:
 * Authorization : 值就是成功登录后服务器颁发的 token
 */
export const getUserInfo = <T>(): Promise<T> => {
  const path = '/user/loginSelectByUsername';
  return httpd({
    url: path,
    method: 'get'
  })
}


/**
 * 用户注册接口
 */
export const register = <T, D>(data: D): Promise<T> => {
  const path = '/user/add';
  return httpd({
    url: path,
    method: 'post',
    data,
  })
}

