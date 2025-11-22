import { router } from '@kit.ArkUI'

@Entry
@Component
struct Index {
  //当前选择的页面
  @State currentTabIndex: number = 0
  //选择的书的列表
  @State addedBookList?:BookMessage[] | undefined = []

  build() {
    Column() {
      // 上面显示的内容
      Column() {
        if(this.currentTabIndex === 0){
          //书架页面
          this.bookshelfPage()
        }else if(this.currentTabIndex === 1){
          //书城页面
          this.bookStorePage()
        }else if(this.currentTabIndex === 2){
          //福利页面
          this.welfarePage()
        }else if(this.currentTabIndex === 3){
          //分类页面
          this.categoryPage()
        }else if(this.currentTabIndex === 4){
          //个人中心页面
          this.personalCenterPage()
        }
      }
      .width('100%')
      .height(0)
      .layoutWeight(1)
      .padding(15)
      .justifyContent(FlexAlign.Start)

      // 下面的Tab栏
      Tabs({ barPosition: BarPosition.End }) {
        CustomTabBar({
          currentIndex:this.currentTabIndex,
        })
      }
      .height(80)
      .shadow({
        radius: 8,
        color: "#F8F8F8",
        offsetX: 0,
        offsetY: -2           // Y轴偏移 - 正值向下，负值向上
      })
    }
    .width("100%")
    .height("100%")
  }

  //书架页面
  @Builder bookshelfPage(){
    //页眉
    Row(){
      Text("书架")
        .fontSize(20)
        .fontWeight(FontWeight.Bold)
      Row() {
        //搜索按钮
        Image($rawfile("Index/Search.svg"))
          .width(20)
          .height(20)
        Blank()
          .width(20)
        //更多按钮
        Image($rawfile("Index/More.svg"))
          .width(24)
          .height(24)
      }
      .width(0)
      .layoutWeight(1)
      .justifyContent(FlexAlign.End)
    }
    .width("100%")
    .justifyContent(FlexAlign.Start)
    .margin({bottom:20})

    //内容区
    Scroll(){
      Column() {
        //上面显示小说的区域
        Column() {
          //如果有书籍就展示,没有就不展示
          Row() {
            if (this.addedBookList?.length !== 0) {
              //渲染的逻辑
            }
          }
          //添加书籍区域
          Row() {
            //左边选择图片区域
            Row() {
              Image($rawfile("Index/Add.svg"))
                .width(24)
                .height(24)
                .fillColor("#B7B7B7")
            }
            .width(70)
            .height("100%")
            .justifyContent(FlexAlign.Center)
            .margin({ right: 20 })
            .borderStyle(BorderStyle.Solid)
            .borderWidth(0.8)
            .borderColor("#B7B7B7")
            .borderRadius(5)

            //右边文字区域
            Text("添加你喜欢的小说")
              .fontColor("#B7B7B7")
          }
          .width("100%")
          .height(100)
          .onClick(()=>{
            this.currentTabIndex = 1
          })
        }
        .width("100%")
        .height(0)
        .layoutWeight(1)

        //底部书架上书籍数量计数器
        Row(){
          Text(`- 书架书籍共${this.addedBookList?.length}本 -`)
            .fontColor("#B7B7B7")
            .fontSize(12)
        }
        .width("100%")
        .height(20)
        .justifyContent(FlexAlign.Center)
      }
      .width("100%")
      .height("100%")
      .justifyContent(FlexAlign.SpaceBetween)
    }
    .width("100%")
    .height(0)
    .layoutWeight(1)
  }
  //书城页面
  @Builder bookStorePage(){
    Tabs({barPosition:BarPosition.Start}) {
      TabContent() {
        SortBookComponent()
      }.tabBar(SubTabBarStyle.of('精选').indicator({ color: Color.Red }).labelStyle({ selectedColor: Color.Red }))

      TabContent() {
        SortBookComponent()
      }.tabBar(SubTabBarStyle.of('男生').indicator({ color: Color.Red }).labelStyle({ selectedColor: Color.Red }))

      TabContent() {
        SortBookComponent()
      }.tabBar(SubTabBarStyle.of('女生').indicator({ color: Color.Red }).labelStyle({ selectedColor: Color.Red }))

      TabContent() {
        SortBookComponent()
      }.tabBar(SubTabBarStyle.of('听书').indicator({ color: Color.Red }).labelStyle({ selectedColor: Color.Red }))
    }
    .width("100%")
    .height("100%")
    .backgroundColor(Color.White)
  }
  //福利页面
  @Builder welfarePage(){
    Row(){
      Text("这是福利页面")
    }
  }
  //分类页面
  @Builder categoryPage(){
    Row(){
      Text("这是分类页面")
    }
  }
  //我的页面
  @Builder personalCenterPage(){
    Row(){
      Text("这是我的页面")
    }
  }
}

