import http from '@ohos.net.http';

const BASE_URL = 'http://10.253.152.116:9090';
// const BASE_URL = 'http://www.shop.com';

/**
 * 该工具函数完成 get 请求
 */
export const get = <T> (url: string): Promise<T> => {

  const xhr = http.createHttp();

  // 返回的对象就是一个 Promise 对象
  const p = xhr.request(BASE_URL + url, { method: http.RequestMethod.GET });

  //  Promise 对象 then 方法可以获取到结果
  //  res 参数就是响应信息 res.result 就是接口返回的数据 json 格式的数据

  // then 方法返回的又是一个 Promise对象,并且这个对象里面有 T 这个类型的数据
  return p.then((res) => {
    return JSON.parse( res.result as string ) as T;
  });
}