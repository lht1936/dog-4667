import { Ingredient } from '../models/Ingredient';
import { IngredientManager } from '../models/IngredientManager';
import router from '@ohos.router';
import { FontWeight } from '@ohos.text';
import { AlertDialog } from '@ohos.alert';
import { FlexAlign } from '@ohos.layout';
import { ScrollDirection } from '@ohos.scroll';
import { ListItem } from '@ohos.list';

@Entry
@Component
struct IngredientListPage {
  @State ingredients: Ingredient[] = [];
  @State filteredIngredients: Ingredient[] = [];
  @State selectedCategory: string = '全部';
  @State categories: string[] = ['全部'];
  
  aboutToAppear() {
    this.loadIngredients();
  }
  
  loadIngredients() {
    this.ingredients = IngredientManager.getIngredients();
    this.filteredIngredients = this.ingredients;
    this.categories = ['全部', ...IngredientManager.getCategories()];
  }
  
  filterByCategory(category: string) {
    this.selectedCategory = category;
    if (category === '全部') {
      this.filteredIngredients = this.ingredients;
    } else {
      this.filteredIngredients = IngredientManager.getIngredientsByCategory(category);
    }
  }
  
  editIngredient(ingredient: Ingredient) {
    router.push({
      url: 'pages/IngredientEditPage',
      params: { ingredient }
    });
  }
  
  deleteIngredient(id: string) {
    AlertDialog.show({
      title: '确认删除',
      message: '确定要删除这个食材吗？',
      primaryButton: {
        value: '取消',
        action: () => {}
      },
      secondaryButton: {
        value: '删除',
        action: () => {
          IngredientManager.deleteIngredient(id);
          this.loadIngredients();
        }
      }
    });
  }
  
  getExpiryStatus(ingredient: Ingredient): string {
    if (ingredient.isExpired) {
      return '已过期';
    } else if (ingredient.isNearExpiry()) {
      return `即将过期 (${ingredient.getDaysUntilExpiry()}天)`;
    } else {
      return `剩余 ${ingredient.getDaysUntilExpiry()} 天`;
    }
  }
  
  getExpiryColor(ingredient: Ingredient): string {
    if (ingredient.isExpired) {
      return '#FF0000';
    } else if (ingredient.isNearExpiry()) {
      return '#FF9900';
    } else {
      return '#008000';
    }
  }
  
  build() {
    Column() {
      // 顶部标题和添加按钮
      Row({
        space: 10
      }) {
        Text('食材管理')
          .fontSize(24)
          .fontWeight(FontWeight.Bold)
        Button('')
          .width(40)
          .height(40)
          .backgroundColor('#007AFF')
          .borderRadius(20)
          .onClick(() => {
            router.push({
              url: 'pages/IngredientEditPage'
            });
          })
          .overlay(
            Text('+')
              .fontSize(24)
              .fontWeight(FontWeight.Bold)
              .color('#FFFFFF')
          )
      }
      .width('100%')
      .padding({ left: 20, right: 20, top: 40, bottom: 20 })
      .justifyContent(FlexAlign.SpaceBetween)
      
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
      
      // 食材列表
      if (this.filteredIngredients.length === 0) {
        Text('暂无食材')
          .fontSize(16)
          .fontColor('#999999')
          .margin({ top: 100 })
      } else {
        List({
          space: 10
        }) {
          ForEach(this.filteredIngredients, (ingredient: Ingredient) => {
            ListItem() {
              Row({
                space: 15
              }) {
                Column({
                  space: 5
                }) {
                  Text(ingredient.name)
                    .fontSize(18)
                    .fontWeight(FontWeight.Bold)
                  Text(`${ingredient.quantity} ${ingredient.unit}`)
                    .fontSize(14)
                    .fontColor('#666666')
                  Text(`分类: ${ingredient.category}`)
                    .fontSize(12)
                    .fontColor('#999999')
                }
                .flexGrow(1)
                
                Column({
                  space: 5
                }) {
                  Text(this.getExpiryStatus(ingredient))
                    .fontSize(14)
                    .fontColor(this.getExpiryColor(ingredient))
                  Row({
                    space: 10
                  }) {
                    Button('编辑')
                      .width(60)
                      .height(30)
                      .backgroundColor('#007AFF')
                      .fontColor('#FFFFFF')
                      .borderRadius(15)
                      .onClick(() => {
                        this.editIngredient(ingredient);
                      })
                    Button('删除')
                      .width(60)
                      .height(30)
                      .backgroundColor('#FF0000')
                      .fontColor('#FFFFFF')
                      .borderRadius(15)
                      .onClick(() => {
                        this.deleteIngredient(ingredient.id);
                      })
                  }
                }
              }
              .padding({ left: 20, right: 20, top: 15, bottom: 15 })
              .backgroundColor('#FFFFFF')
              .borderRadius(12)
              .margin({ left: 20, right: 20 })
              .shadow({
                color: '#000000',
                radius: 4,
                offsetX: 0,
                offsetY: 2,
                opacity: 0.1
              })
            }
          })
        }
        .width('100%')
        .height('100%')
        .padding({ top: 10, bottom: 20 })
      }
    }
    .height('100%')
    .width('100%')
    .backgroundColor('#F5F5F5')
  }
}