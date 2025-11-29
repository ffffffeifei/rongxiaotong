import { http } from '@kit.NetworkKit';
import { JSON } from '@kit.ArkTS';

const BASE_URL = 'http://10.253.149.243:9090'
/*
通过服务器返回数据
* T专业的术语叫做 泛型（可以理解为 类型的参数化）
*
* 接口返回的时候由调用时才确定
 */
const getDataApi =  async <T>(url: string) : Promise<T>=> {
  const xhr = http.createHttp();
  const response = await xhr.request(BASE_URL + url, { method: http.RequestMethod.GET});
  return JSON.parse(response.result as string) as T;
}