export interface Datas<T> {
  flag: boolean
  code: number
  message: string
  data?: T
}

export class Item<T> {
  total: string = ''
  list: T[] = []
}

export class Reserves {
  address: string = ''
  answer: string = ''
  area: string = ''
  expertName: string = ''
  id: number = 0
  message: string = ''
  phone: string = ''
  plantCondition: string = ''
  plantDetail: string = ''
  plantName: string = ''
  questioner: string = ''
  soilCondition: string = ''
  status: number = 0
}

export class Question {
  answer: string = ''
  expertName: string = ''
  id: number = 0
  phone: string = ''
  plantName: string = ''
  question: string = ''
  questioner: string = ''
  status: number = 0
  title: string = ''
}

export class ExpertItem<T> {
  endRow: number = 0
  hasNextPage: boolean = true
  hasPreviousPage: boolean = true
  isFirstPage: boolean = true
  isLastPage: boolean = true
  list: T[] = []
}

export class Expert {
  belong: string = ''
  phone: string = ''
  position: string = ''
  profession: string = ''
  realName: string = ''
  userName: string = ''
}