import httpd from '../utils/httpd';

export const getKnowledgeList = <T>(pageNum: number): Promise<T> => {
  const path = `/knowledge/${pageNum}`;
  return httpd({
    url: path,
    method: 'get'
  })
}

export const getKnowledgeDetail = <T>(id: number): Promise<T> => {
  const path = `/knowledge/${id}`;
  return httpd({
    url: path,
    method: 'get'
  })
}
