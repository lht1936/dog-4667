export class WeekPlan {
  id: string;
  weekStartDate: string; // 格式：YYYY-MM-DD
  plans: {
    [day: string]: string[]; // 键是星期几（如：Monday, Tuesday），值是菜谱ID数组
  };

  constructor(weekStartDate: string) {
    this.id = Date.now().toString();
    this.weekStartDate = weekStartDate;
    this.plans = {
      Monday: [],
      Tuesday: [],
      Wednesday: [],
      Thursday: [],
      Friday: [],
      Saturday: [],
      Sunday: []
    };
  }

  addRecipe(day: string, recipeId: string): void {
    if (this.plans[day]) {
      this.plans[day].push(recipeId);
    }
  }

  removeRecipe(day: string, recipeId: string): void {
    if (this.plans[day]) {
      this.plans[day] = this.plans[day].filter(id => id !== recipeId);
    }
  }

  getRecipesForDay(day: string): string[] {
    return this.plans[day] || [];
  }
}