# circleIndicator4cj 特性文档

## 介绍

circleIndicator4cj 是一款 UI 组件库，为 Tabs/Swiper 容器提供了多种自定义风格的指示器。

## 1 banner 横幅指示器

### 1.1 BannerModel class API Description

```cangjie
public class BannerModel {
    /*
     * 指示器数据配置类初始化函数
     * 
     * 参数 swiperController - Swiper 控制器
     */
    public init(swiperController: ?SwiperController)

    /*
     * 设置指示器的高度，单位 vp
     * 
     * 参数 height - 指示器高度
     * 返回值 BannerModel - 指示器数据配置类
     */
    public func setHeight(height: Float64): BannerModel

    /*
     * 获取指示器的高度
     * 
     * 返回值 Float64 - 指示器的高度
     */
    public func getHeight(): Float64

    /*
     * 设置指示器的宽度
     * 
     * 参数 width - 指示器宽度
     * 返回值 BannerModel - 指示器数据配置类
     */
    public func setWidth(width: Float64): BannerModel

    /*
     * 获取指示器的宽度
     * 
     * 返回值 Float64 - 指示器的宽度
     */
    public func getWidth(): Float64

    /*
     * 设置指示器的背景颜色
     * 
     * 参数 backgroundColor - 指示器的背景颜色 
     * 返回值 BannerModel - 指示器数据配置类
     */
    public func setBackgroundColor(backgroundColor: Color): BannerModel 

    /*
     * 获取指示器的背景颜色
     * 
     * 返回值 Color - 指示器的背景颜色
     */
    public func getBackgroundColor(): Color

    /*
     * 获取指示器的控制器
     * 
     * 返回值 ?SwiperController - 指示器的控制器 SwiperController/Option<SwiperController>.None
     */
    public func getSwiperController(): ?SwiperController 

    /*
     * 设置页面触摸监听事件
     * 
     * 参数 onPageTouch - 页面触摸监听事件 
     * 返回值 BannerModel - 指示器数据配置类
     */
    public func setOnPageTouchListener(onPageTouch: (event: TouchEvent, currentIndex: Int32) -> Unit)： BannerModel

    /*
     * 触摸事件拦截
     * 
     * 参数 event -  触摸事件拦截事件
     * 参数 currentIndex -  当前页面索引
     */
    public func notifyTouch(event: TouchEvent, currentIndex: Int32)

    /*
     * 设置指示器的颜色
     * 
     * 参数 color - 指示器颜色
     * 返回值 BannerModel - 指示器数据配置类
     */
    public func setColor(color: Color): BannerModel

    /*
     * 获取指示器的颜色
     * 
     * 返回值 Color - 指示器的颜色
     */
    public func getColor(): Color

    /*
     * 开始自动播放
     * 
     * 返回值 Unit
     */
    public func startAutoPlay(): Unit

    /*
     * 停止自动播放
     * 
     * 返回值 Unit
     */
    public func stopAutoPlay(): Unit

    /*
     * 判断是否是自动播放
     * 
     * 返回值 Bool - 自动播放 true / 否则 false
     */
    public func isAutoPlay(): Bool

    /*
     * 设置自动播放时长
     * 
     * 参数 autoPlayTime - 自动播放时长
     * 返回值 BannerModel - 指示器数据配置类
     */
    public func setAutoPlayTime(autoPlayTime: Int64): BannerModel

    /*
     * 获取自动播放时长
     * 
     * 返回值 Int64 - 播放时长
     */
    public func getAutoPlayTime(): Int64

    /*
     * 设置是否隐藏
     * 
     * 参数 fades - 是 true/否则 false 
     * 返回值 BannerModel - 指示器数据配置类
     */
    public func setFades(fades: Bool): BannerModel

    /*
     * 判断是否隐藏
     * 
     * 返回值 Bool - 是 true/否则 false
     */
    public func isFades(): Bool

    /*
     * 设置隐藏的时长
     * 
     * 参数 fadeDelay - 隐藏的时长
     * 返回值 BannerModel - 指示器数据配置类
     */
    public func setFadeDelay(fadeDelay: Int64): BannerModel

    /*
     * 获取隐藏的时长
     * 
     * 返回值 Int64 - 时长
     */
    public func getFadeDelay(): Int64

    /*
     * 设置渐隐的时长
     * 
     * 参数 fadeLength - 渐隐的时长
     * 返回值 BannerModel - 指示器数据配置类
     */
    public func setFadeLength(fadeLength: Int64): BannerModel

    /*
     * 获取渐隐时长
     * 
     * 返回值 Int64 - 时长
     */
    public func getFadeLength(): Int64

    /*
     * 设置播放监听事件
     * 
     * 参数 callback - 播放监听事件 
     * 返回值 Unit
     */
    public func setNotifyPlayListener(callback: (status: Bool) -> Unit): Unit

    /*
     * 设置隐藏监听事件
     * 
     * 参数 callback - 隐藏监听事件
     * 返回值 Unit
     */
    public func setNotifyFadesListener(callback: (fades: Bool) -> Unit): Unit

}
```

### 1.2  BannerIndicator Component API Description

```cangjie
@Component
public class BannerIndicator {
    @Link
    var count: Int32  //指示器数量

    @State
    var model: BannerModel //指示器数据配置类
    
    @State
    var flingIndex: Int32  // 游标索引

}
```

### 1.3 示例

```cangjie
import ohos.state_macro_manage.Entry
import ohos.state_macro_manage.Component
import ohos.state_macro_manage.State
import ohos.state_macro_manage.r

@Entry
@Component
class BannerSampleAutoPlay {
    var swiperController: SwiperController = SwiperController()
    var model: BannerModel =  BannerModel(this.swiperController)
    @State
    var index: Int32 = 0
    @State
    var count: Int32 = 4
    protected override func aboutToAppear(): Unit {
        this.model.startAutoPlay()
        this.model.setAutoPlayTime(1000)
    }
    func build() {
    Flex(FlexParams (direction: FlexDirection.Column, alignItems: ItemAlign.Center, justifyContent: FlexAlign.Center) ) {
      Swiper(this.swiperController) {
        Image(@r(app.media.p1))
          .objectFit(ImageFit.Cover)
          .width(100.percent)
          .height(440.lpx)

        Image(@r(app.media.p2))
          .objectFit(ImageFit.Cover)
          .width(100.percent)
          .height(440.lpx)

        Image(@r(app.media.p3))
          .objectFit(ImageFit.Cover)
          .width(100.percent)
          .height(440.lpx)

        Image(@r(app.media.p4))
          .objectFit(ImageFit.Cover)
          .width(100.percent)
          .height(440.lpx)
      }
      .loop(true)
      .indicator(false)
      .onTouch({event: TouchEvent =>
        this.model.notifyTouch(event, this.index)
      })
      .onChange({index: Int32 =>
        this.index = index
      })

      BannerIndicator(count: this.count, flingIndex: this.index, model: this.model )
    }
    .width(100.percent)
    .height(100.percent)
    }
}
```

## 2  圆形指示器

### 2.1 CircleModel class API Description

```
public class CircleModel {

    /*
     * 设置控制器
     * 
     * 参数 controller - 控制器
     * 返回值 CircleModel - 指示器数据配置类
     */
    public func setController(controller: ?TabsController): CircleModel

    /*
     * 设置指示器的高度，单位 vp
     * 
     * 参数 height - 指示器高度
     * 返回值 CircleModel - 指示器数据配置类
     */
    public func setHeight(height: Float64): CircleModel

    /*
     * 获取指示器的高度
     * 
     * 返回值 Float64 - 指示器的高度
     */
    public func getHeight(): Float64

    /*
     * 设置指示器的宽度
     * 
     * 参数 width - 指示器宽度
     * 返回值 CircleModel - 指示器数据配置类
     */
    public func setWidth(width: Float64): CircleModel

    /*
     * 获取指示器的宽度
     * 
     * 返回值 Float64 - 指示器的宽度
     */
    public func getWidth(): Float64

    /*
     * 设置指示器的背景颜色
     * 
     * 参数 backgroundColor - 指示器的背景颜色 
     * 返回值 CircleModel - 指示器数据配置类
     */
    public func setBackgroundColor(backgroundColor: Color): CircleModel 

    /*
     * 获取指示器的背景颜色
     * 
     * 返回值 Color - 指示器的背景颜色
     */
    public func getBackgroundColor(): Color

    /*
     * 获取控制器
     * 
     * 返回值 TabsController - 控制器
     */
    public func getTabsController(): ?TabsController

    /*
     * 设置页面触摸监听事件
     * 
     * 参数 onPageTouch - 页面触摸监听事件 
     * 返回值 CircleModel - 指示器数据配置类
     */
    public func setOnPageTouchListener(onPageTouch: (event: TouchEvent, currentIndex: Int32) -> Unit)： CircleModel

    /*
     * 触摸事件拦截
     * 
     * 参数 event -  触摸事件拦截事件
     * 参数 currentIndex -  当前页面索引
     */
    public func notifyTouch(event: TouchEvent, currentIndex: Int32)

    /*
     * 设置页面切换监听事件
     * 
     * 参数 callback -  也每年切换监听事件
     * 返回值 CircleModel - 指示器数据配置类
     */
    public func setChangeListener(callback: (index: Int64) -> Unit): CircleModel

    /*
     * 获取页面切换监听事件
     * 
     * 返回值 Unit
     */
    public func getChangeListener(): ?(index: Int64) -> Unit

    /*
     * 设置指示器的颜色
     * 
     * 参数 fillColor -  指示器颜色
     * 返回值 CircleModel -  指示器数据配置类
     */
    public func setFillColor(fillColor: Color): CircleModel

    /*
     * 获取指示器的颜色
     * 
     * 返回值 Color - 指示器的颜色 
     */
    public func getFillColor(): Color

    /*
     * 设置指示器居中显示
     * 
     * 参数 centered -  true居中显示/false 不居中显示
     * 返回值 CircleModel -  指示器数据配置类
     */
    public func setCentered(centered: Bool): CircleModel 

    /*
     * 判断指示器是否居中显示
     *  
     * 返回值 Bool -  true/false
     */
    public func isCentered(): Bool

    /*
     * 设置指示器布局方向
     * 
     * 参数 orientation -  布局方向
     * 返回值 CircleModel -  指示器数据配置类
     */
    public func setOrientation(orientation: Orientation): CircleModel

    /*
     * 获取指示器布局方向
     * 
     * 返回值 Orientation - 布局方向
     */
    public func getOrientation(): Orientation

    /*
     * 设置未选中指示器的颜色
     * 
     * 参数 unselectedColor - 未选中指示器的颜色
     * 返回值 CircleModel -  指示器数据配置类
     */
    public func setUnselectedColor(unselectedColor: Color): CircleModel

    /*
     * 获取未选中指示器的颜色
     *  
     * 返回值 Color - 未选中指示器的颜色
     */
    public func getUnselectedColor(): Color

    /*
     * 设置圆角大小
     * 
     * 参数 radius -  圆角大小
     * 返回值 CircleModel -  指示器数据配置类
     */
    public func setRadius(radius: Float64): CircleModel
    /*
     * 获取圆角大小
     * 
     * 返回值 Float64 -  圆角大小
     */
    public func getRadius(): Float64
    /*
     * 设置指示器边框大小
     * 
     * 参数 strokeWidth - 边框大小
     * 返回值 CircleModel -  指示器数据配置类
     */
    public func setStrokeWidth(strokeWidth: Float64): CircleModel
    /*
     * 获取指示器边框大小
     * 
     * 返回值 Float64 - 边框大小 
     */
    public func getStrokeWidth(): Float64
    /*
     * 设置指示器边框颜色
     * 
     * 参数 strokeColor - 指示器边框颜色 
     * 返回值 CircleModel -  指示器数据配置类
     */
    public func setStrokeColor(strokeColor: Color): CircleModel
    /*
     * 获取指示器边框颜色
     *  
     * 返回值 Color -  边框颜色
     */
    public func getStrokeColor(): Color

    /*
     * 是否设置缩放
     * 
     * 参数 scale -  是否设置缩放
     * 返回值 CircleModel -  指示器数据配置类
     */
    public func setScale(scale: Bool): CircleModel
    /*
     * 判断是否缩放
     * 
     * 返回值 Bool - 是否缩放
     */
    public func isScale(): Bool

    /*
     * 设置指示器间隔
     * 
     * 参数 margin -  指示器间隔
     * 返回值 CircleModel -  指示器数据配置类
     */
    public func setMargin(margin: Float64): CircleModel
    /*
     * 获取指示器间隔
     *  
     * 返回值 Float64 -  指示器间隔
     */
    public func getMargin(): Float64 

}

指示器布局方向
public enum Orientation {
    | HORIZONTAL   //水平
    | VERTICAL    //垂直
}

```
### 2.2 CircleIndicator  Component API Description
```
@Component
public class CircleIndicator {
    @State
    var model: CircleModel //指示器数据配置类

    @Link 游标索引指示器选中项索引

    @Link
    var count: Int64  //指示器数量

}
```
### 2.3 示例
```
import ohos.state_macro_manage.Entry
import ohos.state_macro_manage.Component
import ohos.state_macro_manage.State
import ohos.state_macro_manage.r
import ohos.state_macro_manage.Builder
import ohos.hilog.Hilog

@Entry
@Component
public class CircleSampleChangDrawable {
    private let text: Array<String> = ["1", "2", "3", "4", "5"]
    private var controller: TabsController = TabsController()
    @State
    var model: CircleModel = CircleModel().setController(this.controller)
    @State
    var itemIndex: Int64 = 0
    @State
    var count: Int64 = 0

    @Builder
    func SquareText(index: Int64) {
        Flex(FlexParams(direction: FlexDirection.Column, alignItems: ItemAlign.Center, justifyContent: FlexAlign.Center)
        ) {
            Text(this.text[index]).fontSize(40).textAlign(TextAlign.Center)
        }.height(100.percent).width(100.percent).padding(15)
    }

    @Builder
    func TabContentSimple(index: Int64) {
        TabContent() {
            this.SquareText(index)
        }
    }

    protected override func aboutToAppear(): Unit {
        this.model.setUnselectedColor(Color(0xf5eff5)).setWidth(130.0) //总体宽度
            .setHeight(50.0) //总体高度
            .setRadius(10.0).setMargin(10.0)
            .setBackgroundGradient(true) //背景渐变
            .setScale(true) //放大缩小
            .setFillColor(Color(0xffffff))
            .setUnselectedColor(Color(0x555555))
            .setBackgroundColor(Color(0xffc0cb))
        this.count = this.text.size
    }

    func build() {
        Column() {
            Row() {
                Button("CHANGE DRAWABLE").shape(ShapeType.Normal).fontSize(15).width(130).height(50).backgroundColor(
                    Color(0x555555)).borderRadius(5).onClick(
                    {
                    evt => this.model.setFillColor(Color(0x555555)).setUnselectedColor(Color(0xffffff))
                })
                Button("TINT DRAWABLE").shape(ShapeType.Normal).fontSize(15).width(130).height(50).backgroundColor(
                    Color(0x555555)).borderRadius(5).margin(left: 80).onClick(
                    {
                    evt => this.model.setFillColor(Color(0xe538c9)).setUnselectedColor(Color(0x0055ff))
                })
            }

            Tabs(this.controller, Int32(this.itemIndex)) {
                this.TabContentSimple(0)
                this.TabContentSimple(1)
                this.TabContentSimple(2)
                this.TabContentSimple(3)
                this.TabContentSimple(4)
            }.width(100.percent).height(70.percent).onChange({
                index => this.itemIndex = Int64(index)
            }).onTouch({
                event: TouchEvent => this.model.notifyTouch(event, this.itemIndex)
            })

            CircleIndicator(itemIndex: this.itemIndex, model: this.model, count: this.count)
        }.width(100.percent).height(100.percent).backgroundColor(Color(0xffc0cb))
    }
}
```

## 3 长条指示器