//主导航接口
interface TabItem {
  icon: Resource;
  text: string;
}

//图书信息接口
interface BookMessage {
  image:Resource;
  name:string;
  progress:number;
  length:number;
  isFinished:boolean
}

//底部自定义导航栏
@Component
struct CustomTabBar {
  @Link currentIndex: number

  // 直接使用 TabItem[] 类型，不需要 as
  private tabItems: TabItem[] = [
    { icon: $rawfile("Index/Bookshelf.svg"), text: '书架' },
    { icon: $rawfile("Index/Bookstore.svg"), text: '书城' },
    { icon: $rawfile("Index/Welfare.svg"), text: '福利' },
    { icon: $rawfile("Index/Category.svg"), text: '分类' },
    { icon: $rawfile("Index/PersonalCenter.svg"), text: '我的' }
  ]

  build() {
    Row() {
      ForEach(this.tabItems, (item: TabItem, index: number) => {
        Column() {
          if(index === 2) {
            Badge({
              value:'签到',
              style:{},
              position:BadgePosition.RightTop,
            }) {
              // 图标
              Image(item.icon)
                .width(20)
                .height(20)
                .fillColor(this.currentIndex === index ? '#60D6DB' : '#7F7F7F')
            }

            // 文字
            Text(item.text)
              .fontSize(12)
              .fontWeight(this.currentIndex === index ? FontWeight.Bold : FontWeight.Normal)
              .margin({ top: 4 })
          }else{
            // 图标
            Image(item.icon)
              .width(24)
              .height(24)
              .fillColor(this.currentIndex === index ? '#60D6DB' : '#7F7F7F')
            // 文字
            Text(item.text)
              .fontSize(12)
              .fontWeight(this.currentIndex === index ? FontWeight.Bold : FontWeight.Normal)
              .margin({ top: 4 })
          }
        }
        .onClick(() => {
          this.currentIndex = index
        })
        .layoutWeight(1)
        .justifyContent(FlexAlign.Center)
        .padding(8)
      })
    }
    .width('100%')
    .height(80)
    .backgroundColor("#FFF")
  }
}

//书城页面顶部导航栏
@Component
struct SortBookComponent {
  bookMessageList:BookMessage[] = [
    {
      image: $rawfile("BookImage/BookImage01.jpg"),
      name: "斗破苍穹",
      progress: 1,
      length: 1655,
      isFinished: true
    },
    {
      image: $rawfile("BookImage/BookImage02.jpg"),
      name: "圣墟",
      progress: 1,
      length: 1671,
      isFinished: true
    },
    {
      image: $rawfile("BookImage/BookImage03.jpg"),
      name: "完美世界",
      progress: 1,
      length: 2072,
      isFinished: true
    }
  ]
  build() {
    Scroll(){
      Column() {
        Row() {
          ForEach(this.bookMessageList,(item:BookMessage,index:number)=>{
            BookCardComponent({ bookMessage:item})
          })
        }
        .width("100%")
        .justifyContent(FlexAlign.SpaceBetween)
      }
      .width("100%")
      .height("100%")
      .justifyContent(FlexAlign.Start)
    }
    .width("100%")
    .height("100%")
    .padding(20)
    .backgroundColor(Color.White)
  }
}

@Component
struct BookCardComponent {
  bookMessage:BookMessage = {
  image: $rawfile("BookImage/DefaultImage.png"),
  name: '',
  progress:1,
  length: 0,
  isFinished: false
};
  build() {
    Column(){
      Image(this.bookMessage.image)
        .width(80)
        .height(100)
        .objectFit(ImageFit.Contain)
      Text(this.bookMessage.name)
      Row() {
        Text(`共${this.bookMessage.length}章`)
          .fontSize(12)
          .fontColor("#6F6D70")
        Text(`${this.bookMessage.isFinished ? "已" : "未"}完结`)
          .fontSize(12)
          .fontColor("#6F6D70")
      }
    }
    .width(80)
    .height(150)
    .justifyContent(FlexAlign.SpaceBetween)
    .onClick(()=>{
      AppStorage.setOrCreate<BookMessage>('currentBookMessage', this.bookMessage);
      this.getUIContext().getRouter().pushUrl({
        url:"pages/ReadingBookPage"
      },router.RouterMode.Standard,(err) => {
        if (err) {
          console.error(`调用pushUrl失败, 错误码是:${err.code}, 错误信息是:${err.message}`);
          return;
        }
        console.info('调用pushUrl成功');
      })
    })
  }
}