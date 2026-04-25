import { Ingredient } from '../models/Ingredient';
import { IngredientEditViewModel } from '../viewmodels/IngredientEditViewModel';
import { IngredientManager } from '../models/IngredientManager';
import router from '@ohos.router';
import { InputType } from '@ohos.input';
import { FontWeight } from '@ohos.text';

@Entry
@Component
struct IngredientEditPage {
  private viewModel: IngredientEditViewModel = new IngredientEditViewModel();
  private isEdit: boolean = false;
  
  @State name: string = '';
  @State quantity: number = 1;
  @State unit: string = '个';
  @State category: string = '蔬菜';
  @State expiryDate: string = new Date().toISOString().split('T')[0];
  
  private categories: string[] = ['蔬菜', '水果', '肉类', '海鲜', '调料', '主食', '其他'];
  private units: string[] = ['个', '斤', '两', '克', '千克', '毫升', '升', '包', '盒'];
  
  aboutToAppear() {
    const params = router.getParams();
    if (params && params['ingredient']) {
      const ingredient = params['ingredient'] as Ingredient;
      this.isEdit = true;
      this.viewModel.setIngredient(ingredient);
      this.name = ingredient.name;
      this.quantity = ingredient.quantity;
      this.unit = ingredient.unit;
      this.category = ingredient.category;
      this.expiryDate = ingredient.expiryDate;
    }
  }
  
  build() {
    Column({
      space: 20
    }) {
      Text(this.isEdit ? '编辑食材' : '添加食材')
        .fontSize(24)
        .fontWeight(FontWeight.Bold)
        .margin({ top: 40 })
      
      Column({
        space: 15
      }) {
        // 食材名称
        Row({
          space: 10
        }) {
          Text('食材名称:')
            .width(80)
            .fontSize(16)
          TextInput({
            text: this.name
          })
            .width('100%')
            .height(40)
            .borderRadius(8)
            .border({ width: 1, color: '#CCCCCC' })
            .onChange((value: string) => {
              this.name = value;
            })
        }
        
        // 数量
        Row({
          space: 10
        }) {
          Text('数量:')
            .width(80)
            .fontSize(16)
          TextInput({
            text: this.quantity.toString(),
            type: InputType.Number
          })
            .width('100%')
            .height(40)
            .borderRadius(8)
            .border({ width: 1, color: '#CCCCCC' })
            .onChange((value: string) => {
              this.quantity = parseFloat(value) || 1;
            })
        }
        
        // 单位
        Row({
          space: 10
        }) {
          Text('单位:')
            .width(80)
            .fontSize(16)
          Dropdown({
            value: this.unit,
            options: this.units
          })
            .width('100%')
            .height(40)
            .borderRadius(8)
            .border({ width: 1, color: '#CCCCCC' })
            .onSelect((index: number) => {
              this.unit = this.units[index];
            })
        }
        
        // 分类
        Row({
          space: 10
        }) {
          Text('分类:')
            .width(80)
            .fontSize(16)
          Dropdown({
            value: this.category,
            options: this.categories
          })
            .width('100%')
            .height(40)
            .borderRadius(8)
            .border({ width: 1, color: '#CCCCCC' })
            .onSelect((index: number) => {
              this.category = this.categories[index];
            })
        }
        
        // 保质期
        Row({
          space: 10
        }) {
          Text('保质期:')
            .width(80)
            .fontSize(16)
          TextInput({
            text: this.expiryDate,
            placeholder: 'YYYY-MM-DD'
          })
            .width('100%')
            .height(40)
            .borderRadius(8)
            .border({ width: 1, color: '#CCCCCC' })
            .onChange((value: string) => {
              this.expiryDate = value;
            })
        }
      }
      .padding({ left: 20, right: 20 })
      
      Row({
        space: 20
      }) {
        Button('取消')
          .width('45%')
          .height(45)
          .backgroundColor('#F0F0F0')
          .onClick(() => {
            router.back();
          })
        Button(this.isEdit ? '保存' : '添加')
          .width('45%')
          .height(45)
          .backgroundColor('#007AFF')
          .onClick(() => {
            if (this.isEdit) {
              const updatedIngredient = this.viewModel.updateIngredient(
                this.name,
                this.quantity,
                this.unit,
                this.category,
                this.expiryDate
              );
              IngredientManager.updateIngredient(updatedIngredient);
            } else {
              const newIngredient = this.viewModel.createIngredient(
                this.name,
                this.quantity,
                this.unit,
                this.category,
                this.expiryDate
              );
              IngredientManager.addIngredient(newIngredient);
            }
            router.back();
          })
      }
      .padding({ left: 20, right: 20, top: 20 })
    }
    .height('100%')
    .width('100%')
  }
}

@Component
struct Dropdown {
  private value: string;
  private options: string[];
  private onSelect: (index: number) => void;
  @State isOpen: boolean = false;
  
  constructor(params: {
    value: string;
    options: string[];
    onSelect?: (index: number) => void;
  }) {
    this.value = params.value;
    this.options = params.options;
    this.onSelect = params.onSelect || (() => {});
  }
  
  build() {
    Column() {
      Row({
        space: 10
      }) {
        Text(this.value)
          .flexGrow(1)
        Text('▼')
          .fontSize(16)
      }
      .width('100%')
      .height(40)
      .padding({ left: 10, right: 10 })
      .borderRadius(8)
      .border({ width: 1, color: '#CCCCCC' })
      .onClick(() => {
        this.isOpen = !this.isOpen;
      })
      
      if (this.isOpen) {
        Column({
          space: 5
        }) {
          ForEach(this.options, (option: string, index: number) => {
            Text(option)
              .width('100%')
              .height(40)
              .padding({ left: 10, right: 10 })
              .backgroundColor('#F0F0F0')
              .onClick(() => {
                this.value = option;
                this.onSelect(index);
                this.isOpen = false;
              })
          })
        }
        .width('100%')
        .borderRadius(8)
        .border({ width: 1, color: '#CCCCCC' })
        .margin({ top: 5 })
      }
    }
  }
}