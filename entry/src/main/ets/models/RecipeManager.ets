import { Recipe } from './Recipe';

export class RecipeManager {
  private static readonly STORAGE_KEY: string = 'recipes';

  static saveRecipes(recipes: Recipe[]): void {
    const json = JSON.stringify(recipes);
    localStorage.setItem(RecipeManager.STORAGE_KEY, json);
  }

  static getRecipes(): Recipe[] {
    const json = localStorage.getItem(RecipeManager.STORAGE_KEY);
    if (!json) {
      return RecipeManager.getMockRecipes();
    }

    const recipesData = JSON.parse(json);
    return recipesData.map((data: any) => {
      const recipe = new Recipe(
        data.name,
        data.ingredients,
        data.steps,
        data.category,
        data.cookingTime,
        data.difficulty,
        data.imageUrl
      );
      recipe.id = data.id;
      recipe.isFavorite = data.isFavorite;
      return recipe;
    });
  }

  static addRecipe(recipe: Recipe): void {
    const recipes = RecipeManager.getRecipes();
    recipes.push(recipe);
    RecipeManager.saveRecipes(recipes);
  }

  static updateRecipe(updatedRecipe: Recipe): void {
    const recipes = RecipeManager.getRecipes();
    const index = recipes.findIndex(r => r.id === updatedRecipe.id);
    if (index !== -1) {
      recipes[index] = updatedRecipe;
      RecipeManager.saveRecipes(recipes);
    }
  }

  static deleteRecipe(id: string): void {
    const recipes = RecipeManager.getRecipes();
    const filteredRecipes = recipes.filter(r => r.id !== id);
    RecipeManager.saveRecipes(filteredRecipes);
  }

  static getFavoriteRecipes(): Recipe[] {
    const recipes = RecipeManager.getRecipes();
    return recipes.filter(r => r.isFavorite);
  }

  static getRecipesByCategory(category: string): Recipe[] {
    const recipes = RecipeManager.getRecipes();
    return recipes.filter(r => r.category === category);
  }

  static getCategories(): string[] {
    const recipes = RecipeManager.getRecipes();
    const categories = new Set(recipes.map(r => r.category));
    return Array.from(categories);
  }

  static recommendRecipes(availableIngredients: string[]): Recipe[] {
    const recipes = RecipeManager.getRecipes();
    const ingredientNames = availableIngredients.map(ing => ing.toLowerCase());

    const recipesWithScore = recipes.map(recipe => ({
      recipe,
      score: recipe.getMatchScore(ingredientNames)
    }));

    return recipesWithScore
      .filter(item => item.score > 0)
      .sort((a, b) => b.score - a.score)
      .map(item => item.recipe);
  }

  private static getMockRecipes(): Recipe[] {
    return [
      new Recipe(
        '番茄炒蛋',
        ['番茄', '鸡蛋', '盐', '糖', '葱花'],
        ['将番茄切块', '鸡蛋打散', '热锅倒油，倒入鸡蛋炒熟盛出', '锅中再倒入少量油，放入番茄炒软', '加入炒好的鸡蛋，加盐和糖调味', '撒上葱花即可'],
        '家常菜',
        15,
        '简单',
        'https://trae-api-cn.mchost.guru/api/ide/v1/text_to_image?prompt=tomato%20and%20egg%20stir%20fry%20Chinese%20food&image_size=square_hd'
      ),
      new Recipe(
        '青椒肉丝',
        ['青椒', '猪肉', '姜', '蒜', '料酒', '生抽', '盐'],
        ['猪肉切丝，用料酒和生抽腌制10分钟', '青椒切丝', '姜蒜切末', '热锅倒油，放入姜蒜爆香', '放入肉丝炒至变色', '加入青椒丝翻炒', '加盐调味即可'],
        '家常菜',
        20,
        '简单',
        'https://trae-api-cn.mchost.guru/api/ide/v1/text_to_image?prompt=green%20pepper%20and%20pork%20stir%20fry%20Chinese%20food&image_size=square_hd'
      ),
      new Recipe(
        '宫保鸡丁',
        ['鸡肉', '花生', '干辣椒', '姜', '蒜', '料酒', '生抽', '醋', '糖', '盐'],
        ['鸡肉切丁，用料酒和生抽腌制15分钟', '花生炒香备用', '姜蒜切末', '热锅倒油，放入干辣椒爆香', '放入鸡丁炒至变色', '加入姜蒜炒香', '加入醋、糖、盐调味', '最后加入花生翻炒即可'],
        '川菜',
        25,
        '中等',
        'https://trae-api-cn.mchost.guru/api/ide/v1/text_to_image?prompt=kung%20pao%20chicken%20Chinese%20food&image_size=square_hd'
      ),
      new Recipe(
        '糖醋排骨',
        ['排骨', '姜', '蒜', '料酒', '生抽', '老抽', '醋', '糖', '盐'],
        ['排骨切段，焯水备用', '姜蒜切末', '热锅倒油，放入排骨煎至两面金黄', '加入姜蒜爆香', '加入料酒、生抽、老抽、醋、糖和适量水', '大火烧开后转小火炖30分钟', '最后大火收汁即可'],
        '家常菜',
        40,
        '中等',
        'https://trae-api-cn.mchost.guru/api/ide/v1/text_to_image?prompt=sweet%20and%20sour%20ribs%20Chinese%20food&image_size=square_hd'
      ),
      new Recipe(
        '清蒸鱼',
        ['鱼', '姜', '葱', '料酒', '盐', '蒸鱼豉油'],
        ['鱼处理干净，在鱼身上划几刀', '姜切片，葱切段', '在鱼身上撒盐，浇上料酒', '在鱼肚子里放入姜片和葱段', '蒸锅水开后放入鱼，蒸10-15分钟', '取出鱼，倒掉蒸出的水', '撒上葱花，浇上热油和蒸鱼豉油即可'],
        '粤菜',
        20,
        '简单',
        'https://trae-api-cn.mchost.guru/api/ide/v1/text_to_image?prompt=steamed%20fish%20Chinese%20food&image_size=square_hd'
      )
    ];
  }
}