### 3.1 LineModel class API Description
```
public class LineModel {

    /*
     * 设置控制器
     * 
     * 参数 tabsController - 控制器
     */
    public init(tabsController: ?TabsController)

    /*
     * 设置指示器的高度，单位 vp
     * 
     * 参数 height - 指示器高度
     * 返回值 LineModel - 指示器数据配置类
     */
    public func setHeight(height: Float64): LineModel

    /*
     * 获取指示器的高度
     * 
     * 返回值 Float64 - 指示器的高度
     */
    public func getHeight(): Float64

    /*
     * 设置指示器的宽度
     * 
     * 参数 width - 指示器宽度
     * 返回值 LineModel - 指示器数据配置类
     */
    public func setWidth(width: Float64): LineModel

    /*
     * 获取指示器的宽度
     * 
     * 返回值 Float64 - 指示器的宽度
     */
    public func getWidth(): Float64

    /*
     * 设置指示器的背景颜色
     * 
     * 参数 backgroundColor - 指示器的背景颜色 
     * 返回值 LineModel - 指示器数据配置类
     */
    public func setBackgroundColor(backgroundColor: Color): LineModel 

    /*
     * 获取指示器的背景颜色
     * 
     * 返回值 Color - 指示器的背景颜色
     */
    public func getBackgroundColor(): Color

    /*
     * 获取控制器
     * 
     * 返回值 TabsController - 控制器
     */
    public func getTabsController(): ?TabsController

    /*
     * 设置页面触摸监听事件
     * 
     * 参数 onPageTouch - 页面触摸监听事件 
     * 返回值 LineModel - 指示器数据配置类
     */
    public func setOnPageTouchListener(onPageTouch: (event: TouchEvent, currentIndex: Int32) -> Unit)： LineModel

    /*
     * 触摸事件拦截
     * 
     * 参数 event -  触摸事件拦截事件
     * 参数 currentIndex -  当前页面索引
     */
    public func notifyTouch(event: TouchEvent, currentIndex: Int32)

    /*
     * 设置页面切换监听事件
     * 
     * 参数 callback -  也每年切换监听事件
     * 返回值 LineModel - 指示器数据配置类
     */
    public func setChangeListener(callback: (index: Int64) -> Unit): LineModel

    /*
     * 获取页面切换监听事件
     * 
     * 返回值 Unit
     */
    public func getChangeListener(): ?(index: Int64) -> Unit

    /*
     * 设置指示器选中项颜色
     * 
     * 参数 color - 指示器选中项颜色
     * 返回值 LineModel - 指示器数据配置类   
     */   
    public func setSelectedColor(color: Color): LineModel
    /*
     * 获取指示器选中项颜色
     * 
     * 返回值  Color -  指示器选中项颜色 
     */ 
    public func getSelectedColor(): Color 
    /*
     * 设置指示器未选中项颜色
     * 
     * 参数 color - 指示器未选中项颜色
     * 返回值 LineModel - 指示器数据配置类  
     */ 
    public func setUnselectedColor(color: Color): LineModel
    /*
     * 获取指示器未选中项颜色
     * 
     * 返回值 Color - 未选中项颜色
     */ 
    public func getUnselectedColor(): Color
    /*
     * 设置指示器间隔
     * 
     * 参数 margin - 指示器间隔
     * 返回值 LineModel - 指示器数据配置类  
     */ 
    public func setMargin(margin: Float64): LineModel
    /*
     * 获取指示器间隔
     * 
     * 返回值 Float64 - 指示器间隔  
     */ 
    public func getMargin(): Float64
    /*
     * 设置指示器是否居中显示
     * 
     * 参数 centered - 是否居中显示
     * 返回值 LineModel - 指示器数据配置类 
     */ 
    public func setCentered(centered: Bool): LineModel
    /*
     * 判断指示器是否居中显示
     * 
     * 返回值 Bool - 是否居中显示  
     */ 
    public func isCentered(): Bool 
    /*
     * 设置指示器宽度
     * 
     * 参数 lineWidth - 指示器宽度
     * 返回值 LineModel - 指示器数据配置类 
     */ 
    public func setLineWidth(lineWidth: Float64): LineModel
    /*
     * 获取指示器宽度
     * 
     * 返回值 Float64 - 指示器宽度  
     */ 
    public func getLineWidth(): Float64
    /*
     * 设置指示器边框大小
     * 
     * 参数 lineHeight - 指示器边框大小
     * 返回值 LineModel - 指示器数据配置类 
     */ 
    public func setStrokeWidth(lineHeight: Float64): LineModel
    /*
     * 获取指示器边框大小
     * 
     * 返回值 Float64 - 指示器边框大小  
     */ 
    public func getStrokeWidth(): Float64 
    /*
     * 设置动画
     * 
     * 参数 animation - true：设置动画、false：不设置动画
     * 返回值 LineModel - 指示器数据配置类
     */ 
    public func setAnimation(animation: Bool): LineModel
    /*
     * 判断是否有动画
     * 
     * 返回值 Bool - 是否有动画 
     */ 
    public func isAnimation(): Bool
}
```
### 3.2 LineIndicator  Component API Description
```
@Component
public class LineIndicator {
    @State
    var model: LineModel // 指示器数据配置类

    @State
    var count: Int32  //指示器数量

    @Link
    var itemIndex: Int32  //游标索引
}
```
### 3.3 示例
```
import ohos.state_macro_manage.Entry
import ohos.state_macro_manage.Component
import ohos.state_macro_manage.State
import ohos.state_macro_manage.r

@Entry
@Component
class LineIndicatorDefault {
  private var controller: TabsController =  TabsController()
  @State var model: LineModel = LineModel(this.controller)
  @State var index: Int32 = 0

  protected override func aboutToAppear(): Unit {
        this.model.setHeight(40.0)
        this.model.setAnimation(false)
  }

  func build() {
    Column() {
      Tabs(this.controller, this.index) {
        TabContent() {
          Image(@r(app.media.p1))
        }

        TabContent() {
          Image(@r(app.media.p2))
        }

        TabContent() {
          Image(@r(app.media.p3))
        }

        TabContent() {
          Image(@r(app.media.p4))
        }

      }
      .width(100.percent)
      .height(95.percent)
      .onChange({index: Int32 =>
        this.index = index
      })
      .barWidth(0)
      .barHeight(0)
      .onTouch({event: TouchEvent =>
        this.model.notifyTouch(event, this.index)
      })

      LineIndicator( itemIndex: this.index, model: this.model, count: 4 )

    }
    .width(100.percent)
    .height(100.percent)
  }
}
```

## 4 图标指示器

### 4.1 IconModel class API Description
```
public class IconModel {
    
    /*
     * 设置控制器
     * 
     * 参数 controller - 控制器
     * 返回值 IconModel - 指示器数据配置类
     */
    public func setController(tabsController: ?TabsController): IconModel

    /*
     * 设置指示器的高度，单位 vp
     * 
     * 参数 height - 指示器高度
     * 返回值 IconModel - 指示器数据配置类
     */
    public func setHeight(height: Float64): IconModel

    /*
     * 获取指示器的高度
     * 
     * 返回值 Float64 - 指示器的高度
     */
    public func getHeight(): Float64

    /*
     * 设置指示器的宽度
     * 
     * 参数 width - 指示器宽度
     * 返回值 IconModel - 指示器数据配置类
     */
    public func setWidth(width: Float64): IconModel

    /*
     * 获取指示器的宽度
     * 
     * 返回值 Float64 - 指示器的宽度
     */
    public func getWidth(): Float64

    /*
     * 设置指示器的背景颜色
     * 
     * 参数 backgroundColor - 指示器的背景颜色 
     * 返回值 IconModel - 指示器数据配置类
     */
    public func setBackgroundColor(backgroundColor: Color): IconModel 

    /*
     * 获取指示器的背景颜色
     * 
     * 返回值 Color - 指示器的背景颜色
     */
    public func getBackgroundColor(): Color

    /*
     * 获取控制器
     * 
     * 返回值 TabsController - 控制器
     */
    public func getTabsController(): ?TabsController

    /*
     * 设置页面触摸监听事件
     * 
     * 参数 onPageTouch - 页面触摸监听事件 
     * 返回值 IconModel - 指示器数据配置类
     */
    public func setOnPageTouchListener(onPageTouch: (event: TouchEvent, currentIndex: Int32) -> Unit)： IconModel

    /*
     * 触摸事件拦截
     * 
     * 参数 event -  触摸事件拦截事件
     * 参数 currentIndex -  当前页面索引
     */
    public func notifyTouch(event: TouchEvent, currentIndex: Int32)

    /*
     * 设置页面切换监听事件
     * 
     * 参数 callback -  也每年切换监听事件
     * 返回值 IconModel - 指示器数据配置类
     */
    public func setChangeListener(callback: (index: Int64) -> Unit): IconModel

    /*
     * 获取页面切换监听事件
     * 
     * 返回值 Unit
     */
    public func getChangeListener(): ?(index: Int64) -> Unit

    /*
     * 设置图标尺寸
     * 
     * 参数 size -  图标尺寸
     * 返回值 IconModel - 指示器数据配置类
     */
    public func setSize(size: Float64): IconModel

    /*
     * 获取图标尺寸
     * 
     * 返回值 Float64 - 图标尺寸
     */
    public func getSize(): Float64

    /*
     * 设置指示器间隔
     * 
     * 参数 margin -  指示器间隔
     * 返回值 IconModel - 指示器数据配置类
     */
    public func setMargin(margin: Float64): IconModel

    /* 
     * 指示器间隔
     * 
     * 返回值 Float64 - 指示器间隔
     */
    public func getMargin(): Float64 
}

@Observed
public class IconItem {
    @Publish
    public var normal: ?CJResource   //未选中图标
    @Publish
    public var selected: ?CJResource  //选中图标
    @Publish
    public var index: Int64  //索引
}

```
### 4.2 IconIndicator  Component API Description
```
public class IconIndicator {
    @State
    var model: IconModel  // 指示器数据配置类

    @Link
    var itemIndex: Int64  // 游标索引

    @State
    var iconItems: ObservedArray<IconItem>  // 图标数组
}
```
### 4.3 示例
```
import ohos.state_macro_manage.Entry
import ohos.state_macro_manage.Component
import ohos.state_macro_manage.State
import ohos.state_macro_manage.r
import ohos.state_macro_manage.Builder
@Entry
@Component
public class IconsSampleDefault {
  private var iconItems: ObservedArray<IconItem> = ObservedArray([IconItem(
                                          normal: @r(app.media.alarms_normal),
                                          selected: @r(app.media.alarms_selected),
                                          index: 0
                                        ), IconItem(
                                          normal: @r(app.media.calendar_normal),
                                          selected: @r(app.media.calendar_selected),
                                           index: 1
                                        ), IconItem(
                                          normal: @r(app.media.camera_normal),
                                          selected: @r(app.media.camera_selected),
                                           index: 2
                                        ), IconItem(
                                          normal: @r(app.media.location_normal),
                                          selected: @r(app.media.location_selected),
                                           index: 3
                                        )])
  private var initData: Array<String> = ["This ", "Is", "A", "Test"]
  private var controller: TabsController = TabsController()
  @State var model: IconModel = IconModel().setController(this.controller)
  @State var index: Int64 = 0

  @Builder func SquareText(index: Int64) {
    Flex(FlexParams( direction: FlexDirection.Column, alignItems: ItemAlign.Center, justifyContent: FlexAlign.Center )) {
      Text(this.initData[index]).fontSize(40).textAlign(TextAlign.Center)
    }.height(100.percent).width(100.percent)
    .padding(15)
  }

  protected override func aboutToAppear():Unit {
    this.model
      .setBackgroundColor(Color(0xeeeeee))
  }

  func build() {
    Column() {
      Tabs(this.controller, Int32(this.index)) {
        TabContent() {
          this.SquareText(0)
        }

        TabContent() {
          this.SquareText(1)
        }

        TabContent() {
          this.SquareText(2)
        }

        TabContent() {
          this.SquareText(3)
        }
      }
      .height(80.percent)
      .onChange({index =>
        this.index = Int64(index)
      })
      .onTouch({event: TouchEvent =>
        this.model.notifyTouch(event, this.index)
      })

      IconIndicator( iconItems: this.iconItems, itemIndex: this.index, model: this.model )
    }
    .width(100.percent)
    .height(100.percent)
  }
}
```

## 5 携带中央视图的 Tabs 指示器

