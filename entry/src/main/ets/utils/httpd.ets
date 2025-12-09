import axios, { AxiosError, AxiosResponse, InternalAxiosRequestConfig } from '@ohos/axios';
import { baseUrl } from '../apis/BaseData';

const instance = axios.create({
  baseURL: baseUrl,
  timeout: 5000,
});

// 添加请求拦截器(1. 鉴权, 例如用户订单接口 购物车接口 这类接口是需要用户登录后才可以请求的
// 在登录接口使用后,服务器会颁发一个 token(令牌环) 凭证, 需要鉴权的接口携带这个 token 凭证
// 2. 普通,直接请求即可)
instance.interceptors.request.use((config: InternalAxiosRequestConfig) => {
  // 对请求数据做点什么
  config.headers['Authorization'] = AppStorage.get<string>('token') ? AppStorage.get<string>('token') : '';

  return config;
}, (error: AxiosError) => {
  // 对请求错误做些什么
  return Promise.reject(error);
});


// 添加响应拦截器
instance.interceptors.response.use((response: AxiosResponse) => {
  // 对响应数据做点什么 一般指的是对返回的状态码做判断
  return response.data;
}, (error: AxiosError) => {
  // 对响应错误做点什么
  return Promise.reject(error);
});


export default instance;
