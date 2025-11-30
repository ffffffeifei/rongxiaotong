import httpd from '../utils/httpd';

/**
 * id 商品的主键ID
 */
export const addCart = <T>(id: number): Promise<T> => {
  const path = `/cart/add/${id}`;

  return httpd({
    url: path,
    method: 'post',
  })
}


/**
 * 购物车列表接口
 */
export const getCartList = <T>(): Promise<T> => {
  const path = `/cart/show`;

  return httpd({
    url: path,
    method: 'get',
  })
}



/**
 * 购物车修改
 */
export const updateCart = <T>(id: number, count: number): Promise<T> => {
  const path = `/cart/update/${id}/${count}`;
  return httpd({
    url: path,
    method: 'put',
  })
}


/**
 * 购物车删除
 */
export const delCart = <T>(id: number): Promise<T> => {
  const path = `/cart/delete/${id}`;
  return httpd({
    url: path,
    method: 'delete',
  })
}



