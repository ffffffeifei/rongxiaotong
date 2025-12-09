export interface IKnowledgeItem {
  id: number
  title: string
  summary: string
  author: string
  picture: string
  picPath?: string // Add picPath to interface
  content: string
  createTime: string
}

export interface IKnowledgeListData {
  list: IKnowledgeItem[]
  total: number
  pageNum: number
}

export interface IKnowledgeItemDb {
  knowledgeId?: number
  knowledge_id?: number
  id?: number
  title?: string
  summary?: string
  author?: string
  picture?: string
  img?: string
  image?: string
  imgUrl?: string
  imageUrl?: string
  pic?: string
  picturePath?: string
  picPath?: string
  ownName?: string
  content?: string
  createTime?: string
  create_time?: string
  date?: string
}

export interface IKnowledgeListResponse {
  flag: boolean
  code: number
  message: string
  data: IKnowledgeListData | IKnowledgeItemDb[]
}

export interface IKnowledgeDetailResponse {
  flag: boolean
  code: number
  message: string
  data: IKnowledgeItem
}

export class IKnowledgeItemModel implements IKnowledgeItem {
  id: number = 0
  title: string = ''
  summary: string = ''
  author: string = ''
  picture: string = ''
  content: string = ''
  createTime: string = ''

  constructor(model: IKnowledgeItem) {
    this.id = model.id
    this.title = model.title
    this.summary = model.summary
    this.author = model.author
    // Prioritize picture, then picPath
    this.picture = model.picture || model.picPath || ''
    this.content = model.content
    this.createTime = model.createTime
  }
}

