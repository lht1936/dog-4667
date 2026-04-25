import { Recipe } from '../models/Recipe';
import { RecipeManager } from '../models/RecipeManager';
import { IngredientManager } from '../models/IngredientManager';
import { FontWeight } from '@ohos.text';
import { FlexAlign } from '@ohos.layout';
import { ScrollDirection } from '@ohos.scroll';

@Entry
@Component
struct RecipeRecommendPage {
  @State recommendedRecipes: Recipe[] = [];
  @State availableIngredients: string[] = [];
  
  aboutToAppear() {
    this.loadRecommendedRecipes();
  }
  
  loadRecommendedRecipes() {
    const ingredients = IngredientManager.getIngredients();
    this.availableIngredients = ingredients.map(ing => ing.name);
    this.recommendedRecipes = RecipeManager.recommendRecipes(this.availableIngredients);
  }
  
  build() {
    Column() {
      Text('菜谱推荐')
        .fontSize(24)
        .fontWeight(FontWeight.Bold)
        .margin({ top: 40, bottom: 20 })
      
      if (this.availableIngredients.length === 0) {
        Text('请先添加食材，再查看推荐菜谱')
          .fontSize(16)
          .fontColor('#999999')
          .margin({ top: 100 })
      } else if (this.recommendedRecipes.length === 0) {
        Text('暂无推荐菜谱')
          .fontSize(16)
          .fontColor('#999999')
          .margin({ top: 100 })
      } else {
        Scroll() {
          Column({
            space: 15
          }) {
            ForEach(this.recommendedRecipes, (recipe: Recipe) => {
              Column() {
                if (recipe.imageUrl) {
                  Image(recipe.imageUrl)
                    .width('100%')
                    .height(200)
                    .borderRadius(12)
                    .margin({ left: 20, right: 20, top: 10 })
                }
                Text(recipe.name)
                  .fontSize(18)
                  .fontWeight(FontWeight.Bold)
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
    }
    .height('100%')
    .width('100%')
    .backgroundColor('#F5F5F5')
  }
}