### 5.1 BottomTabsModel class API Description
```
public class BottomTabsModel {
    
    /*
     * 设置控制器
     * 
     * 参数 tabsController - 控制器
     * 返回值 CircleModel - 指示器数据配置类
     */
    public init(tabsController: ?TabsController)

    /*
     * 设置指示器的高度，单位 vp
     * 
     * 参数 height - 指示器高度
     * 返回值 BottomTabsModel - 指示器数据配置类
     */
    public func setHeight(height: Float64): BottomTabsModel

    /*
     * 获取指示器的高度
     * 
     * 返回值 Float64 - 指示器的高度
     */
    public func getHeight(): Float64

    /*
     * 设置指示器的宽度
     * 
     * 参数 width - 指示器宽度
     * 返回值 BannerModel - 指示器数据配置类
     */
    public func setWidth(width: Float64): CircleModel

    /*
     * 获取指示器的宽度
     * 
     * 返回值 Float64 - 指示器的宽度
     */
    public func getWidth(): Float64

    /*
     * 设置指示器的背景颜色
     * 
     * 参数 backgroundColor - 指示器的背景颜色 
     * 返回值 BottomTabsModel - 指示器数据配置类
     */
    public func setBackgroundColor(backgroundColor: Color): BottomTabsModel 

    /*
     * 获取指示器的背景颜色
     * 
     * 返回值 Color - 指示器的背景颜色
     */
    public func getBackgroundColor(): Color

    /*
     * 获取控制器
     * 
     * 返回值 TabsController - 控制器
     */
    public func getTabsController(): ?TabsController

    /*
     * 设置页面触摸监听事件
     * 
     * 参数 onPageTouch - 页面触摸监听事件 
     * 返回值 BottomTabsModel - 指示器数据配置类
     */
    public func setOnPageTouchListener(onPageTouch: (event: TouchEvent, currentIndex: Int32) -> Unit)： BottomTabsModel

    /*
     * 触摸事件拦截
     * 
     * 参数 event -  触摸事件拦截事件
     * 参数 currentIndex -  当前页面索引
     */
    public func notifyTouch(event: TouchEvent, currentIndex: Int32)

    /*
     * 设置页面切换监听事件
     * 
     * 参数 callback -  也每年切换监听事件
     * 返回值 BottomTabsModel - 指示器数据配置类
     */
    public func setChangeListener(callback: (index: Int64) -> Unit): BottomTabsModel

    /*
     * 获取页面切换监听事件
     * 
     * 返回值 Unit
     */
    public func getChangeListener(): ?(index: Int64) -> Unit

    /*
     * 设置点击监听事件
     * 
     * 参数 clickCallback -  点击监听事件
     * 返回值 BottomTabsModel - 指示器数据配置类
     */    
    public func setClickListener(clickCallback: (index: Int64) -> Unit): BottomTabsModel
    /*
     * 获取点击监听事件
     *  
     * 返回值 (index: Int64) -> Unit - 点击监听事件
     */
    public func getClickListener(): (index: Int64) -> Unit
    /*
     * 设置中心图片
     * 
     * 参数 url -  中心图片地址
     * 参数 width - 图片宽
     * 参数 height - 图片高
     * 返回值  BottomTabsModel - 指示器数据配置类
     */
    public func setCenterImage(url: CJResource, width: Float64, height: Float64): BottomTabsModel
    /*
     * 获取中心图片
     *  
     * 返回值 ?CJResource  - 中心图片
     */
    public func getCenterImage(): ?CJResource 
    /*
     * 获取中心视图宽
     *  
     * 返回值 Float64 - 中心视图宽
     */
    public func getCenterViewWidth(): Float64
    /*
     * 获取中心视图高
     *  
     * 返回值 Float64 - 中心视图高
     */
    public func getCenterViewHeight(): Float64 
    /*
     * 移除中心图片
     *  
     * 返回值 BottomTabsModel - 指示器数据配置类
     */
    public func removeCenterImage(): BottomTabsModel 
    /*
     * 设置中心图片点击监听事件
     * 
     * 参数 listener: () -> Unit -  点击监听事件
     * 返回值 BottomTabsModel - 指示器数据配置类
     */
    public func setCenterClickListener(listener: () -> Unit): BottomTabsModel
    /*
     * 获取中心图片点击监听事件
     *  
     * 返回值 () -> Unit - 点击监听事件
     */
    public func getCenterClickListener(): () -> Unit
    /*
     * 设置选择项文本颜色
     * 
     * 参数 color -  文本颜色
     * 返回值 BottomTabsModel - 指示器数据配置类
     */
    public func setSelectedTextColor(color: Color): BottomTabsModel
    /*
     * 获取选择项文本颜色
     *  
     * 返回值 Color - 颜色
     */
    public func getSelectedTextColor(): Color
    /*
     * 设置未选择项文本颜色
     * 
     * 参数 color -  未选择项文本颜色
     * 返回值 BottomTabsModel - 指示器数据配置类
     */
    public func setUnselectedTextColor(color: Color): BottomTabsModel
    /*
     * 获取未选择项文本颜色
     *  
     * 返回值 Color - 颜色
     */
    public func getUnselectedTextColor(): Color
    /*
     * 设置选择项文本字体大小
     * 
     * 参数 size -  文本字体大小
     * 返回值 BottomTabsModel - 指示器数据配置类
     */
    public func setSelectedTextSize(size: Float64): BottomTabsModel
    /*
     * 获取选择项文本字体大小
     *  
     * 返回值 Float64 - 文本字体大小
     */    
    public func getSelectedTextSize(): Float64
    /*
     * 设置未选择项文本字体大小
     * 
     * 参数 size -  文本字体大小
     * 返回值 BottomTabsModel - 指示器数据配置类
     */
    public func setUnselectedTextSize(size: Float64): BottomTabsModel
    /*
     * 获取选择项文本字体大小
     *  
     * 返回值 Float64 - 文本字体大小
     */
    public func getUnselectedTextSize(): Float64
    /*
     * 设置图标是否缩放
     * 
     * 参数 scale - 是否缩放 
     * 返回值 BottomTabsModel - 指示器数据配置类
     */
    public func setIconsScale(scale: Bool): BottomTabsModel
    /*
     * 判断图标是否缩放
     *  
     * 返回值 Bool - 是否缩放
     */
    public func isIconsScale(): Bool
    /*
     * 设置选择项图标大小
     * 
     * 参数 size -  图标大小
     * 返回值 BottomTabsModel - 指示器数据配置类 
     */
    public func setSelectedIconSize(size: Float64): BottomTabsModel 
    /*
     * 获取选择项图标大小
     *  
     * 返回值 Float64 - 图标大小
     */
    public func getSelectedIconSize(): Float64 
    /*
     * 设置未选择项图标大小
     * 
     * 参数 size - 未选择项图标大小 
     * 返回值 BottomTabsModel - 指示器数据配置类
     */
    public func setUnselectedIconSize(size: Float64): BottomTabsModel
    /*
     * 获取未选择项图标大小
     *  
     * 返回值 Float64 - 未选择项图标大小
     */
    public func getUnselectedIconSize(): Float64
}

public class TabIcon {
    /*
     * 图标设置初始化
     *  
     * 参数 text - 图标文本，默认空字符串
     * 参数 selectIcon - 选中项图标
     * 参数 normalIcon - 未选中项图标
     */
    public init(text!: String, selectIcon!: CJResource, normalIcon!: CJResource)
}

```
### 5.2 BottomTabsIndicator  Component API Description
```
@Component
public class BottomTabsIndicator {
    @State
    var model: BottomTabsModel // 指示器数据配置类
    @Link
    var itemIndex: Int64  // 游标索引
    @State
    var titles: Array<TabIcon>   // 图标数组
}
```
### 5.3 示例
```

import ohos.state_macro_manage.Entry
import ohos.state_macro_manage.Component
import ohos.state_macro_manage.State
import ohos.state_macro_manage.r
import ohos.hilog.Hilog

@Entry
@Component
class BottomTabIndicatorCenterView {
    private var controller: TabsController = TabsController()
    @State var model: BottomTabsModel = BottomTabsModel(this.controller)
    @State var index: Int64 = 0
    private var data: Array<TabIcon> = []

    protected override func aboutToAppear(): Unit {
        var colorG: ColorGradient = ColorGradient(Color.RED,Color.GREEN,100)

        let data1: TabIcon = TabIcon(
            text: '主页',
            selectIcon: @r(app.media.tabbar_home_selected),
            normalIcon: @r(app.media.tabbar_home)
          )

        let data2: TabIcon = TabIcon(
            text: '消息',
            selectIcon: @r(app.media.tabbar_message_center_selected),
            normalIcon: @r(app.media.tabbar_message_center)
          )
        let data3: TabIcon = TabIcon(
            text: '发现',
            selectIcon: @r(app.media.tabbar_discover_selected),
            normalIcon: @r(app.media.tabbar_discover)
          )
        let data4: TabIcon = TabIcon(
            text: '我',
            selectIcon: @r(app.media.tabbar_profile_selected),
            normalIcon: @r(app.media.tabbar_profile)
          )
        this.data = [data1, data2, data3, data4]

        this.model
          .setChangeListener({index: Int64 =>
            Hilog.error(0,"","改变了--- ${index}")
          })
          .setClickListener({index: Int64 =>
            Hilog.error(0,"","点击了--- ${index}")
          })
          .setCenterClickListener({ =>
            Hilog.error(0,"","点击了中间的图片");
          })
          .setCenterImage(@r(app.media.add), 50.0, 50.0)
          .setIconsScale(false)
          .setHeight(75.0)
    }

    func build() {
        Column() {
            Tabs(this.controller, Int32(this.index)) {
            TabContent() {
                Image(@r(app.media.p1))
            }

            TabContent() {
                Image(@r(app.media.p2))
            }

            TabContent() {
                Image(@r(app.media.p3))
            }

            TabContent() {
                Image(@r(app.media.p4))
            }

            }
            .width(100.percent)
            .height(90.percent)
            .onChange({index=>
                this.index = Int64(index)
            })
            .barWidth(0)
            .barHeight(0)
            .onTouch({event: TouchEvent =>
                this.model.notifyTouch(event, Int64(this.index))
            })

            BottomTabsIndicator( itemIndex: this.index, model: this.model, titles: this.data )

        }
        .width(100.percent)
        .height(100.percent)
    }
}
```

## 6 固定位置 Tabs 指示器

### 6.1 FixTabsModel class API Description
```

public class FixTabsModel {
    
    /*
     * 设置控制器
     * 
     * 参数 controller - 控制器
     * 返回值 FixTabsModel - 指示器数据配置类
     */
    public func setController(controller: TabsController): FixTabsModel 

    /*
     * 设置指示器的高度，单位 vp
     * 
     * 参数 height - 指示器高度
     * 返回值 FixTabsModel - 指示器数据配置类
     */
    public func setHeight(height: Float64): FixTabsModel

    /*
     * 获取指示器的高度
     * 
     * 返回值 Float64 - 指示器的高度
     */
    public func getHeight(): Float64

    /*
     * 设置指示器的宽度
     * 
     * 参数 width - 指示器宽度
     * 返回值 FixTabsModel - 指示器数据配置类
     */
    public func setWidth(width: Float64): FixTabsModel

    /*
     * 获取指示器的宽度
     * 
     * 返回值 Float64 - 指示器的宽度
     */
    public func getWidth(): Float64

    /*
     * 设置指示器的背景颜色
     * 
     * 参数 backgroundColor - 指示器的背景颜色 
     * 返回值 FixTabsModel - 指示器数据配置类
     */
    public func setBackgroundColor(backgroundColor: Color): FixTabsModel 

    /*
     * 获取指示器的背景颜色
     * 
     * 返回值 Color - 指示器的背景颜色
     */
    public func getBackgroundColor(): Color

    /*
     * 获取控制器
     * 
     * 返回值 TabsController - 控制器
     */
    public func getTabsController(): ?TabsController

    /*
     * 设置页面触摸监听事件
     * 
     * 参数 onPageTouch - 页面触摸监听事件 
     * 返回值 BannerModel - 指示器数据配置类
     */
    public func setOnPageTouchListener(onPageTouch: (event: TouchEvent, currentIndex: Int32) -> Unit)： BannerModel

    /*
     * 触摸事件拦截
     * 
     * 参数 event -  触摸事件拦截事件
     * 参数 currentIndex -  当前页面索引
     */
    public func notifyTouch(event: TouchEvent, currentIndex: Int32)

    /*
     * 设置页面切换监听事件
     * 
     * 参数 callback -  也每年切换监听事件
     * 返回值 FixTabsModel - 指示器数据配置类
     */
    public func setChangeListener(callback: (index: Int64) -> Unit): FixTabsModel

    /*
     * 获取页面切换监听事件
     * 
     * 返回值 Unit
     */
    public func getChangeListener(): ?(index: Int64) -> Unit

    /*
     * 设置文本背景高度
     * 
     * 参数 bgHeightPercent -  文本背景高度，百分比
     * 返回值 FixTabsModel - 指示器数据配置类
     */
    public func setBgHeightPercent(bgHeightPercent: Length): FixTabsModel
    /*
     * 获取文本背景高度
     *  
     * 返回值 Length - 文本背景高度，百分比
     */	 
    public func getBgHeightPercent(): Length
    /*
     * 设置文本选择项颜色
     * 
     * 参数 color - 文本选择项颜色
     * 返回值 FixTabsModel - 指示器数据配置类
     */
    public func setSelectedTextColor(color: Color): FixTabsModel
    /*
     * 获取文本选择项颜色
     *  
     * 返回值 Color - 文本选择项颜色
     */	 
    public func getSelectedTextColor(): Color
    /*
     * 设置未选择项文本颜色
     * 
     * 参数 color -  未选择项文本颜色
     * 返回值 FixTabsModel - 指示器数据配置类 
     */
    public func setUnselectedTextColor(color: Color): FixTabsModel 
    /*
     * 获取文本未选择项颜色
     *  
     * 返回值 Color - 未选择项颜色
     */	 
    public func getUnselectedTextColor(): Color
    /*
     * 设置选择项文本字体大小
     * 
     * 参数 size - 文本字体大小
     * 返回值 FixTabsModel - 指示器数据配置类
     */
    public func setSelectedTextSize(size: Float64): FixTabsModel
    /*
     * 获取选择项文本字体大小
     *  
     * 返回值 Float64 - 文本字体大小
     */	 
    public func getSelectedTextSize(): Float64
    /*
     * 设置未选择项文本字体大小
     * 
     * 参数 size -  文本字体大小
     * 返回值 FixTabsModel - 指示器数据配置类 
     */
    public func setUnselectedTextSize(size: Float64): FixTabsModel
    /*
     * 获取未选择项文本字体大小
     *  
     * 返回值 Float64 - 文本字体大小
     */	 
    public func getUnselectedTextSize(): Float64
    /*
     * 设置文本高度
     * 
     * 参数 lineHeight -  文本高度
     * 返回值 FixTabsModel - 指示器数据配置类 
     */
    public func setLineHeight(lineHeight: Float64): FixTabsModel
    /*
     * 获取文本高度
     *  
     * 返回值 Float64 - 文本高度
     */	 
    public func getLineHeight(): Float64
    /*
     * 设置文本背景颜色
     * 
     * 参数 lineColor -  文本背景颜色
     * 返回值 FixTabsModel - 指示器数据配置类
     */
    public func setLineColor(lineColor: Color): FixTabsModel 
    /*
     * 获取文本背景颜色
     *  
     * 返回值 Color - 文本背景颜色
     */	 
    public func getLineColor(): Color 
    /*
     * 是否设置动画
     * 
     * 参数 amin -  是：设置动画，否：不设置
     * 返回值 FixTabsModel - 指示器数据配置类 
     */
    public func setAnimation(amin: Bool): FixTabsModel 
    /*
     * 判断是否设置动画
     * 
     * 返回值 Bool - 是否设置动画 
     */
    public func isAnimation(): Bool
    /*
     * 设置游标位置
     * 
     * 参数 cursorType -  游标位置配置类
     * 返回值 FixTabsModel - 指示器数据配置类 
     */     
    public func setCursorType(cursorType: CursorType): FixTabsModel
    /*
     * 获取游标位置
     *  
     * 返回值 CursorType - 游标位置配置类
     */	 
    public func getCursorType(): CursorType
    /*
     * 设置游标颜色
     * 
     * 参数  color -  游标颜色
     * 返回值 FixTabsModel - 指示器数据配置类
     */
    public func setCursorColor(color: Color): FixTabsModel
    /*
     * 获取游标颜色
     *  
     * 返回值 Color - 游标颜色
     */	 
    public func getCursorColor(): Color
    /*
     * 设置游标图片
     * 
     * 参数 url - 游标图片
     * 返回值 FixTabsModel - 指示器数据配置类 
     */
    public func setCursorImage(url: CJResource): FixTabsModel
    /*
     * 获取游标图片
     *  
     * 返回值 CJResource - 游标图片
     */	 
    public func getCursorImage(): ?CJResource
    /*
     * 设置游标圆角大小
     * 
     * 参数 radius -  游标圆角大小
     * 返回值 FixTabsModel - 指示器数据配置类 
     */
    public func setCursorRadius(radius: Float64): FixTabsModel
    /*
     * 获取游标圆角大小
     *  
     * 返回值 Float64 - 游标圆角大小
     */	 
    public func getCursorRadius(): Float64
    /*
     * 设置游标文本
     * 
     * 参数 text -  游标文本
     * 返回值 FixTabsModel - 指示器数据配置类
     *
    public func setCursorText(text: String): FixTabsModel
    /*
     * 获取游标文本
     *  
     * 返回值 String - 游标文本
     */	 
    public func getCursorText(): String
    /*
     * 设置点击监听事件
     * 
     * 参数 listener -  点击监听事件
     * 返回值 FixTabsModel - 指示器数据配置类
     */
    public func setClickListener(listener: (num: Int64) -> Unit): FixTabsModel
    /*
     * 获取点击监听事件
     *  
     * 返回值  (num: Int64) -> Unit  - 点击监听事件
     */	 
    public func getClickListener(): (num: Int64) -> Unit 
}

//游标位置
public enum CursorType {
    | Overline   //上边
    | Underline  //下边
    | Block      //块状
}

```
### 6.2 FixTabsIndicator  Component API Description
```
@Component
public class FixTabsIndicator {
    @State
    var model: FixTabsModel //指示器数据配置类

    @Link
    var itemIndex: Int64   //游标索引
   
    @State
    var titles: Array<String>  //指示器文本

}
```
### 6.3 示例
```

import ohos.state_macro_manage.Entry
import ohos.state_macro_manage.Component
import ohos.state_macro_manage.State
import ohos.state_macro_manage.r
import ohos.state_macro_manage.Builder

@Entry
@Component
public class FixTabsIndicatorDefault {
  private var controller: TabsController = TabsController()
  @State var model: FixTabsModel = FixTabsModel().setController(this.controller)
  @State var index: Int64 = 0

  protected override func aboutToAppear(): Unit {
    this.model
      .setCursorType(CursorType.Underline)
      .setChangeListener({index: Int64 =>
        Hilog.error(0,"","改变了 - ${index}")
      })
      .setClickListener({index: Int64 =>
        Hilog.error(0,"","改变了 - ${index}")
      })
  }

  func build() {
    Column() {
      FixTabsIndicator( itemIndex: this.index, model: this.model, titles: ['主页0', '主页1', '主页2', '主页3'] )

      Tabs(this.controller, Int32(this.index) ) {
        TabContent() {
          Image(@r(app.media.p1))
        }

        TabContent() {
          Image(@r(app.media.p2))
        }

        TabContent() {
          Image(@r(app.media.p3))
        }

        TabContent() {
          Image(@r(app.media.p4))
        }

      }
      .width(100.percent)
      .height(100.percent)
      .onChange({index=>
        this.index = Int64(index)
      })
      .barWidth(0)
      .barHeight(0)
      .onTouch({event: TouchEvent =>
        this.model.notifyTouch(event, this.index)
      })
    }
    .width(100.percent)
    .height(100.percent)
  }
}
```

## 7 固定位置 Tabs 指示器（胶囊风格）

