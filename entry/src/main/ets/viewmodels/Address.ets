export class Address {
  id: number = 0
  ownName: string = ''
  consignee: string = ''
  phone: string = ''
  addressDetail: string = ''
  isDefault: boolean = true
}

export interface TypeItem<T> {
  type: string
  item:T
}