import { Ingredient } from './Ingredient';

export class IngredientManager {
  private static readonly STORAGE_KEY = 'ingredients';
  
  static saveIngredients(ingredients: Ingredient[]): void {
    const json = JSON.stringify(ingredients);
    localStorage.setItem(this.STORAGE_KEY, json);
  }
  
  static getIngredients(): Ingredient[] {
    const json = localStorage.getItem(this.STORAGE_KEY);
    if (!json) {
      return [];
    }
    
    const ingredientsData = JSON.parse(json);
    return ingredientsData.map((data: any) => {
      const ingredient = new Ingredient(
        data.name,
        data.quantity,
        data.unit,
        data.category,
        data.expiryDate
      );
      ingredient.id = data.id;
      ingredient.addedDate = data.addedDate;
      ingredient.isExpired = data.isExpired;
      return ingredient;
    });
  }
  
  static addIngredient(ingredient: Ingredient): void {
    const ingredients = this.getIngredients();
    ingredients.push(ingredient);
    this.saveIngredients(ingredients);
  }
  
  static updateIngredient(updatedIngredient: Ingredient): void {
    const ingredients = this.getIngredients();
    const index = ingredients.findIndex(i => i.id === updatedIngredient.id);
    if (index !== -1) {
      ingredients[index] = updatedIngredient;
      this.saveIngredients(ingredients);
    }
  }
  
  static deleteIngredient(id: string): void {
    const ingredients = this.getIngredients();
    const filteredIngredients = ingredients.filter(i => i.id !== id);
    this.saveIngredients(filteredIngredients);
  }
  
  static getExpiredIngredients(): Ingredient[] {
    const ingredients = this.getIngredients();
    return ingredients.filter(i => i.isExpired);
  }
  
  static getNearExpiryIngredients(days: number = 3): Ingredient[] {
    const ingredients = this.getIngredients();
    return ingredients.filter(i => i.isNearExpiry(days));
  }
  
  static getIngredientsByCategory(category: string): Ingredient[] {
    const ingredients = this.getIngredients();
    return ingredients.filter(i => i.category === category);
  }
  
  static getCategories(): string[] {
    const ingredients = this.getIngredients();
    const categories = new Set(ingredients.map(i => i.category));
    return Array.from(categories);
  }
}