### 7.1 CapsuleFixTabsModel class API Description
```
public class CapsuleFixTabsModel {
    
    /*
     * 设置控制器
     * 
     * 参数 controller - 控制器
     * 返回值 CircleModel - 指示器数据配置类
     */
    public func setController(controller: ?TabsController): CapsuleFixTabsModel

        /*
     * 设置指示器的高度，单位 vp
     * 
     * 参数 height - 指示器高度
     * 返回值 CapsuleFixTabsModel - 指示器数据配置类
     */
    public func setHeight(height: Float64): CapsuleFixTabsModel

    /*
     * 获取指示器的高度
     * 
     * 返回值 Float64 - 指示器的高度
     */
    public func getHeight(): Float64

    /*
     * 设置指示器的宽度
     * 
     * 参数 width - 指示器宽度
     * 返回值 CapsuleFixTabsModel - 指示器数据配置类
     */
    public func setWidth(width: Float64): CapsuleFixTabsModel

    /*
     * 获取指示器的宽度
     * 
     * 返回值 Float64 - 指示器的宽度
     */
    public func getWidth(): Float64

    /*
     * 设置指示器的背景颜色
     * 
     * 参数 backgroundColor - 指示器的背景颜色 
     * 返回值 CapsuleFixTabsModel - 指示器数据配置类
     */
    public func setBackgroundColor(backgroundColor: Color): CapsuleFixTabsModel 

    /*
     * 获取指示器的背景颜色
     * 
     * 返回值 Color - 指示器的背景颜色
     */
    public func getBackgroundColor(): Color

    /*
     * 获取控制器
     * 
     * 返回值 TabsController - 控制器
     */
    public func getTabsController(): ?TabsController

    /*
     * 设置页面触摸监听事件
     * 
     * 参数 onPageTouch - 页面触摸监听事件 
     * 返回值 CapsuleFixTabsModel - 指示器数据配置类
     */
    public func setOnPageTouchListener(onPageTouch: (event: TouchEvent, currentIndex: Int32) -> Unit)： CapsuleFixTabsModel

    /*
     * 触摸事件拦截
     * 
     * 参数 event -  触摸事件拦截事件
     * 参数 currentIndex -  当前页面索引
     */
    public func notifyTouch(event: TouchEvent, currentIndex: Int32)

    /*
     * 设置页面切换监听事件
     * 
     * 参数 callback -  也每年切换监听事件
     * 返回值 CapsuleFixTabsModel - 指示器数据配置类
     */
    public func setChangeListener(callback: (index: Int64) -> Unit): CapsuleFixTabsModel

    /*
     * 获取页面切换监听事件
     * 
     * 返回值 Unit
     */
    public func getChangeListener(): ?(index: Int64) -> Unit
    /*
     * 设置点击监听事件
     * 
     * 参数 clickCallback -  点击监听事件
     * 返回值 CapsuleFixTabsModel - 指示器数据配置类
     */
    public func setClickListener(clickCallback: (index: Int64) -> Unit): CapsuleFixTabsModel
    /*
     * 获取点击监听事件
     *  
     * 返回值 (index: Int64) -> Unit - 点击监听事件
     */	
    public func getClickListener(): (index: Int64) -> Unit
    /*
     * 设置选中文本颜色
     * 
     * 参数 color -  选中文本颜色
     * 返回值 CapsuleFixTabsModel - 指示器数据配置类
     */
    public func setSelectedTextColor(color: Color): CapsuleFixTabsModel
    /*
     * 获取选中文本颜色
     *  
     * 返回值 Color - 选中文本颜色
     */	
    public func getSelectedTextColor(): Color
    /*
     * 设置未选中文本颜色
     * 
     * 参数 color -  未选中文本颜色
     * 返回值  CapsuleFixTabsModel - 指示器数据配置类
     */
    public func setUnselectedTextColor(color: Color): CapsuleFixTabsModel
    /*
     * 获取未选择文本颜色
     *  
     * 返回值  Color - 未选择文本颜色
     */	
    public func getUnselectedTextColor(): Color
    /*
     * 设置胶囊颜色
     * 
     * 参数 fillColor - 胶囊颜色 
     * 返回值 CapsuleFixTabsModel - 指示器数据配置类 
     */
    public func setFillColor(fillColor: Color): CapsuleFixTabsModel
    /*
     * 获取胶囊颜色
     *  
     * 返回值 Color - 胶囊颜色
     */	
    public func getFillColor(): Color
    /*
     * 设置胶囊边框
     * 
     * 参数  borderWidth - 胶囊边框
     * 返回值 CapsuleFixTabsModel - 指示器数据配置类 
     */
    public func setBorderWidth(borderWidth: Float64): CapsuleFixTabsModel 
    /*
     * 获取胶囊边框
     *  
     * 返回值 Float64 - 胶囊边框
     */	
    public func getBorderWidth(): Float64
    /*
     * 设置胶囊半径
     * 
     * 参数 roundRadius - 胶囊半径  
     * 返回值  CapsuleFixTabsModel - 指示器数据配置类 
     */
    public func setRadius(roundRadius: Float64): CapsuleFixTabsModel
    /*
     * 获取胶囊半径
     *  
     * 返回值 Float64 - 胶囊半径
     */	
    public func getRadius(): Float64 
    /*
     * 设置选中文本的字体大小
     * 
     * 参数 size -  选中文本的字体大小
     * 返回值 CapsuleFixTabsModel - 指示器数据配置类 
     */
    public func setSelectedTextSize(size: Float64): CapsuleFixTabsModel
    /*
     * 获取选中文本的大小
     *  
     * 返回值 Float64 - 选中文本的大小
     */	
    public func getSelectedTextSize(): Float64
    /*
     * 设置未选中文本的大小
     * 
     * 参数 size -  未选中文本的大小
     * 返回值 CapsuleFixTabsModel - 指示器数据配置类 
     */
    public func setUnselectedTextSize(size: Float64): CapsuleFixTabsModel 
    /*
     * 获取未选中文本的大小
     *  
     * 返回值 Float64 - 未选择文本的大小
     */	
    public func getUnselectedTextSize(): Float64
    /*
     * 设置水平方向的边距
     * 
     * 参数 horizontalPadding -  水平方向的边距
     * 返回值 CapsuleFixTabsModel - 指示器数据配置类 
     */
    public func setHorizontalPadding(horizontalPadding: Float64): CapsuleFixTabsModel
    /*
     * 获取水平方向的边距
     *  
     * 返回值 Float64 - 水平方向的边距
     */	
    public func getHorizontalPadding(): Float64 
    /*
     * 设置垂直方向的边距
     * 
     * 参数 verticalPadding -  垂直方向的边距
     * 返回值 CapsuleFixTabsModel - 指示器数据配置类 
     */
    public func setVerticalPadding(verticalPadding: Float64): CapsuleFixTabsModel
    /*
     * 设置垂直方向的边距
     *  
     * 返回值 Float64 - 垂直方向的边距
     */	
    public func getVerticalPadding(): Float64
    /*
     * 设置动画
     * 
     * 参数 animation -  true:设置动画，false不设置动画
     * 返回值 CapsuleFixTabsModel - 指示器数据配置类 
     */
    public func setAnimation(animation: Bool): CapsuleFixTabsModel
    /*
     * 判断是否设置了动画
     *  
     * 返回值  - true:设置了动画，false：没有设置动画
     */	
    public func isAnimation(): Bool
}

```
### 7.2 CapsuleFixTabsIndicator  Component API Description
```
@Component
public class CapsuleFixTabsIndicator {
    @State
    var model: CapsuleFixTabsModel  //指示器数据配置

    var itemIndex: Int64   //游标索引

    @State
    var titles: Array<String>   //指示器文本数组

}
```
### 7.3 示例
```

import ohos.state_macro_manage.Entry
import ohos.state_macro_manage.Component
import ohos.state_macro_manage.State
import ohos.state_macro_manage.r
import ohos.state_macro_manage.Builder

@Entry
@Component
public class CapsuleFixTabsIndicatorDefault {
  private var controller: TabsController =  TabsController()
  @State var model: CapsuleFixTabsModel = CapsuleFixTabsModel()
  @State var index: Int64 = 0

  protected override func aboutToAppear(): Unit {
    this.model
        .setController(this.controller)
        .setSelectedTextColor(Color(0xffffff))
        .setUnselectedTextColor(Color(0xd7674e))
        .setFillColor(Color(0xa7271c))
        .setWidth(250.0)
        .setUnselectedTextSize(17.0)
        .setSelectedTextSize(17.0)
        .setBackgroundColor(Color(0xdddddd))
  }

  func build() {
    Column() {
      CapsuleFixTabsIndicator( itemIndex: this.index, model: this.model, titles: ["KITKAT", "NOUGAT", "DONUT"] )

      Tabs(this.controller, Int32(this.index) ) {
        TabContent() {
          Image(@r(app.media.p1))
        }

        TabContent() {
          Image(@r(app.media.p2))
        }

        TabContent() {
          Image(@r(app.media.p3))
        }

      }
      .width(100.percent)
      .height(100.percent)
      .onChange({index =>
        this.index = Int64(index)
      })
      .barWidth(0)
      .barHeight(0)
      .onTouch({event: TouchEvent =>
        this.model.notifyTouch(event, this.index)
      })
      .backgroundColor(Color(0xaaaaaa))
    }
    .width(100.percent)
    .height(100.percent)
  }
}
```
## 8 固定位置Tabs指示器（携带角标）

### 8.1 BadgeFixTabsModel class API Description
```
public class BadgeFixTabsModel {

    /*
     * 设置控制器
     * 
     * 参数 ?TabsController - Tab 控制器
     */
    public init(tabsController: ?TabsController)

    /*
     * 设置指示器的高度，单位 vp
     * 
     * 参数 height - 指示器高度
     * 返回值 BadgeFixTabsModel - 指示器数据配置类
     */
    public func setHeight(height: Float64): BadgeFixTabsModel

    /*
     * 获取指示器的高度
     * 
     * 返回值 Float64 - 指示器的高度
     */
    public func getHeight(): Float64

    /*
     * 设置指示器的宽度
     * 
     * 参数 width - 指示器宽度
     * 返回值 BadgeFixTabsModel - 指示器数据配置类
     */
    public func setWidth(width: Float64): BadgeFixTabsModel

    /*
     * 获取指示器的宽度
     * 
     * 返回值 Float64 - 指示器的宽度
     */
    public func getWidth(): Float64

    /*
     * 设置指示器的背景颜色
     * 
     * 参数 backgroundColor - 指示器的背景颜色 
     * 返回值 BadgeFixTabsModel - 指示器数据配置类
     */
    public func setBackgroundColor(backgroundColor: Color): BadgeFixTabsModel 

    /*
     * 获取指示器的背景颜色
     * 
     * 返回值 Color - 指示器的背景颜色
     */
    public func getBackgroundColor(): Color

    /*
     * 获取控制器
     * 
     * 返回值 TabsController - 控制器
     */
    public func getTabsController(): ?TabsController

    /*
     * 设置页面触摸监听事件
     * 
     * 参数 onPageTouch - 页面触摸监听事件 
     * 返回值 BadgeFixTabsModel - 指示器数据配置类
     */
    public func setOnPageTouchListener(onPageTouch: (event: TouchEvent, currentIndex: Int32) -> Unit)： BadgeFixTabsModel

    /*
     * 触摸事件拦截
     * 
     * 参数 event -  触摸事件拦截事件
     * 参数 currentIndex -  当前页面索引
     */
    public func notifyTouch(event: TouchEvent, currentIndex: Int32)

    /*
     * 设置页面切换监听事件
     * 
     * 参数 callback -  也每年切换监听事件
     * 返回值 BadgeFixTabsModel - 指示器数据配置类
     */
    public func setChangeListener(callback: (index: Int64) -> Unit): BadgeFixTabsModel

    /*
     * 获取页面切换监听事件
     * 
     * 返回值 Unit
     */
    public func getChangeListener(): ?(index: Int64) -> Unit
    /*
     * 获取角标类型
     *  
     * 返回值 Array<BadgeType> -角标数组
     */	 
    public func getBadgeTypes(): Array<BadgeType> 
    /*
     * 设置角标数组
     * 
     * 参数 badgeTypes -  角标数组
     * 返回值 BadgeFixTabsModel - 控制器数据配置类
     */
    public func setBadgeTypes(badgeTypes: Array<BadgeType>): BadgeFixTabsModel
    /*
     * 获取角标文本
     *  
     * 返回值 Array<String> - 角标文本数组
     */
    public func getBadgeTexts(): Array<String>
    /*
     * 设置角标文本
     * 
     * 参数 badgeText -  角标文本
     * 返回值 BadgeFixTabsModel - 控制器数据配置类
     */
    public func setBadgeTexts(badgeText: Array<String>): BadgeFixTabsModel
    /*
     * 获取锚点 X 轴方向偏移数组
     *  
     * 返回值 Array<BadgeRule>  - X 轴方向偏移数组
     */	 
    public func getXBadgeRules(): Array<BadgeRule> 
    /*
     * 设置锚点 X 方向偏移数组
     * 
     * 参数 badgeRuleX - X 方向偏移数组
     * 返回值 BadgeFixTabsModel - 控制器数据配置类
     */
    public func setXBadgeRules(badgeRuleX: Array<BadgeRule>): BadgeFixTabsModel 
    /*
     * 获取锚点 Y 方向偏移数组
     *  
     * 返回值 Array<BadgeRule>  - 锚点偏移数组
     */	 
    public func getYBadgeRules(): Array<BadgeRule> 
    /*
     * 设置锚点 Y 方向偏移数组
     * 
     * 参数 badgeRuleY -  锚点偏移数组
     * 返回值 BadgeFixTabsModel - 控制器数据配置类
     */
    public func setYBadgeRules(badgeRuleY: Array<BadgeRule>): BadgeFixTabsModel
    /*
     * 判断是否自动取消角标
     *  
     * 返回值  Bool - ture:取消，false:不取消
     */	 
    public func isAutoCancelBadge(): Bool
    /*
     * 是否设置自动取消角标
     * 
     * 参数 autoCancelBadge -  ture:取消，false:不取消
     * 返回值 BadgeFixTabsModel - 控制器数据配置类
     */
    public func setAutoCancelBadge(autoCancelBadge: Bool): BadgeFixTabsModel
    /*
     * 获取指示器每一项宽度数组
     *  
     * 返回值 Array<Float64> - 每一项宽度数组
     */	 
    public func getItemWidths(): Array<Float64>
    /*
     * 设置指示器每一项宽度数组
     * 
     * 参数 itemWidths - 指示器每一项宽度数组 
     * 返回值 BadgeFixTabsModel - 控制器数据配置类
     */
    public func setItemWidths(itemWidths: Array<Float64>): BadgeFixTabsModel
    /*
     * 获取指示器高度
     *  
     * 返回值 Float64 - 指示器高度
     */	 
    public func getIndicatorHeight(): Float64
    /*
     * 设置指示器高度
     * 
     * 参数 indicatorHeight - 指示器高度 
     * 返回值 BadgeFixTabsModel - 控制器数据配置类
     */
    public func setIndicatorHeight(indicatorHeight: Float64): BadgeFixTabsModel
    /*
     * 获取指示器颜色
     *  
     * 返回值 Color - 指示器颜色
     */	 
    public func getIndicatorColor(): Color
    /*
     * 设置指示器颜色
     * 
     * 参数 indicatorColor -  指示器颜色
     * 返回值 BadgeFixTabsModel - 控制器数据配置类
     */
    public func setIndicatorColor(indicatorColor: Color): BadgeFixTabsModel
    /*
     * 获取未选择项文本颜色
     *  
     * 返回值 Color - 未选择项文本颜色
     */	 
    public func getUnselectedTextColor(): Color 
    /*
     * 设置未选择项文本颜色
     * 
     * 参数 color - 未选择项文本颜色 
     * 返回值 BadgeFixTabsModel - 控制器数据配置类
     */
    public func setUnselectedTextColor(color: Color): BadgeFixTabsModel
    /*
     * 获取选择项文本颜色
     *  
     * 返回值 Color - 选择项文本颜色
     */	 
    public func getSelectedTextColor(): Color 
    /*
     * 设置选择项文本颜色
     * 
     * 参数 color -  选择项文本颜色
     * 返回值 BadgeFixTabsModel - 控制器数据配置类
     */
    public func setSelectedTextColor(color: Color): BadgeFixTabsModel
    /*
     * 获取未选择项文本大小
     *  
     * 返回值 Float64 - 未选择项文本大小
     */	 
    public func getUnselectedTextSize(): Float64 
    /*
     * 设置未选择项文本大小
     * 
     * 参数 size -  未选择项文本大小
     * 返回值 BadgeFixTabsModel - 控制器数据配置类
     */
    public func setUnselectedTextSize(size: Float64): BadgeFixTabsModel 
    /*
     * 获取选择项文本大小
     *  
     * 返回值 Float64 - 选择项文本大小
     */	 
    public func getSelectedTextSize(): Float64 
    /*
     * 设置选择项文本大小
     * 
     * 参数 size - 选择项文本大小
     * 返回值 BadgeFixTabsModel - 控制器数据配置类
     */
    public func setSelectedTextSize(size: Float64): BadgeFixTabsModel
    /*
     * 获取指示器 Y 方向的偏移量
     *  
     * 返回值 Float64 - Y 方向的偏移量
     */	 
    public func getIndicatorYOffset(): Float64
    /*
     * 设置指示器 Y 方向的偏移量
     * 
     * 参数 yOffset - Y 方向的偏移量 
     * 返回值  BadgeFixTabsModel - 控制器数据配置类
     */
    public func setIndicatorYOffset(yOffset: Float64): BadgeFixTabsModel
    /*
     * 判断是否设置动画
     *  
     * 返回值 Bool - 是：设置，否：不设置
     */	 
    public func isIndicatorAnimation(): Bool
    /*
     * 设置指示器动画
     * 
     * 参数 indicatorAnimation -  是：设置，否：不设置
     * 返回值 BadgeFixTabsModel - 控制器数据配置类
     */
    public func setIndicatorAnimation(indicatorAnimation: Bool): BadgeFixTabsModel
    /*
     * 判断是否改变文本大小
     *  
     * 返回值 Bool - 是：改变文本大小，否：不改变文本大小
     */	 
    public func isChangeTextSize(): Bool
    /*
     * 设置选中文本是否改变大小
     * 
     * 参数 changeTextSize -  是：改变文本大小，否：不改变文本大小
     * 返回值 BadgeFixTabsModel - 控制器数据配置类
     */
    public func setChangeTextSize(changeTextSize: Bool): BadgeFixTabsModel
    /*
     * 判断是否设置分割线
     *  
     * 返回值 Bool - 是否设置分割线
     */	 
    public func isSplit(): Bool
    /*
     * 设置分隔线
     * 
     * 参数 split -  分隔线
     * 返回值 BadgeFixTabsModel - 控制器数据配置类
     */
    public func setSplit(split: Bool): BadgeFixTabsModel 
    /*
     * 设置点击监听事件
     * 
     * 参数 listener - 点击监听事件 
     * 返回值 BadgeFixTabsModel - 控制器数据配置类
     */
    public func setClickListener(listener: (num: Int64) -> Unit): BadgeFixTabsModel 
    /*
     * 获取点击监听事件
     *  
     * 返回值 (num: Int64) -> Unit  - 点击监听事件
     */	 
    public func getClickListener(): (num: Int64) -> Unit 
}

//锚点位置
public class BadgeRule {

    /*
     * 锚点位置设置初始化函数
     *  
     * 参数 anchor  - 锚点
     * 参数 offset  - 锚点偏移
     */	
    public init(anchor: BadgeAnchor, offset: Float64)
    /*
     * 获取锚点
     *  
     * 返回值 BadgeAnchor  - 锚点
     */	
    public func getAnchor(): BadgeAnchor
    /*
     * 设置锚点
     *  
     * 参数 anchor  - 锚点
     * 返回值 BadgeRule - 锚点位置类
     */	
    public func setAnchor(anchor: BadgeAnchor): BadgeRule 
    /*
     * 获取偏移量
     *  
     * 返回值 Float64  - 偏移量
     */	
    public func getOffset(): Float64
    /*
     * 设置偏移量
     *  
     * 参数 offset  - 偏移量
     * 返回值 BadgeRule  - 偏移量
     */	
    public func setOffset(offset: Float64): BadgeRule
}

//角标类型
public enum BadgeType <: ToString{
    | NONE   // 没有角标
    | COUNT  // 数字
    | DOT    // 点
}

锚点方向
public enum BadgeAnchor {
    | LEFT        // 左
    | TOP         // 上
    | RIGHT       // 右
    | BOTTOM      // 下
    | CENTER_X    // x 轴中心
    | CENTER_Y    // y轴中心
}

```

