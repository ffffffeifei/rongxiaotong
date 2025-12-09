import { HttpManager } from '../util/HttpManager'
import { RequestMethod } from '../util/RequestOption'

import http from '@ohos.net.http'
import { baseUrl } from './BaseData'


//获取商品货源/求购需求
export function getGoods(type: string, pn: number) {
  let options: http.HttpRequestOptions = {
    method: RequestMethod.GET
  }
  let url = `${baseUrl}/order/${type}/${pn}`
  return HttpManager.getInstance().request(url, options)
}

//通过关键字分页查询
export function getGoodsByParam(keyword: string, pn: number) {
  let url = `${baseUrl}/order/searchAllByKeys/${encodeURI(keyword)}/${pn}`
  let options: http.HttpRequestOptions = {
    method: RequestMethod.GET
  }
  return HttpManager.getInstance().request(url, options)
}


