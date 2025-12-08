import httpd from '../utils/httpd';

/*
  *泛型 T 代表的服务器端响应的内容的类型约束
  * D 代表的是客户端传递给服务器参数的类型的约束
  *
*/
/*
 * id 商品的主键
 */
export const addCart = <T>(id: number) : Promise<T> =>{
  const path = `/cart/add/${id}`;

  return httpd({
    url: path,
    method: 'post'
  })
}

/*
 * 沟武校和列表接口
 */
export const getCartList = <T>() : Promise<T> =>{
  const path = `/cart/show`;
  return httpd({
    url: path,
  method: 'get'
})
}

/*
 * 购物车修改
 */
export const updateCart = <T>(id: number, count: number) : Promise<T> =>{
  const path = `/cart/update/${id}/${count}`;

  return httpd({
    url: path,
    method: 'put'
  })
}

/*
 * 购物车删除
 */
export const delCart = <T>(id: number) : Promise<T> =>{
  const path = `/cart/delete/${id}`;

  return httpd({
    url: path,
    method: 'delete'
  })
}




