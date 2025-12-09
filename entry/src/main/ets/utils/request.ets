//完成网络请求的封装
import { http } from "@kit.NetworkKit";
import { baseUrl } from "../apis/BaseData";

const BASE_URL = baseUrl
/*
该函数完成 get 请求
 */
export const get = <T> (url: string): Promise<T> => {
  const xhr = http.createHttp();

  //返回的对象就是一个Promise对象
  const p = xhr.request(BASE_URL + url, { method: http.RequestMethod.GET});

  //Promise 对象 then 方法可以获取到结果
  //res 对象就是响应信息 res.result 就是接口返回的数据 json 格式的数据

  // then 方法返回的是
  return p.then((res) => {
    return JSON.parse(res.result as string) as T;
  })
}