### 8.2 BadgeFixTabsIndicator  Component API Description
```
@Component
public class BadgeFixTabsIndicator {
    @State 
    var model: BadgeFixTabsModel  //指示器数据配置类

    @State var titles: Array<String>   //指示器内容数组
 
    @Link
    var itemIndex: Int64 = -1    //游标索引
}
```
### 8.3 示例
```
import ohos.state_macro_manage.Entry
import ohos.state_macro_manage.Component
import ohos.state_macro_manage.State
import ohos.state_macro_manage.r
import ohos.state_macro_manage.Builder

@Entry
@Component
public class BadgeFixTabsIndicatorDefault {
    private var data: Array<String> = ["KITKAT", "NOUGAT", "DONUT"]
    private var itemWidths1: Array<Float64> = [75.0, 85.0, 75.0]
    private var badgeTypes1: Array<BadgeType> =
        [BadgeType.COUNT,
        BadgeType.COUNT,
        BadgeType.DOT]
    private var badgeText1: Array<String> = ["1", "2", ""]
    private var badgeRulesX1: Array<BadgeRule> =
        [BadgeRule(BadgeAnchor.LEFT, 15.0),
        BadgeRule(BadgeAnchor.RIGHT, -15.0),
        BadgeRule(BadgeAnchor.CENTER_X, 0.0)]
    private var badgeRulesY1: Array<BadgeRule> =
        [BadgeRule(BadgeAnchor.TOP, 20.0),
        BadgeRule(BadgeAnchor.TOP, 20.0),
        BadgeRule(BadgeAnchor.BOTTOM, -10.0)]
    private var itemWidths2: Array<Float64> = [170.0, 100.0, 90.0]
    private var badgeTypes2: Array<BadgeType> =
        [BadgeType.NONE,
        BadgeType.DOT,
        BadgeType.NONE]
    private var badgeText2: Array<String> = ["", "", ""]
    private var badgeRulesX2: Array<BadgeRule> = [BadgeRule(BadgeAnchor.CENTER_X, 0.0)]
    private var badgeRulesY2: Array<BadgeRule > = [BadgeRule(BadgeAnchor.BOTTOM, -10.0)]
    private var controller: TabsController = TabsController()
    @State var model1: BadgeFixTabsModel = BadgeFixTabsModel(this.controller)
    @State var model2: BadgeFixTabsModel = BadgeFixTabsModel(this.controller)
    @State var itemIndex: Int64 = 0

  protected override func aboutToAppear(): Unit {
    this.model1
      .setHeight(50.0)
      .setBackgroundColor(Color(0x455a64))
      .setSplit(true)
      .setUnselectedTextColor(Color(0xA9A9A9))
      .setSelectedTextColor(Color.WHITE)
      .setUnselectedTextSize(13.0)
      .setItemWidths(this.itemWidths1)
      .setIndicatorHeight(3.0)
      .setIndicatorColor(Color(0x40c4ff))
      .setIndicatorYOffset(22.0)
      .setBadgeTypes(this.badgeTypes1)
      .setBadgeTexts(this.badgeText1)
      .setXBadgeRules(this.badgeRulesX1)
      .setYBadgeRules(this.badgeRulesY1)
      .setChangeListener({itemIndex: Int64 =>
        Hilog.info(0,"test", "model1 change page to " + this.data[itemIndex])
      })
      .setClickListener({itemIndex: Int64 =>
        Hilog.info(0,"test", "model1 click index: " + this.data[itemIndex])
      })

    this.model2
      .setHeight(50.0)
      .setBackgroundColor(Color.WHITE)
      .setChangeTextSize(true)
      .setUnselectedTextColor(Color(0x616161))
      .setSelectedTextColor(Color(0xf57c00))
      .setUnselectedTextSize(13.0)
      .setSelectedTextSize(18.0)
      .setItemWidths(this.itemWidths2)
      .setIndicatorAnimation(true)
      .setIndicatorHeight(1.0)
      .setIndicatorColor(Color(0xf57c00))
      .setIndicatorYOffset(-22.0)
      .setBadgeTypes(this.badgeTypes2)
      .setBadgeTexts(this.badgeText2)
      .setXBadgeRules(this.badgeRulesX2)
      .setYBadgeRules(this.badgeRulesY2)
      .setAutoCancelBadge(true)
      .setChangeListener({itemIndex: Int64 =>
        Hilog.info(0,"test", "model2 change page to " + this.data[itemIndex])
      })
      .setClickListener({itemIndex: Int64 =>
        Hilog.info(0,"test", "model2 click index: " + this.data[itemIndex])
      })
  }

    @Builder
    func SquareText(index: Int64) {
        Flex( FlexParams(direction: FlexDirection.Column, alignItems: ItemAlign.Center, justifyContent: FlexAlign.Center) ) {
          Text(this.data[index]).fontSize(30).textAlign(TextAlign.Center)
        }
        .height(100.percent)
        .width(100.percent)
        .padding(15)
    }

    @Builder
    func TabContentSample(index: Int64) {
        TabContent() {
          this.SquareText(index)
        }.tabBar("green")
  }

  func build() {
    Column( 10 ) {
      BadgeFixTabsIndicator( itemIndex: this.itemIndex, model: this.model1, titles: this.data )
      BadgeFixTabsIndicator( itemIndex: this.itemIndex, model: this.model2, titles: this.data )
      Tabs( this.controller, Int32(this.itemIndex) ) {
        this.TabContentSample(0)
        this.TabContentSample(1)
        this.TabContentSample(2)
      }
      .onChange({index: Int32 =>
        this.itemIndex = Int64(index)
      })
      .barWidth(0)
      .onTouch({event: TouchEvent =>
        this.model1.notifyTouch(event, this.itemIndex)
        this.model2.notifyTouch(event, this.itemIndex)
      })
      .padding( bottom: 180 )
    }.backgroundColor(Color(0xeeeeee)).padding( top: 10 )
  }
}
```

## 9 可滑动 Tabs  指示器

### 9.1  class API Description
```
public class ScrollTabsModel  {
    /*
     * 设置控制器
     * 
     * 参数 controller - 控制器
     * 返回值 ScrollTabsModel - 指示器数据配置类
     */
    public func setController(controller: ?TabsController): ScrollTabsModel

    /*
     * 设置指示器的高度，单位 vp
     * 
     * 参数 height - 指示器高度
     * 返回值 ScrollTabsModel - 指示器数据配置类
     */
    public func setHeight(height: Float64): ScrollTabsModel

    /*
     * 获取指示器的高度
     * 
     * 返回值 Float64 - 指示器的高度
     */
    public func getHeight(): Float64

    /*
     * 设置指示器的宽度
     * 
     * 参数 width - 指示器宽度
     * 返回值 ScrollTabsModel - 指示器数据配置类
     */
    public func setWidth(width: Float64): ScrollTabsModel

    /*
     * 获取指示器的宽度
     * 
     * 返回值 Float64 - 指示器的宽度
     */
    public func getWidth(): Float64

    /*
     * 设置指示器的背景颜色
     * 
     * 参数 backgroundColor - 指示器的背景颜色 
     * 返回值 ScrollTabsModel - 指示器数据配置类
     */
    public func setBackgroundColor(backgroundColor: Color): ScrollTabsModel 

    /*
     * 获取指示器的背景颜色
     * 
     * 返回值 Color - 指示器的背景颜色
     */
    public func getBackgroundColor(): Color

    /*
     * 获取控制器
     * 
     * 返回值 TabsController - 控制器
     */
    public func getTabsController(): ?TabsController

    /*
     * 设置页面触摸监听事件
     * 
     * 参数 onPageTouch - 页面触摸监听事件 
     * 返回值 ScrollTabsModel - 指示器数据配置类
     */
    public func setOnPageTouchListener(onPageTouch: (event: TouchEvent, currentIndex: Int32) -> Unit)： ScrollTabsModel

    /*
     * 触摸事件拦截
     * 
     * 参数 event -  触摸事件拦截事件
     * 参数 currentIndex -  当前页面索引
     */
    public func notifyTouch(event: TouchEvent, currentIndex: Int32)

    /*
     * 设置页面切换监听事件
     * 
     * 参数 callback -  也每年切换监听事件
     * 返回值 ScrollTabsModel  - 指示器数据配置类
     */
    public func setChangeListener(callback: (index: Int64) -> Unit): ScrollTabsModel

    /*
     * 获取页面切换监听事件
     * 
     * 返回值 Unit
     */
    public func getChangeListener(): ?(index: Int64) -> Unit

    /*
     * 设置未选择项文本大小
     * 
     * 参数 UnselectedTextSize -  未选择项文本大小
     * 返回值 ScrollTabsModel - 指示器数据配置类
     */
    public func setUnselectedTextSize(UnselectedTextSize: Float64): ScrollTabsModel 
    /*
     * 获取未选择文本颜色
     *  
     * 返回值 Float64 - 未选择文本颜色
     */	 
    public func getUnselectedTextSize(): Float64 
    /*
     * 设置未选择项文本颜色
     * 
     * 参数 UnselectedTextColor - 未选择项文本颜色
     * 返回值 ScrollTabsModel - 指示器数据配置类
     */
    public func setUnselectedTextColor(UnselectedTextColor: Color): ScrollTabsModel
    /*
     * 获取未选择项文本颜色
     *  
     * 返回值 Color - 未选择项文本颜色
     */	 
    public func getUnselectedTextColor(): Color
    /*
     * 设置图标数组
     * 
     * 参数 icons - 图标数组
     * 返回值 ScrollTabsModel - 指示器数据配置类
     */
    public func setIcons(icons: Array<IconItem>): ScrollTabsModel
    /*
     * 获取图标数组
     *  
     * 返回值 Array<IconItem>  - 图标数组
     */	 
    public func getIcons(): Array<IconItem> 
    /*
     * 判断是否有图标
     *  
     * 返回值 Bool - true：有；false：否
     */	 
    public func hasIcon(): Bool 
    /*
     * 设置图标大小
     * 
     * 参数 iconSize -  图标大小
     * 返回值 ScrollTabsModel - 指示器数据配置类
     */
    public func setIconSize(iconSize: Float64): ScrollTabsModel
    /*
     * 获取图标大小
     *  
     * 返回值 Float64 - 图标大小
     */	 
    public func getIconSize(): Float64 
    /*
     * 设置选择项文本大小
     * 
     * 参数 selectedTextSize -  选择项文本大小
     * 返回值 ScrollTabsModel - 指示器数据配置类
     */
    public func setSelectedTextSize(selectedTextSize: Float64): ScrollTabsModel 
    /*
     * 获取选择项文本大小
     *  
     * 返回值 Float64 - 选择项文本大小
     */	 
    public func getSelectedTextSize(): Float64 
    /*
     * 设置分割线颜色
     * 
     * 参数 dividerColor - 分割线颜色
     * 返回值 ScrollTabsModel - 指示器数据配置类
     */
    public func setDividerColor(dividerColor: Color): ScrollTabsModel
    /*
     * 获取分割线颜色
     *  
     * 返回值 Color - 分割线颜色
     */	 
    public func getDividerColor(): Color

    /*
     * 设置文本宽度
     * 
     * 参数 textWidth - 文本宽度  
     * 返回值 ScrollTabsModel - 指示器数据配置类
     */    
    public func setTextWidth(textWidth: Float64): ScrollTabsModel
    /*
     * 获取文本宽度
     *  
     * 返回值 Float64 - 文本宽度
     */	 
    public func getTextWidth(): Float64 
    /*
     * 设置分隔线高度
     * 
     * 参数 dividerHeight - 分隔线高度 
     * 返回值  ScrollTabsModel - 指示器数据配置类
     */
    public func setDividerHeight(dividerHeight: Float64): ScrollTabsModel 
    /*
     * 获取分割线高度
     *  
     * 返回值 Float64 - 分割线高度
     */	 
    public func getDividerHeight(): Float64

    /*
     * 设置文本好高度
     * 
     * 参数 textHeight - 文本高度 
     * 返回值  ScrollTabsModel - 指示器数据配置类
     */
    public func setTextHeight(textHeight: Float64): ScrollTabsModel
    /*
     * 获取文本高度
     *  
     * 返回值 Float64 - 文本高度
     */	 
    public func getTextHeight(): Float64
    /*
     * 设置是否显示分割线
     * 
     * 参数 showdivider -  true:显示，false:不显示
     * 返回值 ScrollTabsModel - 指示器数据配置类
     */
    public func setShowDivider(showdivider: Bool): ScrollTabsModel 
    /*
     * 判断是否显示分割线
     *  
     * 返回值 Bool - true:显示，false:不显示
     */	 
    public func isShowDivider(): Bool
    /*
     * 设置选择项文本颜色
     * 
     * 参数  -  
     * 返回值 ScrollTabsModel - 指示器数据配置类
     */
    public func setSelectedTextColor(fontColor: Color): ScrollTabsModel
    /*
     * 获取选择项文本颜色
     *  
     * 返回值 Color - 选择项文本颜色
     */	 
    public func getSelectedTextColor(): Color


    /*
     * 设置点击监听事件
     * 
     * 参数 callback -  点击监听事件
     * 返回值 ScrollTabsModel - 指示器数据配置类
     */
    public func setClickListener(callback: (index: Int64)-> Unit): ScrollTabsModel
    /*
     * 获取点击事件监听器
     *  
     * 返回值 (index: Int64)-> Unit - 点击事件监听器 
     */	 
    public func getClickListener(): (index: Int64)-> Unit

}
```
### 9.2 ScrollTabsIndicator  Component API Description
```
@Component
public class ScrollTabsIndicator {
    @State
    var model: ScrollTabsModel  //指示器数据配置类
    @State
    var titles: Array<String>   //指示器标题文本数组
    @Link
    var itemIndex: Int64       //游标索引
}
```
### 9.3 示例

