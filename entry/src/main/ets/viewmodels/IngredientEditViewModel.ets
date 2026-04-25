import { Ingredient } from '../models/Ingredient';

export class IngredientEditViewModel {
  private ingredient: Ingredient | null = null;
  
  setIngredient(ingredient: Ingredient) {
    this.ingredient = ingredient;
  }
  
  createIngredient(
    name: string,
    quantity: number,
    unit: string,
    category: string,
    expiryDate: string
  ): Ingredient {
    return new Ingredient(name, quantity, unit, category, expiryDate);
  }
  
  updateIngredient(
    name: string,
    quantity: number,
    unit: string,
    category: string,
    expiryDate: string
  ): Ingredient {
    if (!this.ingredient) {
      throw new Error('No ingredient to update');
    }
    
    this.ingredient.name = name;
    this.ingredient.quantity = quantity;
    this.ingredient.unit = unit;
    this.ingredient.category = category;
    this.ingredient.expiryDate = expiryDate;
    this.ingredient.isExpired = this.ingredient.checkExpired();
    
    return this.ingredient;
  }
  
  getIngredient(): Ingredient | null {
    return this.ingredient;
  }
}