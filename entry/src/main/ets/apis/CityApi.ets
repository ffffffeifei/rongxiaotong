import {HttpManager} from '../util/HttpManager'
import { RequestMethod } from '../util/RequestOption'
import http from '@ohos.net.http';
import { geoLocationManager } from '@kit.LocationKit';


const  apiKey = 'DgEDAJy/xzMDXXymiKTGguAAfM/42LYCtiRaC8vRwKbKBFCgAEPeJti8IJ2O8kuR696cBBUUsBTURgpxJOMeNfgg1aWHQzrfMkM+6Q=='


//获取IP信息
export function getMyIP() {
  return HttpManager.getInstance()
    .request('http://checkip.amazonaws.com/')
}

// 获取经纬度信息和城市信息
export function getLocation(ip: string) {
  // 每一个httpRequest对应一个HTTP请求任务，不可复用
  let httpRequest = http.createHttp();

  let options: http.HttpRequestOptions = {
    method: RequestMethod.POST,
    header: {
      'Authorization': `Bearer ${apiKey}`,
      'Content-Type': 'application/json',
      'x-forwarded-for': `${ip}`
    },
    extraData: {
      ip: ip
    }
  }
  return httpRequest.request('https://openlocation-drcn.platform.dbankcloud.com/networklocation/v1/ipLocation', options)
}

// 根据地点名获取经纬度
export function  getlatlng(locationName:string){
  let url = `https://siteapi.cloud.huawei.com/mapApi/v1/siteService/geocode`
  let option:http.HttpRequestOptions={
    method:RequestMethod.POST,
    header:{
      'Authorization':`Bearer ${apiKey}`,
      'Content-Type':'application/json',
    },
    extraData:{
      address:locationName
    }
  }
  return HttpManager.getInstance()
    .request(url,option)

}

// HMS服务，通过经纬度获取当前信息
export function getCity(lat:number, lng:number) {
  let options: http.HttpRequestOptions = {
    method: RequestMethod.POST,
    header: {
      "Content-Type": "application/json",
      "Authorization": `Bearer ${apiKey}`
    },
    extraData: {
      "location": {
        "lng": lng,
        "lat": lat
      }
    }
  }
  let url = `https://siteapi.cloud.huawei.com/mapApi/v1/siteService/reverseGeocode`
  return HttpManager.getInstance().request(url, options)
}

// 路径规划
export function getDrivingRoute(fromLat: number, fromLng: number, toLat: number, toLng: number) {
  let url = `https://mapapi.cloud.huawei.com/mapApi/v1/routeService/driving?key=${encodeURIComponent(apiKey)}`;
  let options: http.HttpRequestOptions = {
    method: RequestMethod.POST,
    header: {
      "Content-Type": "application/json"
    },
    extraData: {
      "origin": {
        "lat": fromLat,
        "lng": fromLng
      },
      "destination": {
        "lat": toLat,
        "lng": toLng
      }
    }
  }
  return HttpManager.getInstance().request(url, options);
}