```
import ohos.state_macro_manage.Entry
import ohos.state_macro_manage.Component
import ohos.state_macro_manage.State
import ohos.state_macro_manage.r
import ohos.state_macro_manage.Builder

@Entry
@Component
public class ScrollTabsIndicatorDefault {
  private var text: Array<String> = ["Calendar", "Camera", "Alarms", "Location", "Location"]
  private var icons: Array<IconItem> = []
  public var controller: TabsController = TabsController()
  @State var model: ScrollTabsModel = ScrollTabsModel().setController(this.controller)
  @State var model2: ScrollTabsModel = ScrollTabsModel().setController(this.controller)
  @State var model3: ScrollTabsModel = ScrollTabsModel().setController(this.controller)
  @State var index: Int64 = 0

  @Builder func SquareText(idx: Int64) {
    Flex(FlexParams( direction: FlexDirection.Column, alignItems: ItemAlign.Center, justifyContent: FlexAlign.Center )) {

      Text(this.text[idx]).fontSize(40).textAlign(TextAlign.Center)

    }.height(100.percent).width(100.percent)
    .padding(15)
  }

  protected override func aboutToAppear(): Unit {
    let icon1: IconItem = IconItem( normal: @r(app.media.alarms_normal), selected: @r(app.media.alarms_selected) )
    let icon2: IconItem = IconItem(
        normal: @r(app.media.calendar_normal),
        selected: @r(app.media.calendar_selected),
        index: 1
      )

    let icon3: IconItem = IconItem( normal: @r(app.media.camera_normal), selected: @r(app.media.camera_selected) )
    let icon4: IconItem = IconItem(
        normal: @r(app.media.location_normal),
        selected: @r(app.media.location_selected)
      )
    let icon5: IconItem = IconItem(
        normal: @r(app.media.location_normal),
        selected: @r(app.media.location_selected)
      )
    this.icons = [icon1, icon2, icon3, icon4, icon5]

    this.model.setSnap(false)
      .setIcons(this.icons)
      .setShowDivider(true)
      .setSelectedTextColor(Color(0x292626))
      .setBackgroundColor(Color(0xdddddd))

    this.model2.setSnap(false)
      .setShowDivider(true)
      .setBackgroundColor(Color(0xdddddd))
      .setSelectedTextColor(Color(0x292626))
      .  setCursorHeight(30.0)
         .setCursorColor(Color(0x2894ff))


    this.model3.setSnap(false)
      .setUnselectedTextColor(Color(0xffffff))
      .setShowDivider(false)
      .setBackgroundColor(Color(0x000000))
      .setSelectedTextColor(Color(0xffffff))
      .setCursorColor(Color(0x2894ff))
      .setDividerColor(Color(0x2894ff))
  }

  func build() {
    Column() {
      ScrollTabsIndicator( itemIndex: this.index, model: this.model, titles: this.text )
      ScrollTabsIndicator( itemIndex: this.index, model: this.model2, titles: this.text )
      ScrollTabsIndicator( itemIndex: this.index, model: this.model3, titles: this.text )

      Tabs(this.controller, Int32(this.index) ) {
        TabContent() {
          this.SquareText(0)
        }

        TabContent() {
          this.SquareText(1)
        }

        TabContent() {
          this.SquareText(2)
        }

        TabContent() {
          this.SquareText(3)
        }

        TabContent() {
          this.SquareText(4)
        }
      }
      .width(100.percent).height(80.percent)
      .onChange({idx=>
        this.index = Int64(idx)
      })
      .onTouch({event: TouchEvent =>
        this.model.notifyTouch(event, this.index)
      })

    }
    .width(100.percent)
    .height(100.percent)
    .backgroundColor(Color(0xffffff))

  }
}
```

## 10 可滑动 Tabs 指示器(水滴滑块)

注意：
- 由于仓颉` 0.52.13` 版本未支持 `path` ,所以不支持水滴效果

### 10.1 class API Description
```
public class SpringScrollTabsModel{
    /*
     * 设置控制器
     * 
     * 参数 controller - 控制器
     * 返回值 CircleModel - 指示器数据配置类
     */
    public func setController(controller: TabsController): SpringScrollTabsModel

     /*
     * 设置指示器的高度，单位 vp
     * 
     * 参数 height - 指示器高度
     * 返回值 SpringScrollTabsModel - 指示器数据配置类
     */
    public func setHeight(height: Float64): SpringScrollTabsModel

    /*
     * 获取指示器的高度
     * 
     * 返回值 Float64 - 指示器的高度
     */
    public func getHeight(): Float64

    /*
     * 设置指示器的背景颜色
     * 
     * 参数 backgroundColor - 指示器的背景颜色 
     * 返回值 SpringScrollTabsModel - 指示器数据配置类
     */
    public func setBackgroundColor(backgroundColor: Color): SpringScrollTabsModel 

    /*
     * 获取指示器的背景颜色
     * 
     * 返回值 Color - 指示器的背景颜色
     */
    public func getBackgroundColor(): Color

    /*
     * 获取控制器
     * 
     * 返回值 TabsController - 控制器
     */
    public func getTabsController(): ?TabsController

    /*
     * 设置页面触摸监听事件
     * 
     * 参数 onPageTouch - 页面触摸监听事件 
     * 返回值 SpringScrollTabsModel - 指示器数据配置类
     */
    public func setOnPageTouchListener(onPageTouch: (event: TouchEvent, currentIndex: Int32) -> Unit)： SpringScrollTabsModel

    /*
     * 触摸事件拦截
     * 
     * 参数 event -  触摸事件拦截事件
     * 参数 currentIndex -  当前页面索引
     */
    public func notifyTouch(event: TouchEvent, currentIndex: Int32)

    /*
     * 设置页面切换监听事件
     * 
     * 参数 callback -  也每年切换监听事件
     * 返回值 SpringScrollTabsModel - 指示器数据配置类
     */
    public func setChangeListener(callback: (index: Int64) -> Unit): SpringScrollTabsModel

    /*
     * 获取页面切换监听事件
     * 
     * 返回值 Unit
     */
    public func getChangeListener(): ?(index: Int64) -> Unit

    /*
     * 设置指示器的颜色
     * 
     * 参数 fillColor -  指示器颜色
     * 返回值 CircleModel -  指示器数据配置类
     */
    public func setFillColor(fillColor: Color): CircleModel

    /*
     * 是否设置点击监听事件
     * 
     * 参数 isClickChange - true:是，false:不设置
     * 返回值 SpringScrollTabsModel - 指示器数据配置类
     */
    public func setClickChange(isClickChange: Bool): SpringScrollTabsModel
    /*
     * 设置指示器宽度
     * 
     * 参数 viewWidth -  指示器宽度
     * 返回值 SpringScrollTabsModel - 指示器数据配置类
     */
    public func setViewWidth(viewWidth: Length): SpringScrollTabsModel
    /*
     * 获取指示器宽度
     *  
     * 返回值 Length - 指示器宽度
     */	 
    public func getViewWidth(): Length
    /*
     * 设置最大水滴圆角
     * 
     * 参数 maxRadiusPercent - 最大水滴圆角 
     * 返回值 SpringScrollTabsModel - 指示器数据配置类 
     */
    public func setMaxRadiusPercent(maxRadiusPercent: Float64): SpringScrollTabsModel
    /*
     * 获取最大水滴圆角
     *  
     * 返回值 Float64 - 最大水滴圆角
     */	 
    public func getMaxRadiusPercent(): Float64 
    /*
     * 设置最小水滴圆角
     * 
     * 参数 minRadiusPercent -  最小圆角
     * 返回值 SpringScrollTabsModel - 指示器数据配置类
     */
    public func setMinRadiusPercent(minRadiusPercent: Float64): SpringScrollTabsModel
    /*
     * 获取最小水滴圆角
     *  
     * 返回值 Float64 - Float64
     */	 
    public func getMinRadiusPercent(): Float64
    /*
     * 设置未选中文本字体大小
     * 
     * 参数 textSize - 未选中文本字体大小  
     * 返回值 SpringScrollTabsModel - 指示器数据配置类
     */
    public func setUnselectTextSize(textSize: Float64): SpringScrollTabsModel
    /*
     * 获取未选中项文本字体大小
     *  
     * 返回值 Float64 - 未选中项文本字体大小
     */	 
    public func getUnselectTextSize(): Float64 
    /*
     * 设置选中项文本字体大小
     * 
     * 参数 selectedTextSize -  选中项文本字体大小
     * 返回值 SpringScrollTabsModel - 指示器数据配置类
     */
    public func setSelectedTextSize(selectedTextSize: Float64): SpringScrollTabsModel
    /*
     * 获取选中项文本字体大小
     *  
     * 返回值 Float64 - 选中项文本字体大小
     */	 
    public func getSelectedTextSize(): Float64
    /*
     * 设置未选中项文本颜色
     * 
     * 参数 textColor - 未选中项文本颜色
     * 返回值 SpringScrollTabsModel - 指示器数据配置类
     */
    public func setUnselectTextColor(textColor: Color): SpringScrollTabsModel
    /*
     * 获取未选中项文本颜色
     *  
     * 返回值 Color - 未选中项文本颜色
     */	 
    public func getUnselectTextColor(): Color
    /*
     * 设置选中项文本颜色
     * 
     * 参数 selectedTextColor - 选中项文本颜色
     * 返回值 SpringScrollTabsModel - 指示器数据配置类
     */
    public func setSelectedTextColor(selectedTextColor: Color): SpringScrollTabsModel
    /*
     * 获取选中项文本颜色
     *  
     * 返回值 Color - 中项文本颜色
     */	 
    public func getSelectedTextColor(): Color
    /*
     * 设置水滴颜色
     * 
     * 参数 mSpringColor -  水滴颜色
     * 返回值 SpringScrollTabsModel - 指示器数据配置类
     */
    public func setSpringColor(mSpringColor: Color): SpringScrollTabsModel 
    /*
     * 获取水滴颜色
     * 
     * 返回值 Color - 水滴颜色
     */
    public func getSpringColor(): Color
}
```
### 10.2 SpringScrollTabsIndicator Component API Description
```
@Component
public class SpringScrollTabsIndicator {
    @State
    var model: SpringScrollTabsModel  //指示器数据配置

    @Link 
    var itemIndex: Int64  //游标索引

    @State
    var titles: Array<String>  //指示器文本内容数组

}
```
### 10.3 示例   

```

import ohos.state_macro_manage.Entry
import ohos.state_macro_manage.Component
import ohos.state_macro_manage.State
import ohos.state_macro_manage.r
import ohos.state_macro_manage.Builder
import std.sync.{Timer}
import std.time.*

@Entry
@Component
public class SpringSampleDefault {
  private var initData: Array<String> = ["1","2","3","4","5","6","7","8","9","10","11","12","13","14","15","16"]
  private var controller: TabsController = TabsController()
  @State var model: SpringScrollTabsModel = SpringScrollTabsModel().setController(this.controller)
  @State var itemIndex: Int64 = 2
  @State var isShow: Bool = false

  @Builder
  func SquareText(index: Int64) {
    Flex(FlexParams( direction: FlexDirection.Column, alignItems: ItemAlign.Center, justifyContent: FlexAlign.Center )) {
        Text("${this.initData[index]}界面加载完毕").fontSize(20).textAlign(TextAlign.Center)
    }.height(100.percent).width(100.percent)
    .padding(15)
  }

  @Builder
  func TabContentSimple(index: Int64) {
    TabContent() {
      this.SquareText(index)
    }
  }
protected override func aboutToAppear(): Unit {
    this.model
       .setHeight(50.0)
      .setUnselectTextSize(14.0)
      .setSelectedTextSize(20.0)
      .setUnselectTextColor(Color(0x000000))
      .setSelectedTextColor(Color(0xf8f8f8))
      .setMaxRadiusPercent(0.8)
      .setMinRadiusPercent(0.2)
  }

  func build() {
    Column( 5 ) {
      SpringScrollTabsIndicator( itemIndex: this.itemIndex, model: this.model, titles: this.initData )
      Tabs(this.controller, Int32(this.itemIndex) ) {
        this.TabContentSimple(0)
        this.TabContentSimple(1)
        this.TabContentSimple(2)
        this.TabContentSimple(3)
        this.TabContentSimple(4)
        this.TabContentSimple(5)
        this.TabContentSimple(6)
        this.TabContentSimple(7)
        this.TabContentSimple(8)
        this.TabContentSimple(9)
        this.TabContentSimple(10)
        this.TabContentSimple(11)
        this.TabContentSimple(12)
        this.TabContentSimple(13)
        this.TabContentSimple(14)
        this.TabContentSimple(15)
      }
      .width(100.percent)
      .height(60.percent)
      .onChange({index =>
        this.itemIndex = Int64(index)
      })
      .onTouch({event: TouchEvent =>
        this.model.notifyTouch(event, itemIndex)
      })
    }
    .width(100.percent)
    .height(100.percent)
    .backgroundColor(Color(0xeeeeee))
  }
}

```
## 11 可滑动 Tabs 指示器(首列固定)

