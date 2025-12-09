export class Knowledges {
  knowledgeId: number = 0
  title: string = ''
  content: string = ''
  picPath: string = ''
  ownName: string = ''
  createTime: string = ''
  updateTime: string = ''
}

export interface Datas<T> {
  flag: boolean
  code: number
  message: string
  data?: T
}