/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package circleindicator.indicators

import ohos.state_macro_manage.*

@Component
public class ScrollTabsIndicator {
    @State var model: ScrollTabsModel = ScrollTabsModel()
    @State var titles: Array<String> = []
    @Link @Watch[itemIndexChange] var itemIndex: Int64 = 0
    var scroller: Scroller = Scroller()
    private var startX: Float64 = 0.0
    private var indicatorOffset: Float64 = 0.0

    func itemIndexChange(): Unit {
        if(let Some(controller) <- this.model.getTabsController()) {
            controller.changeIndex(Int32(this.itemIndex))
            Hilog.error(0,"","1---${this.itemIndex}")
        }

        if (this.model.getChangeListener().isSome()) {
            this.model.getChangeListener()()(this.itemIndex)
            Hilog.error(0,"","2---${this.itemIndex}")
        }
        this.scroller.scrollTo(
            xOffset: (-this.model.getWidth() / 2.0) + (Float64(this.itemIndex) + 0.5) * (this.model.getTextWidth() + (if(this.model.hasIcon()) {this.model.getIconSize() } else { 0.0} ) + (if(this.model.isShowDivider()) { this.model.getDividerHeight()}else {0.0 })),
            yOffset: 0.0,
        )
    }

    func onIndicatorTouch(event: TouchEvent, index: Int64) {
        let startX: Float64 = this.startX
        var offset: Float64 = 0.0

        match(event.eventType) {
            case TouchType.Down =>
                this.startX = event.touches[0].x
            case TouchType.Move =>
                offset = event.touches[0].x - startX
                if ((offset >= 0.0 && index > 0) || (offset <= 0.0 && index < this.titles.size - 1)) {
                    this.indicatorOffset = offset
                }
            case TouchType.Up =>
                offset = 0.0
                this.indicatorOffset = offset
                this.model.getTabsController()?.changeIndex(Int32(this.itemIndex))
                this.itemIndex = index
            case _=>()
        }

    }

    protected override func aboutToAppear(): Unit {
        if(this.titles.size != 0 && this.model.getIcons().size != 0 && (this.titles.size != this.model.getIcons().size)) {
            if(this.titles.size > this.model.getIcons().size) {
                 this.titles = this.titles[0..this.model.getIcons().size]
            }
        }
        this.model.setOnPageTouchListener({event: TouchEvent, currentIndex: Int64 =>
            this.onIndicatorTouch(event, currentIndex);
        })
    }

    func build() {
        Column() {
            Scroll(this.scroller) {
                Column() {
                    Row() {
                        ForEach(this.titles, itemGeneratorFunc: {item: String, idx: Int64 =>
                            Stack() {
                                Row() {
                                    if (this.model.hasIcon()) {
                                        Image(if((idx == this.itemIndex)) {
                                              this.model.getIcons()[idx].selected()
                                        }else {
                                            this.model.getIcons()[idx].normal()
                                        })
                                        .width(this.model.getIconSize())
                                        .height(this.model.getIconSize())
                                    }


                                    Text(item)
                                    .fontSize(if(idx == this.itemIndex) {
                                          this.model.getSelectedTextSize()
                                    }else {
                                         this.model.getUnselectedTextSize()
                                    })
                                    .width(this.model.getTextWidth())
                                    .height(this.model.getTextHeight())
                                    .fontColor(if(idx == this.itemIndex) {
                                         this.model.getSelectedTextColor()
                                    } else {
                                          this.model.getUnselectedTextColor()
                                    })
                                    .textAlign(TextAlign.Center)
                                    if (this.model.isShowDivider() == true && idx != this.titles.size - 1) {
                                        Divider()
                                        .strokeWidth(this.model.getDividerHeight())
                                        .color(this.model.getDividerColor())
                                        .vertical(true)
                                        .height(this.model.getTextHeight() - 10.0)
                                        .opacity(0.3)
                                    }
                                }
                                Flex(FlexParams(direction:FlexDirection.Column,justifyContent:FlexAlign.SpaceBetween)){
                                Rect()
                                .fill(if(this.model.isCursorUp()&&this.itemIndex == idx) {
                                    this.model.getCursorColor()
                                }else {
                                    Color.WHITE
                                })
                                .height(this.model.getCursorHeight())
                                .width(this.model.getCursorWidth() + (if(this.model.hasIcon()) { this.model.getIconSize()}else { 0.0}))
                                Rect()
                                .fill(if(!this.model.isCursorUp()&&this.itemIndex == idx) {this.model.getCursorColor()}else {Color.WHITE})
                                .height(this.model.getCursorHeight())
                                .width(this.model.getCursorWidth() + (if(this.model.hasIcon()) { this.model.getIconSize()} else { 0.0 }))
                                .enabled(false)
                            }
                          }.onClick({evt =>
                                    Hilog.error(0,"","3---${this.itemIndex}")
                                    this.itemIndex = idx
                                    this.model.getClickListener()(this.itemIndex)
                                })
                        })
                    }.backgroundColor(this.model.getBackgroundColor())
                }
            }.scrollable(ScrollDirection.Horizontal).scrollBar(BarState.On)

            if (this.model.isShowDivider() == false && this.model.isCursorUp() == false) {
                Divider().strokeWidth(this.model.getDividerHeight()).color(this.model.getDividerColor())
                .width((if(this.model.hasIcon()) { this.model.getIconSize()} else { 0.0 } + this.model.getCursorWidth()) * Float64(this.titles.size)
                + if(this.model.isShowDivider()) { this.model.getDividerHeight() * Float64(this.titles.size - 1)} else { 0.0 })
            }
        }.height(this.model.getHeight()).width(this.model.getWidth())

    }


}