import { Ingredient } from '../models/Ingredient';
import { IngredientManager } from '../models/IngredientManager';
import { FontWeight } from '@ohos.text';
import { FlexAlign } from '@ohos.layout';

@Entry
@Component
struct ExpiryAlertPage {
  @State nearExpiryIngredients: Ingredient[] = [];
  @State expiredIngredients: Ingredient[] = [];
  
  aboutToAppear() {
    this.loadExpiryIngredients();
  }
  
  loadExpiryIngredients() {
    this.nearExpiryIngredients = IngredientManager.getNearExpiryIngredients();
    this.expiredIngredients = IngredientManager.getExpiredIngredients();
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
      Text('过期提醒')
        .fontSize(24)
        .fontWeight(FontWeight.Bold)
        .margin({ top: 40, bottom: 20 })
      
      // 已过期食材
      if (this.expiredIngredients.length > 0) {
        Column({
          space: 10
        }) {
          Text('已过期食材')
            .fontSize(18)
            .fontWeight(FontWeight.Bold)
            .margin({ left: 20, top: 10, bottom: 10 })
          
          ForEach(this.expiredIngredients, (ingredient: Ingredient) => {
            Row({
              space: 15
            }) {
              Column({
                space: 5
              }) {
                Text(ingredient.name)
                  .fontSize(16)
                  .fontWeight(FontWeight.Bold)
                Text(`${ingredient.quantity} ${ingredient.unit}`)
                  .fontSize(14)
                  .fontColor('#666666')
              }
              .flexGrow(1)
              
              Text(this.getExpiryStatus(ingredient))
                .fontSize(14)
                .fontColor(this.getExpiryColor(ingredient))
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
          })
        }
      }
      
      // 即将过期食材
      if (this.nearExpiryIngredients.length > 0) {
        Column({
          space: 10
        }) {
          Text('即将过期食材')
            .fontSize(18)
            .fontWeight(FontWeight.Bold)
            .margin({ left: 20, top: 20, bottom: 10 })
          
          ForEach(this.nearExpiryIngredients, (ingredient: Ingredient) => {
            Row({
              space: 15
            }) {
              Column({
                space: 5
              }) {
                Text(ingredient.name)
                  .fontSize(16)
                  .fontWeight(FontWeight.Bold)
                Text(`${ingredient.quantity} ${ingredient.unit}`)
                  .fontSize(14)
                  .fontColor('#666666')
              }
              .flexGrow(1)
              
              Text(this.getExpiryStatus(ingredient))
                .fontSize(14)
                .fontColor(this.getExpiryColor(ingredient))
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
          })
        }
      }
      
      // 无过期食材提示
      if (this.expiredIngredients.length === 0 && this.nearExpiryIngredients.length === 0) {
        Text('暂无过期食材')
          .fontSize(16)
          .fontColor('#999999')
          .margin({ top: 100 })
      }
    }
    .height('100%')
    .width('100%')
    .backgroundColor('#F5F5F5')
  }
}