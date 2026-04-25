import { WeekPlan } from '../models/WeekPlan';
import { WeekPlanManager } from '../models/WeekPlanManager';
import { RecipeManager } from '../models/RecipeManager';
import { Recipe } from '../models/Recipe';
import { FontWeight } from '@ohos.text';
import { FlexAlign } from '@ohos.layout';
import { ScrollDirection } from '@ohos.scroll';
import { AlertDialog } from '@ohos.alert';

@Entry
@Component
struct WeekPlanPage {
  @State weekPlan: WeekPlan = new WeekPlan(WeekPlanManager.getCurrentWeekStartDate());
  @State recipes: Recipe[] = [];
  @State selectedDay: string = '';
  @State showRecipeDialog: boolean = false;
  
  private days = [
    { en: 'Monday', zh: '周一' },
    { en: 'Tuesday', zh: '周二' },
    { en: 'Wednesday', zh: '周三' },
    { en: 'Thursday', zh: '周四' },
    { en: 'Friday', zh: '周五' },
    { en: 'Saturday', zh: '周六' },
    { en: 'Sunday', zh: '周日' }
  ];
  
  aboutToAppear() {
    this.loadWeekPlan();
    this.loadRecipes();
  }
  
  loadWeekPlan() {
    const currentWeekStart = WeekPlanManager.getCurrentWeekStartDate();
    const existingPlan = WeekPlanManager.getWeekPlanByStartDate(currentWeekStart);
    if (existingPlan) {
      this.weekPlan = existingPlan;
    } else {
      this.weekPlan = new WeekPlan(currentWeekStart);
    }
  }
  
  loadRecipes() {
    this.recipes = RecipeManager.getRecipes();
  }
  
  saveWeekPlan() {
    WeekPlanManager.saveWeekPlan(this.weekPlan);
  }
  
  openRecipeDialog(day: string) {
    this.selectedDay = day;
    this.showRecipeDialog = true;
  }
  
  addRecipeToDay(recipeId: string) {
    this.weekPlan.addRecipe(this.selectedDay, recipeId);
    this.saveWeekPlan();
    this.showRecipeDialog = false;
  }
  
  removeRecipeFromDay(day: string, recipeId: string) {
    this.weekPlan.removeRecipe(day, recipeId);
    this.saveWeekPlan();
  }
  
  getRecipeById(id: string): Recipe | undefined {
    return this.recipes.find(recipe => recipe.id === id);
  }
  
  build() {
    Column() {
      Text('一周做饭计划')
        .fontSize(24)
        .fontWeight(FontWeight.Bold)
        .margin({ top: 40, bottom: 20 })
      
      Scroll() {
        Column({
          space: 20
        }) {
          ForEach(this.days, (day) => {
            Column() {
              Row({
                space: 10
              }) {
                Text(day.zh)
                  .fontSize(18)
                  .fontWeight(FontWeight.Bold)
                  .flexGrow(1)
                Button('添加菜谱')
                  .width(100)
                  .height(36)
                  .backgroundColor('#007AFF')
                  .fontColor('#FFFFFF')
                  .borderRadius(18)
                  .onClick(() => {
                    this.openRecipeDialog(day.en);
                  })
              }
              .margin({ left: 20, right: 20, top: 10 })
              
              const dayRecipes = this.weekPlan.getRecipesForDay(day.en);
              if (dayRecipes.length === 0) {
                Text('暂无菜谱')
                  .fontSize(14)
                  .fontColor('#999999')
                  .margin({ left: 20, right: 20, top: 10, bottom: 10 })
              } else {
                Column({
                  space: 10
                }) {
                  ForEach(dayRecipes, (recipeId) => {
                    const recipe = this.getRecipeById(recipeId);
                    if (recipe) {
                      Row({
                        space: 10
                      }) {
                        Text(recipe.name)
                          .fontSize(16)
                          .flexGrow(1)
                        Button('删除')
                          .width(60)
                          .height(30)
                          .backgroundColor('#FF0000')
                          .fontColor('#FFFFFF')
                          .borderRadius(15)
                          .onClick(() => {
                            this.removeRecipeFromDay(day.en, recipeId);
                          })
                      }
                      .padding({ left: 20, right: 20, top: 10, bottom: 10 })
                      .backgroundColor('#F0F0F0')
                      .borderRadius(8)
                      .margin({ left: 20, right: 20 })
                    }
                  })
                }
              }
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
      
      // 菜谱选择对话框
      if (this.showRecipeDialog) {
        Column() {
          Text('选择菜谱')
            .fontSize(18)
            .fontWeight(FontWeight.Bold)
            .margin({ top: 20, bottom: 10 })
          
          Scroll() {
            Column({
              space: 10
            }) {
              ForEach(this.recipes, (recipe) => {
                Row({
                  space: 10
                }) {
                  Text(recipe.name)
                    .fontSize(16)
                    .flexGrow(1)
                  Button('添加')
                    .width(60)
                    .height(30)
                    .backgroundColor('#007AFF')
                    .fontColor('#FFFFFF')
                    .borderRadius(15)
                    .onClick(() => {
                      this.addRecipeToDay(recipe.id);
                    })
                }
                .padding({ left: 20, right: 20, top: 10, bottom: 10 })
                .backgroundColor('#F0F0F0')
                .borderRadius(8)
                .margin({ left: 20, right: 20 })
              })
            }
          }
          .height(300)
          .scrollable(ScrollDirection.Vertical)
          
          Button('取消')
            .width('80%')
            .height(45)
            .backgroundColor('#F0F0F0')
            .margin({ top: 20, bottom: 20 })
            .onClick(() => {
              this.showRecipeDialog = false;
            })
        }
        .position({ x: '10%', y: '20%' })
        .width('80%')
        .height('60%')
        .backgroundColor('#FFFFFF')
        .borderRadius(12)
        .shadow({
          color: '#000000',
          radius: 8,
          offsetX: 0,
          offsetY: 4,
          opacity: 0.3
        })
      }
    }
    .height('100%')
    .width('100%')
    .backgroundColor('#F5F5F5')
  }
}