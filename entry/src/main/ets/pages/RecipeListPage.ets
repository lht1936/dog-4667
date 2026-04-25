import { Recipe } from '../models/Recipe';
import { RecipeManager } from '../models/RecipeManager';
import { FontWeight } from '@ohos.text';
import { FlexAlign } from '@ohos.layout';
import { ScrollDirection } from '@ohos.scroll';

@Entry
@Component
struct RecipeListPage {
  @State recipes: Recipe[] = [];
  @State filteredRecipes: Recipe[] = [];
  @State selectedCategory: string = '全部';
  @State categories: string[] = ['全部'];
  
  aboutToAppear() {
    this.loadRecipes();
  }
  
  loadRecipes() {
    this.recipes = RecipeManager.getRecipes();
    this.filteredRecipes = this.recipes;
    this.categories = ['全部', ...RecipeManager.getCategories()];
  }
  
  filterByCategory(category: string) {
    this.selectedCategory = category;
    if (category === '全部') {
      this.filteredRecipes = this.recipes;
    } else {
      this.filteredRecipes = RecipeManager.getRecipesByCategory(category);
    }
  }
  
  toggleFavorite(recipe: Recipe) {
    recipe.toggleFavorite();
    RecipeManager.updateRecipe(recipe);
    this.loadRecipes();
  }
  
  build() {
    Column() {
      Text('菜谱列表')
        .fontSize(24)
        .fontWeight(FontWeight.Bold)
        .margin({ top: 40, bottom: 20 })
      
      // 分类筛选
      Scroll() {
        Row({
          space: 10
        }) {
          ForEach(this.categories, (category: string) => {
            Button(category)
              .width(80)
              .height(36)
              .backgroundColor(this.selectedCategory === category ? '#007AFF' : '#F0F0F0')
              .fontColor(this.selectedCategory === category ? '#FFFFFF' : '#000000')
              .borderRadius(18)
              .onClick(() => {
                this.filterByCategory(category);
              })
          })
        }
        .padding({ left: 20, right: 20, bottom: 20 })
      }
      .scrollable(ScrollDirection.Horizontal)
      
      // 菜谱列表
      Scroll() {
        Column({
          space: 15
        }) {
          ForEach(this.filteredRecipes, (recipe: Recipe) => {
            Column() {
              if (recipe.imageUrl) {
                Image(recipe.imageUrl)
                  .width('100%')
                  .height(200)
                  .borderRadius(12)
                  .margin({ left: 20, right: 20, top: 10 })
              }
              Row({
                space: 10
              }) {
                Text(recipe.name)
                  .fontSize(18)
                  .fontWeight(FontWeight.Bold)
                  .flexGrow(1)
                Button('')
                  .width(40)
                  .height(40)
                  .backgroundColor(recipe.isFavorite ? '#FF9900' : '#F0F0F0')
                  .borderRadius(20)
                  .onClick(() => {
                    this.toggleFavorite(recipe);
                  })
                  .overlay(
                    Text('★')
                      .fontSize(24)
                      .fontWeight(FontWeight.Bold)
                      .color(recipe.isFavorite ? '#FFFFFF' : '#999999')
                  )
              }
              .margin({ left: 20, right: 20, top: 10 })
              Row({
                space: 20
              }) {
                Text(`分类: ${recipe.category}`)
                  .fontSize(14)
                  .fontColor('#666666')
                Text(`用时: ${recipe.cookingTime}分钟`)
                  .fontSize(14)
                  .fontColor('#666666')
                Text(`难度: ${recipe.difficulty}`)
                  .fontSize(14)
                  .fontColor('#666666')
              }
              .margin({ left: 20, right: 20, top: 5 })
              Text('食材:')
                .fontSize(14)
                .fontWeight(FontWeight.Bold)
                .margin({ left: 20, right: 20, top: 10 })
              Text(recipe.ingredients.join('、'))
                .fontSize(14)
                .fontColor('#666666')
                .margin({ left: 20, right: 20 })
                .textOverflow({ overflow: TextOverflow.Ellipsis })
                .maxLines(2)
            }
            .backgroundColor('#FFFFFF')
            .borderRadius(12)
            .margin({ left: 20, right: 20, bottom: 10 })
            .shadow({
              color: '#000000',
              radius: 4,
              offsetX: 0,
              offsetY: 2,
              opacity: 0.1
            })
          })
        }
        .padding({ bottom: 20 })
      }
      .scrollable(ScrollDirection.Vertical)
      .height('100%')
    }
    .height('100%')
    .width('100%')
    .backgroundColor('#F5F5F5')
  }
}