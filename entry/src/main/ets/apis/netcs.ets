import httpd from '../utils/httpd';

export const getGoodsListByAxios = <T>(path: string) : Promise<T> => {
  return httpd.get(path);
}