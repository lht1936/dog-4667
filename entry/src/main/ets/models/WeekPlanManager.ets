import { WeekPlan } from './WeekPlan';

export class WeekPlanManager {
  private static readonly STORAGE_KEY = 'weekPlans';
  
  static saveWeekPlan(weekPlan: WeekPlan): void {
    const weekPlans = this.getWeekPlans();
    const existingIndex = weekPlans.findIndex(plan => plan.weekStartDate === weekPlan.weekStartDate);
    
    if (existingIndex !== -1) {
      weekPlans[existingIndex] = weekPlan;
    } else {
      weekPlans.push(weekPlan);
    }
    
    const json = JSON.stringify(weekPlans);
    localStorage.setItem(this.STORAGE_KEY, json);
  }
  
  static getWeekPlans(): WeekPlan[] {
    const json = localStorage.getItem(this.STORAGE_KEY);
    if (!json) {
      return [];
    }
    
    const weekPlansData = JSON.parse(json);
    return weekPlansData.map((data: any) => {
      const weekPlan = new WeekPlan(data.weekStartDate);
      weekPlan.id = data.id;
      weekPlan.plans = data.plans;
      return weekPlan;
    });
  }
  
  static getWeekPlanByStartDate(weekStartDate: string): WeekPlan | null {
    const weekPlans = this.getWeekPlans();
    const weekPlan = weekPlans.find(plan => plan.weekStartDate === weekStartDate);
    return weekPlan || null;
  }
  
  static deleteWeekPlan(weekStartDate: string): void {
    const weekPlans = this.getWeekPlans();
    const filteredWeekPlans = weekPlans.filter(plan => plan.weekStartDate !== weekStartDate);
    const json = JSON.stringify(filteredWeekPlans);
    localStorage.setItem(this.STORAGE_KEY, json);
  }
  
  static getCurrentWeekStartDate(): string {
    const today = new Date();
    const dayOfWeek = today.getDay();
    const diff = today.getDate() - dayOfWeek + (dayOfWeek === 0 ? -6 : 1); // 调整到周一
    const weekStart = new Date(today.setDate(diff));
    return weekStart.toISOString().split('T')[0];
  }
}