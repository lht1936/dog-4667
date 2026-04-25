export class Ingredient {
  id: string;
  name: string;
  quantity: number;
  unit: string;
  category: string;
  expiryDate: string; // 格式：YYYY-MM-DD
  addedDate: string; // 格式：YYYY-MM-DD
  isExpired: boolean;

  constructor(
    name: string,
    quantity: number,
    unit: string,
    category: string,
    expiryDate: string
  ) {
    this.id = Date.now().toString();
    this.name = name;
    this.quantity = quantity;
    this.unit = unit;
    this.category = category;
    this.expiryDate = expiryDate;
    this.addedDate = new Date().toISOString().split('T')[0];
    this.isExpired = this.checkExpired();
  }

  checkExpired(): boolean {
    const today = new Date();
    const expiry = new Date(this.expiryDate);
    return expiry < today;
  }

  getDaysUntilExpiry(): number {
    const today = new Date();
    const expiry = new Date(this.expiryDate);
    const diffTime = expiry.getTime() - today.getTime();
    const diffDays = Math.ceil(diffTime / (1000 * 60 * 60 * 24));
    return diffDays;
  }

  isNearExpiry(days: number = 3): boolean {
    const daysUntilExpiry = this.getDaysUntilExpiry();
    return daysUntilExpiry >= 0 && daysUntilExpiry <= days;
  }
}