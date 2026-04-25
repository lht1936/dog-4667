export class Recipe {
  id: string;
  name: string;
  ingredients: string[];
  steps: string[];
  category: string;
  cookingTime: number; // 分钟
  difficulty: string; // 简单、中等、困难
  isFavorite: boolean;
  imageUrl: string;

  constructor(
    name: string,
    ingredients: string[],
    steps: string[],
    category: string,
    cookingTime: number,
    difficulty: string,
    imageUrl: string = ''
  ) {
    this.id = Date.now().toString();
    this.name = name;
    this.ingredients = ingredients;
    this.steps = steps;
    this.category = category;
    this.cookingTime = cookingTime;
    this.difficulty = difficulty;
    this.isFavorite = false;
    this.imageUrl = imageUrl;
  }

  toggleFavorite(): void {
    this.isFavorite = !this.isFavorite;
  }

  getMatchScore(availableIngredients: string[]): number {
    let score = 0;
    const availableIngredientNames = availableIngredients.map(ing => ing.toLowerCase());
    
    for (const ingredient of this.ingredients) {
      const ingredientName = ingredient.toLowerCase();
      if (availableIngredientNames.some(avail => ingredientName.includes(avail) || avail.includes(ingredientName))) {
        score++;
      }
    }
    
    return score;
  }
}