import router from '@ohos.router';
import { FontWeight } from '@ohos.text';
import { FlexAlign } from '@ohos.layout';

@Entry
@Component
struct MainPage {
  private tabs = [
    { name: '食材管理', icon: '🍎', path: 'pages/IngredientListPage' },
    { name: '过期提醒', icon: '⏰', path: 'pages/ExpiryAlertPage' },
    { name: '菜谱推荐', icon: '🍳', path: 'pages/RecipeRecommendPage' },
    { name: '收藏菜谱', icon: '❤️', path: 'pages/FavoriteRecipePage' },
    { name: '一周计划', icon: '📅', path: 'pages/WeekPlanPage' }
  ];
  
  build() {
    Column() {
      Text('食材管理助手')
        .fontSize(24)
        .fontWeight(FontWeight.Bold)
        .margin({ top: 40, bottom: 40 })
      
      Grid() {
        ForEach(this.tabs, (tab) => {
          GridItem() {
            Column({
              space: 10
            }) {
              Button('')
                .width(80)
                .height(80)
                .backgroundColor('#007AFF')
                .borderRadius(20)
                .onClick(() => {
                  router.push({
                    url: tab.path
                  });
                })
                .overlay(
                  Text(tab.icon)
                    .fontSize(32)
                )
              Text(tab.name)
                .fontSize(14)
                .fontColor('#333333')
            }
            .alignItems(HorizontalAlign.Center)
          }
        })
      }
      .columnsTemplate('1fr 1fr')
      .columnsGap(20)
      .rowsGap(20)
      .padding({ left: 40, right: 40 })
      .width('100%')
    }
    .height('100%')
    .width('100%')
    .backgroundColor('#F5F5F5')
  }
}