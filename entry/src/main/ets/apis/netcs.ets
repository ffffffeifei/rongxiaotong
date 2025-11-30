import httpd from '../utils/httpd';

/**
 * 泛型 T 代表的服务器端响应数据的类型,由调用者传递
 * @param path
 * @returns
 */
export  const getGoodsListByAxios = <T>(path: string) : Promise<T> => {
  return httpd.get(path); // http.get 返回的是一个 Promise对象
}