### 11.1 MagicScrollTabsModel class API Description
```

public class MagicScrollTabsModel {
    /*
     * 设置控制器
     * 
     * 参数 controller - 控制器
     * 返回值 CircleModel - 指示器数据配置类
     */
    public func setController(controller: TabsController): MagicScrollTabsModel

    /*
     * 是否设置平滑滚动
     * 
     * 参数 smoothScroll - true:设置，false:不设置
     * 返回值 MagicScrollTabsModel - 指示器数据配置类
     */
    public func setSmoothScroll(smoothScroll: Bool): MagicScrollTabsModel
    /*
     * 判断是是否平滑滚动
     *  
     * 返回值 - true:设置，false:不设置
     */	 
    public func isSmoothScroll(): Bool

    /*
     * 设置左侧边距
     * 
     * 参数 leftPadding -  左侧边距
     * 返回值 MagicScrollTabsModel - 指示器数据配置类
     */
    public func setLeftPadding(leftPadding: Float64): MagicScrollTabsModel
    /*
     * 获取左侧边距
     *  
     * 返回值 Float64 - 左侧边距
     */	 
    public func getLeftPadding(): Float64 
    /*
     * 设置右侧边距
     * 
     * 参数 rightPadding - 右侧边距
     * 返回值 MagicScrollTabsModel - 指示器数据配置类
     */
    public func setRightPadding(rightPadding: Float64): MagicScrollTabsModel
    /*
     * 获取右侧边距
     *  
     * 返回值 Float64 - 右侧边距
     */	 
    public func getRightPadding(): Float64 
    /*
     * 是否设置线条游标
     * 
     * 参数 lineRound - true:设置，false:不设置
     * 返回值 MagicScrollTabsModel - 指示器数据配置类
     */
    public func setLineRound(lineRound: Bool): MagicScrollTabsModel
    /*
     * 判断是否设置线条游标
     *  
     * 返回值 Bool - true:设置，false:不设置
     */	 
    public func isLineRound(): Bool

    /*
     * 设置胶囊状背景的圆角大小
     * 
     * 参数 roundRadius -  胶囊状背景的圆角大小
     * 返回值 MagicScrollTabsModel - 指示器数据配置类
     */
    public func setRoundRadius(roundRadius: Float64): MagicScrollTabsModel
    /*
     * 获取胶囊状背景的圆角大小
     *  
     * 返回值 Float64 - 胶囊状背景的圆角大小
     */	 
    public func getRoundRadius(): Float64 

    /*
     * 设置指示器类型
     * 
     * 参数 cursorType - 指示器类型
     * 返回值 MagicScrollTabsModel - 指示器数据配置类
     */
    public func setCursorType(cursorType: TabCursorType): MagicScrollTabsModel 
    /*
     * 获取指示器类型
     *  
     * 返回值 TabCursorType - 指示器类型
     */	 
    public func getCursorType(): TabCursorType 
    /*
     * 设置指示器颜色数组
     * 
     * 参数 indicatorColors -  指示器颜色数组
     * 返回值 MagicScrollTabsModel - 指示器数据配置类
     */
    public func setIndicatorColors(indicatorColors: Array<Color>): MagicScrollTabsModel 
    /*
     * 获取指示器颜色数组
     *  
     * 返回值 Array<Color> - 指示器颜色数组
     */	 
    public func getIndicatorColors(): Array<Color>
    /*
     * 设置指示器是否处于上层
     * 
     * 参数 indicatorOnTop -  true:是，false:不是
     * 返回值 MagicScrollTabsModel - 指示器数据配置类
     */
    public func setIndicatorOnTop(indicatorOnTop: Bool): MagicScrollTabsModel 
    /*
     * 判断指示器是否处于上层
     *  
     * 返回值 Bool - true:是，false:不是
     */	 
    public func isIndicatorOnTop(): Bool 

    /*
     * 设置点击事件
     * 
     * 参数 clickChange -  true:设置，false:不设置
     * 返回值 MagicScrollTabsModel - 指示器数据配置类
     */
    public func setClickChange(clickChange: Bool): MagicScrollTabsModel
    /*
     * 判断是否设置了点击事件
     *  
     * 返回值 Bool -  true:设置，false:不设置 
     */	 
    public func isClickChange(): Bool
    /*
     * 设置文字水平边距
     * 
     * 参数 textHorPadding - 水平边距 
     * 返回值 MagicScrollTabsModel - 指示器数据配置类
     */
    public func setHorizontalPadding(textHorPadding: Float64): MagicScrollTabsModel
    /*
     * 获取文字水平边距
     *  
     * 返回值 Float64 - 水平边距
     */	 
    public func getHorizontalPadding(): Float64
    /*
     * 设置文字垂直边距
     * 
     * 参数 textVerPadding - 垂直边距 
     * 返回值 MagicScrollTabsModel - 指示器数据配置类
     */
    public func setVerticalPadding(textVerPadding: Float64): MagicScrollTabsModel 
    /*
     * 获取文字垂直边距
     *  
     * 返回值 Float64 - 垂直边距
     */	 
    public func getVerticalPadding(): Float64 

    /*
     * 设置点击监听事件
     * 
     * 参数  clickListener - 点击监听事件 
     * 返回值  - 指示器数据配置类
     */
    public func setClickListener(clickListener: (index: Int64) -> Unit): MagicScrollTabsModel
    /*
     * 获取点击监听事件
     *  
     * 返回值  (index: Int64) -> Unit - 点击监听事件
     */	 
    public func getClickListener(): (index: Int64) -> Unit
    /*
     * 设置标题模式
     * 
     * 参数 titleMode -  标题模式
     * 返回值 MagicScrollTabsModel - 指示器数据配置类
     */
    public func setTitleMode(titleMode: TitleMode): MagicScrollTabsModel 
    /*
     * 获取标题模式
     *  
     * 返回值 TitleMode - 标题模式
     */	 
    public func getTitleMode(): TitleMode 

    /*
     * 设置指示器宽度
     * 
     * 参数 viewWidth -  指示器宽度
     * 返回值 MagicScrollTabsModel - 指示器数据配置类
     */
    public func setViewWidth(viewWidth: Float64): MagicScrollTabsModel
    /*
     * 获取指示器宽度
     *  
     * 返回值 Float64 - 指示器宽度
     */	 
    public func getViewWidth(): Float64 

    /*
     * 设置元素间隔
     * 
     * 参数 interval - 元素间隔
     * 返回值 MagicScrollTabsModel - 指示器数据配置类
     */
    public func setInterval(interval: Float64): MagicScrollTabsModel
    /*
     * 获取元素间隔
     *  
     * 返回值 Float64 - 元素间隔
     */	 
    public func getInterval(): Float64 
    /*
     * 设置未选择项文本字体大小
     * 
     * 参数 textSize -  未选择项文本字体大小
     * 返回值 MagicScrollTabsModel - 指示器数据配置类
     */
    public func setUnselectedTextSize(textSize: Float64): MagicScrollTabsModel
    /*
     * 获取未选择项文本字体大小
     *  
     * 返回值 Float64 - 未选择项文本字体大小
     */	 
    public func getUnselectedTextSize(): Float64
    /*
     * 设置选择项文本字体大小
     * 
     * 参数 selectedTextSize - 选择项文本字体大小 
     * 返回值 MagicScrollTabsModel - 指示器数据配置类
     */
    public func setSelectedTextSize(selectedTextSize: Float64): MagicScrollTabsModel 
    /*
     * 获取选择项文本字体大小
     *  
     * 返回值 Float64 - 选择项文本字体大小
     */	 
    public func getSelectedTextSize(): Float64
    /*
     * 设置选中背景颜色
     * 
     * 参数 fillColor - 选中背景颜色
     * 返回值 MagicScrollTabsModel - 指示器数据配置类
     */
    public func setFillColor(fillColor: Color): MagicScrollTabsModel 
    /*
     * 获取选中背景颜色
     *  
     * 返回值 Color - 选中背景颜色
     */	 
    public func getFillColor(): Color
    /*
     * 设置未选中字体颜色
     * 
     * 参数 textColor -  未选中字体颜色
     * 返回值 MagicScrollTabsModel - 指示器数据配置类
     */
    public func setUnselectedTextColor(textColor: Color): MagicScrollTabsModel
    /*
     * 获取未选中字体颜色
     *  
     * 返回值 Color - 未选中字体颜色
     */	 
    public func getUnselectedTextColor(): Color
    /*
     * 设置选中字体颜色
     * 
     * 参数 selectedTextColor - 选中字体颜色 
     * 返回值 MagicScrollTabsModel - 指示器数据配置类
     */
    public func setSelectedTextColor(selectedTextColor: Color): MagicScrollTabsModel
    /*
     * 获取选中字体颜色
     *  
     * 返回值 Color - 选中字体颜色
     */	 
    public func getSelectedTextColor(): Color

    /* 是否设置自动布局
     * 
     * 参数 adjustMode - true:设置，false:不设置 
     * 返回值 MagicScrollTabsModel - 指示器数据配置类
     */
    public func setAdjustMode(adjustMode: Bool): MagicScrollTabsModel 
    /*
     * 判断是否设置自动布局
     *  
     * 返回值 Bool - true:设置，false:不设置 
     */	 
    public func isAdjustMode(): Bool

    /*
     * 设置首行固定背景颜色
     * 
     * 参数 pinnedTabBgColor -  首行固定背景颜色
     * 返回值 MagicScrollTabsModel - 指示器数据配置类
     */
    public func setPinnedTabBgColor(pinnedTabBgColor: Color): MagicScrollTabsModel
    /*
     * 获取首行固定背景颜色
     *  
     * 返回值 Color - 首行固定背景颜色
     */	 
    public func getPinnedTabBgColor(): Color 
    /*
     * 是否设置首行固定
     * 
     * 参数 pinnedTabView - true:设置，false:不设置  
     * 返回值 MagicScrollTabsModel - 指示器数据配置类
     */
    public func setPinnedTabView(pinnedTabView: Bool): MagicScrollTabsModel 
    /*
     * 判断是否设置首行固定
     *  
     * 返回值 Bool - true:设置，false:不设置  
     */	 
    public func isPinnedTabView(): Bool
    /*
     * 设置线条指示器线条宽度
     * 
     * 参数 strokeWidth - 线条宽度 
     * 返回值 MagicScrollTabsModel - 指示器数据配置类
     */
    public func setStrokeWidth(strokeWidth: Float64): MagicScrollTabsModel 
    /*
     * 获取线条指示器线条宽度
     *  
     * 返回值 Float64 - 线条宽度
     */	 
    public func getStrokeWidth(): Float64
    /*
     * 设置线条指示器线条颜色
     * 
     * 参数 strokeColor -  线条颜色
     * 返回值 MagicScrollTabsModel - 指示器数据配置类
     */
    public func setStrokeColor(strokeColor: Color): MagicScrollTabsModel 
    /*
     * 获取线条指示器线条颜色
     *  
     * 返回值 Color - 线条颜色
     */	 
    public func getStrokeColor(): Color
    /*
     * 设置线条指示器位置偏移，正数为下方，负数为上方，值为偏移比例
     * 
     * 参数 yOffset -  偏移比例
     * 返回值 MagicScrollTabsModel - 指示器数据配置类
     */
    public func setYOffset(yOffset: Float64): MagicScrollTabsModel
    /*
     * 获取线条指示器位置偏移比例
     *  
     * 返回值 Float64 - 线条指示器位置偏移比例
     */	 
    public func getYOffset(): Float64 
    /*
     * 设置线条指示器线条宽度
     * 
     * 参数 dividerWidth - 线条宽度 
     * 返回值 MagicScrollTabsModel - 指示器数据配置类
     */
    public func setDividerWidth(dividerWidth: Float64): MagicScrollTabsModel
    /*
     * 获取线条指示器线条宽度
     *  
     * 返回值 Float64 - 线条宽度
     */	 
    public func getDividerWidth(): Float64 
    /*
     * 设置线条指示器线条模式
     * 
     * 参数 dividerWidthMode - 线条模式 
     * 返回值 MagicScrollTabsModel - 指示器数据配置类
     */
    public func setDividerWidthMode(dividerWidthMode: DividerWidthMode): MagicScrollTabsModel
    /*
     * 获取线条指示器线条模式
     *  
     * 返回值 DividerWidthMode - 线条模式
     */	 
    public func getDividerWidthMode(): DividerWidthMode

    /*
     * 设置标题内容数组
     * 
     * 参数 titles - 标题内容数组  
     * 返回值 MagicScrollTabsModel - 指示器数据配置类
     */
    public func setTitles(titles: Array<String>): MagicScrollTabsModel
    /*
     * 获取标题内容数组
     *  
     * 返回值 Array<String> - 标题内容数组 
     */	 
    public func getTitles(): Array<String> 


   /*
     * 设置指示器的高度，单位 vp
     * 
     * 参数 height - 指示器高度
     * 返回值 MagicScrollTabsModel - 指示器数据配置类
     */
    public func setHeight(height: Float64): MagicScrollTabsModel

    /*
     * 获取指示器的高度
     * 
     * 返回值 Float64 - 指示器的高度
     */
    public func getHeight(): Float64

    /*
     * 设置指示器的背景颜色
     * 
     * 参数 backgroundColor - 指示器的背景颜色 
     * 返回值 MagicScrollTabsModel - 指示器数据配置类
     */
    public func setBackgroundColor(backgroundColor: Color): MagicScrollTabsModel 

    /*
     * 获取指示器的背景颜色
     * 
     * 返回值 Color - 指示器的背景颜色
     */
    public func getBackgroundColor(): Color

    /*
     * 获取控制器
     * 
     * 返回值 TabsController - 控制器
     */
    public func getTabsController(): ?TabsController

    /*
     * 设置页面触摸监听事件
     * 
     * 参数 onPageTouch - 页面触摸监听事件 
     * 返回值 MagicScrollTabsModel - 指示器数据配置类
     */
    public func setOnPageTouchListener(onPageTouch: (event: TouchEvent, currentIndex: Int32) -> Unit)： MagicScrollTabsModel

    /*
     * 触摸事件拦截
     * 
     * 参数 event -  触摸事件拦截事件
     * 参数 currentIndex -  当前页面索引
     */
    public func notifyTouch(event: TouchEvent, currentIndex: Int32)

    /*
     * 设置页面切换监听事件
     * 
     * 参数 callback -  也每年切换监听事件
     * 返回值 MagicScrollTabsModel - 指示器数据配置类
     */
    public func setChangeListener(callback: (index: Int64) -> Unit): MagicScrollTabsModel

    /*
     * 获取页面切换监听事件
     * 
     * 返回值 Unit
     */
    public func getChangeListener(): ?(index: Int64) -> Unit

}

// 文本字体动画
public enum TitleMode {
    | DEFAULT         //   默认，切换后文字状态修改
    | COLOR_FLIP      //   文字在过程过半后修改颜色
    | COLOR_GRADIENT  //  文字在过程中渐变颜色与大小
    | CLIP            //  通过两层文字剪切进行修改状态
}

// 指示器类型
public enum TabCursorType {
    | NONE          // 无
    | LINE          // 线条
    | BEZIER        // 贝塞尔曲线（暂不支持）
    | WRAP          // 胶囊状
    | TRIANGLE      // 三角形（暂不支持）
}

//线条模式
public enum DividerWidthMode {
    | MODE_MATCH_EDGE      // 自适应
    | MODE_WRAP_CONTENT    // 胶囊 
    | MODE_EXACTLY         // 短线  
}


```
### 11.2 MagicScrollTabsIndicator  Component API Description
```
@Component
public class  MagicScrollTabsIndicator {
    @State 
    var model: MagicScrollTabsModel  // 指示器数据配置了类
    @Link 
    var index: Int64                 //游标索引
    @State 
    var titles: Array<String>        //指示器内容数组

}
```
### 11.3 示例
```

import ohos.state_macro_manage.Entry
import ohos.state_macro_manage.Component
import ohos.state_macro_manage.State
import ohos.state_macro_manage.r
import ohos.state_macro_manage.Builder

@Entry
@Component
public class MagicSamplePinnedTab {
  private var initData: Array<String>
    = ["CUPCAKE", "DONUT", "ECLAIR", "GINGERBREAD", "HONEYCOMB", "ICE_CREAM_SANDWICH", "JELLY_BEAN", "KITKAT", "LOLLIPOP", "M", "NOUGAT"]
  @State var curData: ObservedArray<String> = ObservedArray<String>(this.initData)
  private var controller: TabsController = TabsController()

  @State var model: MagicScrollTabsModel = MagicScrollTabsModel().setController(this.controller)

  @State
  var index: Int64 = 0


  @Builder
   func buildButton(text: String, click: () -> Unit, auto: Bool) {
    Column() {
      Text(if(auto) {text} else {"不${text}"} ).fontSize(20)

      Flex(FlexParams()) {
      }.height(10).width(50)
      .border(width: 1.vp, color: Color(0x999999), radius: 5.vp )
      .backgroundColor(if(auto) {Color(0x66ff66) } else { Color.WHITE})
    }
    .backgroundColor(Color(0xeeeeee))
    .padding(10)
    .border( width: 2.vp, color: Color(0x999999), radius: 5.vp )
    .onClick({evt =>
      click()
    })
  }



  @Builder
   func numButton(num: Int64) {
    Column() {
      Text("${num}个").fontSize(16)
    }.backgroundColor(0xeeeeee)
    .padding(10)
    .border(width: 2.vp, color: Color(0x999999), radius: 5.vp )
    .onClick({evt =>
      this.curData = ObservedArray<String>(this.initData[0..num])
      this.model.setMaxNum(num)
      if (num <= this.index) {
        this.index = 0
      }
    })
  }

   @Builder
    func SquareText(idx: Int64) {
    Flex(FlexParams( direction: FlexDirection.Column, alignItems: ItemAlign.Center, justifyContent: FlexAlign.Center )) {
      Text("界面${idx}加载完成").fontSize(16).textAlign(TextAlign.Center)
    }
    .height(100.percent).width(100.percent)
    .padding(15)
  }

  @Builder
  func TabContentSimple(idx: Int64) {
    TabContent() {
      this.SquareText(idx)
    }
  }

  protected override func aboutToAppear():Unit {

    this.model
      .setWidth(px2vp(lpx2px(720.lpx).getOrThrow().value.px).getOrThrow().value)
      .setTitles(this.initData)
      .setPinnedTabView(true)
      .setAdjustMode(false)
      .setCursorType(TabCursorType.WRAP)
      .setHorizontalPadding(5.0)
      .setFillColor(Color.WHITE)
      .setUnselectedTextColor(Color.WHITE)
      .setSelectedTextColor(Color(0xff0000))
      .setBackgroundColor(Color(0xff0000))
      .setTitleMode(TitleMode.COLOR_GRADIENT)
      .setPinnedTabBgColor(Color(0xff0000))

  }

  func build() {
    Column(5) {
      Flex(FlexParams( direction: FlexDirection.Column, alignItems: ItemAlign.Start, justifyContent: FlexAlign.Start )) {
        Row(20 ) {
          this.buildButton("自动布局",{  =>
            this.model = this.model.setAdjustMode(!this.model.isAdjustMode())

          }, this.model.isAdjustMode())
          this.buildButton("固定首个tab", {  =>
            this.model = this.model.setPinnedTabView(!this.model.isPinnedTabView())

          }, this.model.isPinnedTabView())
        }

        Row(20 ) {
          this.numButton(3)
          this.numButton(4)
          this.numButton(5)
          this.numButton(8)
        }.margin( top: 5, bottom: 5 )
      }
      .width(100.percent).height(16.percent)

      MagicScrollTabsIndicator( index: this.index, model: this.model, titles: this.initData )
      Tabs(this.controller, Int32(this.index) ) {
        ForEach(this.curData, itemGeneratorFunc: {item: String, idx: Int64 =>
          this.TabContentSimple(idx)
        })
      }
      .width(100.percent)
      .height(60.percent)
      .onChange({index: Int32=>
        this.index = Int64(index)
      })
      .onTouch({event: TouchEvent =>
        this.model.notifyTouch(event, this.index)
      })
    }
    .width(100.percent)
    .height(100.percent)
    .backgroundColor(Color(0xeeeeee))
  }
}

```

