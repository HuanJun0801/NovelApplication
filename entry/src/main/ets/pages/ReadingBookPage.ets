//图书信息接口
interface BookMessage {
  image:Resource;
  name:string;
  progress:number;
  length:number;
  isFinished:boolean
}

@Entry
@Component
struct ReadingBookPage {
  @StorageLink('currentBookMessage') bookMessage: BookMessage = {
    image: $rawfile("BookImage/DefaultImage.png"),
    name: '',
    progress:1,
    length: 0,
    isFinished: false
  };
  build() {
    Column(){
      Image(this.bookMessage?.image)
        .width(80)
        .height(100)
        .objectFit(ImageFit.Contain)
      Text(this.bookMessage?.name)
      Row() {
        Text(`共${this.bookMessage?.length}章`)
          .fontSize(12)
          .fontColor("#6F6D70")
        Text(`${this.bookMessage?.isFinished ? "已" : "未"}完结`)
          .fontSize(12)
          .fontColor("#6F6D70")
      }
    }
    .width(80)
    .height(150)
    .justifyContent(FlexAlign.SpaceBetween)
  }
}