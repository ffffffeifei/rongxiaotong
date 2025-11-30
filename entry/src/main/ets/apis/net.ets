import http from '@ohos.net.http';
const BASE_URL = 'http://10.191.64.98:9090';
/**
 * 通过服务器返回数据
 * T 专业的术语叫做 泛型(可以理解为 类型的参数化)
 *
 * 接口返回的时候到底是什么类型,需要在调用的时候,我们传递类型
 * getDataFromServerApi<明确一个类型>
 *
 */
const getDataApi = async  <T>(url: string) : Promise<T | null> => {
  const xhr = http.createHttp();
  const response = await  xhr.request(BASE_URL + url, { method: http.RequestMethod.GET });
  return JSON.parse(response.result as string) as T;
}