## 12 titles 指示器

### 12.1 TitleModel class API Description
```
public class TitleModel {
    /*
     * 设置控制器
     * 
     * 参数 controller - 控制器
     * 返回值 CircleModel - 指示器数据配置类
     */
    public func setController(tabsController: ?TabsController): TitleModel

   /*
     * 设置指示器的高度，单位 vp
     * 
     * 参数 height - 指示器高度
     * 返回值 TitleModel - 指示器数据配置类
     */
    public func setHeight(height: Float64): TitleModel

    /*
     * 获取指示器的高度
     * 
     * 返回值 Float64 - 指示器的高度
     */
    public func getHeight(): Float64

    /*
     * 设置指示器的宽度
     * 
     * 参数 width - 指示器宽度
     * 返回值 TitleModel - 指示器数据配置类
     */
    public func setWidth(width: Float64): TitleModel

    /*
     * 获取指示器的宽度
     * 
     * 返回值 Float64 - 指示器的宽度
     */
    public func getWidth(): Float64

    /*
     * 设置指示器的背景颜色
     * 
     * 参数 backgroundColor - 指示器的背景颜色 
     * 返回值 TitleModel - 指示器数据配置类
     */
    public func setBackgroundColor(backgroundColor: Color): TitleModel 

    /*
     * 获取指示器的背景颜色
     * 
     * 返回值 Color - 指示器的背景颜色
     */
    public func getBackgroundColor(): Color

    /*
     * 获取控制器
     * 
     * 返回值 TabsController - 控制器
     */
    public func getTabsController(): ?TabsController

    /*
     * 设置页面触摸监听事件
     * 
     * 参数 onPageTouch - 页面触摸监听事件 
     * 返回值 TitleModel - 指示器数据配置类
     */
    public func setOnPageTouchListener(onPageTouch: (event: TouchEvent, currentIndex: Int32) -> Unit)： TitleModel

    /*
     * 触摸事件拦截
     * 
     * 参数 event -  触摸事件拦截事件
     * 参数 currentIndex -  当前页面索引
     */
    public func notifyTouch(event: TouchEvent, currentIndex: Int32)

    /*
     * 设置页面切换监听事件
     * 
     * 参数 callback -  也每年切换监听事件
     * 返回值 TitleModel - 指示器数据配置类
     */
    public func setChangeListener(callback: (index: Int64) -> Unit): TitleModel

    /*
     * 获取页面切换监听事件
     * 
     * 返回值 Unit
     */
    public func getChangeListener(): ?(index: Int64) -> Unit

    /*
     * 设置选中项点击监听事件
     * 
     * 参数 listener -  点击监听事件
     * 返回值 TitleModel - 指示器数据配置类
     */
    public func setOnCenterItemClickListener(listener: (position: Int64) -> Unit): TitleModel
    /*
     * 获取选中项点击监听事件
     *  
     * 返回值 (position: Int64) -> Unit - 选中项点击监听事件
     */	 
    public func getOnCenterItemClickListener(): ?(position: Int64) -> Unit
    /*
     * 设置底部直线颜色
     * 
     * 参数 footerColor - 底部直线颜色 
     * 返回值 TitleModel - 指示器数据配置类
     */
    public func setFooterColor(footerColor: Color): TitleModel
    /*
     * 获取底部直线颜色
     *  
     * 返回值 Color - 底部直线颜色
     */	 
    public func getFooterColor(): Color
    /*
     * 设置底部直线高度
     * 
     * 参数 footerLineHeight - 底部直线高度  
     * 返回值 TitleModel - 指示器数据配置类
     */
    public func setFooterLineHeight(footerLineHeight: Float64): TitleModel
    /*
     * 获取底部直线高度
     *  
     * 返回值 Float64 - 底部直线高度
     */	 
    public func getFooterLineHeight(): Float64 
    /*
     * 设置滑块高度
     * 
     * 参数 footerIndicatorHeight -  滑块高度
     * 返回值 TitleModel - 指示器数据配置类
     */
    public func setFooterIndicatorHeight(footerIndicatorHeight: Float64): TitleModel
    /*
     * 获取滑块高度
     *  
     * 返回值 Float64 - 滑块高度
     */	 
    public func getFooterIndicatorHeight(): Float64 
    /*
     * 设置文字区和滑块区间距
     * 
     * 参数  -  
     * 返回值 TitleModel - 指示器数据配置类
     */
    public func setFooterIndicatorPadding(footerIndicatorPadding: Float64): TitleModel 
    /*
     * 获取文字区和滑块区间距
     *  
     * 返回值 Float64 - 文字区和滑块区间距
     */	 
    public func getFooterIndicatorPadding(): Float64
    /*
     * 设置游标样式
     * 
     * 参数 indicatorStyle -  游标样式
     * 返回值 TitleModel - 指示器数据配置类
     */
    public func setFooterIndicatorStyle(indicatorStyle: IndicatorStyle): TitleModel
    /*
     * 获取游标样式
     *  
     * 返回值 IndicatorStyle - 游标样式
     */	 
    public func getFooterIndicatorStyle(): IndicatorStyle
    /*
     * 设置指示器线条位置
     * 
     * 参数 linePosition -  指示器线条位置
     * 返回值 TitleModel - 指示器数据配置类
     */
    public func setLinePosition(linePosition: LinePosition): TitleModel 
    /*
     * 获取指示器线条位置
     *  
     * 返回值 LinePosition - 指示器线条位置
     */	 
    public func getLinePosition(): LinePosition 
    /*
     * 设置选中字体颜色
     * 
     * 参数 selectedColor - 选中字体颜色 
     * 返回值 TitleModel - 指示器数据配置类
     */
    public func setSelectedColor(selectedColor: Color): TitleModel
    /*
     * 获取选中字体颜色
     *  
     * 返回值 Color - 选中字体颜色
     */	 
    public func getSelectedColor(): Color 

    /*
     * 设置字体大小
     * 
     * 参数 textSize - 字体大小 
     * 返回值 TitleModel - 指示器数据配置类
     */
    public func setTextSize(textSize: Float64): TitleModel
    /*
     * 获取字体大小
     *  
     * 返回值 Float64 - 字体大小
     */	 
    public func getTextSize(): Float64
    /*
     * 设置相邻 title 的间距
     * 
     * 参数 titlePadding -  相邻 title 的间距
     * 返回值 TitleModel - 指示器数据配置类
     */
    public func setTitlePadding(titlePadding: Float64): TitleModel 
    /*
     * 获取相邻 title 的间距
     *  
     * 返回值 Float64 - 相邻 title 的间距
     */	 
    public func getTitlePadding(): Float64
    /*
     * 设置文字区域和顶部的间距
     * 
     * 参数 topPadding - 文字区域和顶部的间距
     * 返回值 TitleModel - 指示器数据配置类
     */
    public func setTopPadding(topPadding: Float64): TitleModel 
    /*
     * 获取文字区域和顶部的间距
     *  
     * 返回值 Float64 - 文字区域和顶部的间距
     */	 
    public func getTopPadding(): Float64 

}

// 指示器样式
public enum IndicatorStyle {
    | NONE           // 无
    | TRIANGLE       // 三角形 （暂不支持）
    | UNDERLINE      // 线条
}

// 线条位置
public enum LinePosition {
    | BOTTOM    // 底部
    | TOP       //上部

}
```
### 12.2 TitleIndicator  Component API Description
```
@Component
public class TitleIndicator {
    @Link
    var itemIndex: Int64   // 游标索引

    @State
    var model: TitleModel  // 指示器数据配置类

    @State
    var titles: Array<String>  // 指示器内容数组
  
}
```
### 12.3 示例
```
import ohos.state_macro_manage.*
import ohos.state_manage.*

@Entry
@Component
public class TitlesSampleStyled {
  var tabsController: TabsController = TabsController()
  @State
  var model: TitleModel = TitleModel().setController(this.tabsController)
  var titles: Array<String> = ["This", "Is", "A", "Test"]
  @State
  var index: Int64 = 0

  @Builder
  func makeTabContent(idx: Int64) {
    TabContent() {
      Stack() {
        Text(this.calcText(this.titles[idx])).fontSize(68).fontColor(0x777777).margin( right: 8, left: 8 )
      }.width(100.percent).height(100.percent)
    }.width(100.percent).height(100.percent)
  }

  func build() {
    Flex(FlexParams( direction: FlexDirection.Column, alignItems: ItemAlign.Center, justifyContent: FlexAlign.Center )) {
      TitleIndicator(titles: this.titles, itemIndex: this.index, model: this.model )
      Tabs(this.tabsController ) {
        this.makeTabContent(0)
        this.makeTabContent(1)
        this.makeTabContent(2)
        this.makeTabContent(3)
      }
      .width(100.percent)
      .height(100.percent)
      .onChange({index=>
        this.index = Int64(index)
      })
      .barHeight(0)
      .onTouch({event: TouchEvent =>
        this.model.notifyTouch(event, this.index)
      })
    }.width(100.percent).height(100.percent)
  }

  protected override func aboutToAppear(): Unit {
    this.model
      .setBackgroundColor(Color(0x18FF0000))
      .setFooterColor(Color(0xFFAA2222))
      .setFooterIndicatorHeight(3.0)
      .setFooterIndicatorStyle(IndicatorStyle.UNDERLINE)
      .setSelectedColor(Color(0xFF000000))
      .setFooterLineHeight(1.0)
  }

  func calcText(text: String): String {
    var arr: Array<String> = Array<String>(20, item: text)
    return String.join(arr)
  }
}
```


## 13 三角指示器

### 13.1 TriangularModel class API Description

```
public class TriangularModel {
    /*
     * 设置控制器
     * 
     * 参数 controller - 控制器
     * 返回值 TriangularModel - 指示器数据配置类
     */
    public func setController(controller: ?TabsController): TriangularModel

    /*
     * 设置指示器的高度，单位 vp
     * 
     * 参数 height - 指示器高度
     * 返回值 TriangularModel - 指示器数据配置类
     */
    public func setHeight(height: Float64): TriangularModel

    /*
     * 获取指示器的高度
     * 
     * 返回值 Float64 - 指示器的高度
     */
    public func getHeight(): Float64

    /*
     * 设置指示器的宽度
     * 
     * 参数 width - 指示器宽度
     * 返回值 TriangularModel - 指示器数据配置类
     */
    public func setWidth(width: Float64): TriangularModel

    /*
     * 获取指示器的宽度
     * 
     * 返回值 Float64 - 指示器的宽度
     */
    public func getWidth(): Float64

    /*
     * 设置指示器的背景颜色
     * 
     * 参数 backgroundColor - 指示器的背景颜色 
     * 返回值 TriangularModel - 指示器数据配置类
     */
    public func setBackgroundColor(backgroundColor: Color): TriangularModel 

    /*
     * 获取指示器的背景颜色
     * 
     * 返回值 Color - 指示器的背景颜色
     */
    public func getBackgroundColor(): Color

    /*
     * 获取控制器
     * 
     * 返回值 TabsController - 控制器
     */
    public func getTabsController(): ?TabsController

    /*
     * 设置页面触摸监听事件
     * 
     * 参数 onPageTouch - 页面触摸监听事件 
     * 返回值 TriangularModel - 指示器数据配置类
     */
    public func setOnPageTouchListener(onPageTouch: (event: TouchEvent, currentIndex: Int32) -> Unit)： TriangularModel

    /*
     * 触摸事件拦截
     * 
     * 参数 event -  触摸事件拦截事件
     * 参数 currentIndex -  当前页面索引
     */
    public func notifyTouch(event: TouchEvent, currentIndex: Int32)

    /*
     * 设置页面切换监听事件
     * 
     * 参数 callback -  也每年切换监听事件
     * 返回值 TriangularModel - 指示器数据配置类
     */
    public func setChangeListener(callback: (index: Int64) -> Unit): TriangularModel

    /*
     * 获取页面切换监听事件
     * 
     * 返回值 Unit
     */
    public func getChangeListener(): ?(index: Int64) -> Unit

    /*
     * 获取线条高度
     *  
     * 返回值 Float64 - 线条高度
     */	 
    public func getLineHeight(): Float64 
    /*
     * 设置线条高度
     * 
     * 参数 lineHeight -  线条高度
     * 返回值 TriangularModel - 指示器数据配置类
     */
    public func setLineHeight(lineHeight: Float64): TriangularModel
    /*
     * 获取线条颜色
     *  
     * 返回值 Color - 线条颜色
     */	 
    public func getLineColor(): Color
    /*
     * 设置线条颜色
     * 
     * 参数 lineColor -  线条颜色
     * 返回值 TriangularModel - 指示器数据配置类
     */
    public func setLineColor(lineColor: Color): TriangularModel 

}
```

### 13.2 TriangularIndicator  Component API Description

```
@Component
public class TriangularIndicator {
    @State var 
    model: TriangularModel // 指示器数据配置类
    @Link 
    var itemIndex: Int64   // 游标索引
    @State 
    var count: Int64      // 指示器数量
}
```

### 13.3 示例

```
import ohos.state_macro_manage.Entry
import ohos.state_macro_manage.Component
import ohos.state_macro_manage.State
import ohos.state_macro_manage.r
import ohos.state_macro_manage.Builder
import ohos.hilog.Hilog

@Entry
@Component
public class TriangularSampleIndicator {
  private var data: Array<String> = ["CUPCAKE", "DONUT", "ECLAIR", "GINGERBREAD", "NOUGAT", "DONUT"]
  private var controller: TabsController = TabsController()
  @State var model: TriangularModel = TriangularModel().setController(this.controller)
  @State var itemIndex: Int64 = 0

  protected override func aboutToAppear():Unit {
    this.model
      .setReverse(true)
      .setLineHeight(4.0)
      .setTriangleHeight(10.0)
      .setLineColor(Color(0xe94220))
      .setBackgroundColor(Color(0xeeeeee))
      .setChangeListener({itemIndex: Int64 =>
        Hilog.error(0,"", "change page to ${this.data[itemIndex]}")
      })
  }

  @Builder func SquareText(idx: Int64) {
    Flex(FlexParams( direction: FlexDirection.Column, alignItems: ItemAlign.Center, justifyContent: FlexAlign.Center )) {
      Text(this.data[idx]).fontSize(30).textAlign(TextAlign.Center)
    }.height(100.percent).width(100.percent)
    .padding(15)
  }

  @Builder func TabContentSample(idx: Int64) {
    TabContent() {
      this.SquareText(idx)
    }
  }

  func build() {
    Column() {
      TriangularIndicator( itemIndex: this.itemIndex, count: this.data.size, model: this.model )
      Tabs( this.controller, Int32(this.itemIndex) ) {
        this.TabContentSample(0)
        this.TabContentSample(1)
        this.TabContentSample(2)
        this.TabContentSample(3)
        this.TabContentSample(4)
        this.TabContentSample(5)
      }
      .onChange({index =>
        this.itemIndex = Int64(index)
      })
      .barWidth(0)
      .onTouch({event: TouchEvent =>
        this.model.notifyTouch(event, this.itemIndex)
      })
    }.padding(top: 40 )
    .backgroundColor(Color(0xeeeeee))
  }
}
```