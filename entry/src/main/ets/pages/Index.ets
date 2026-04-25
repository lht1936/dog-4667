import router from '@ohos.router';

@Entry
@Component
struct Index {
  aboutToAppear() {
    router.push({
      url: 'pages/MainPage'
    });
  }

  build() {
    Column() {
      Text('Loading...')
    }
    .height('100%')
    .width('100%')
  }
}