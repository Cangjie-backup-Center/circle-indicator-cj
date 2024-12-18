/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package circleindicator.indicators

import ohos.state_macro_manage.*
import std.collection.ArrayList

@Component
public class LineIndicator {
    @State
    var model: LineModel = LineModel(Option<TabsController>.None)
    @State
    var arr: Array<Int64> = []
    var startX: Float64 = 0.0
    @State
    var indicatorOffset: Float64 = 0.0
    var timeoutId: Timer = Timer.once(Duration.millisecond, {=>})

    @State
    var offset: Float64 = 0.0

    @Link @Watch[onIndexChange]
    var itemIndex: Int32 = 0
    func onIndexChange() {
        this.timeoutId.cancel()
        this.reset();
    }
    @State @Watch[onCountChange]
    var count: Int32 = 0
    func onCountChange() {
        this.arr = Array<Int64>(Int64(this.count), { i: Int64 => i + 1})
    }


    protected override func aboutToAppear() {
        this.model.setOnPageTouchListener({event: TouchEvent, currentIndex: Int32 =>
            this.onIndicatorTouch(event, currentIndex);
        })
        this.onCountChange()
        Hilog.error(0,"1","1----${this.arr}")
    }

    func onIndicatorTouch(event: TouchEvent, currentIndex: Int32) {
        let startX = this.startX
        this.offset = 0.0
        match (event.eventType) {
        	case TouchType.Down => this.startX = event.touches[0].x
            case TouchType.Move =>
                this.offset = event.touches[0].x - startX
                if ((this.offset >= 0.0 && currentIndex > 0) || (this.offset <= 0.0 && currentIndex < this.count - 1)) {
                    this.indicatorOffset = this.offset
                }
            case TouchType.Up =>
                this.timeoutId = Timer.once(Duration.millisecond * 750, { =>
                    this.offset = 0.0
                    this.reset()
                })
            case _ =>()
        }


    }

    func reset() {
        this.indicatorOffset = 0.0
        this.model.getChangeListener()(this.itemIndex)

    }

    func build() {
        Flex(FlexParams(
                alignItems: ItemAlign.Center,
                justifyContent: if(this.model.isCentered()) {FlexAlign.Center }else { FlexAlign.Start }
             )) {
            Stack(Alignment.Start ) {
                Row() {
                    ForEach(this.arr, {item: Int64, _: Int64 =>
                        if (item != 1) {
                            Flex(FlexParams()) {}.width(this.model.getMargin())
                        }
                        Text("")
                          .backgroundColor(this.model.getUnselectedColor())
                          .width(this.model.getLineWidth())
                          .height(this.model.getStrokeWidth())

                        })
                }

                Flex(FlexParams( alignItems: ItemAlign.Center, justifyContent: FlexAlign.Center )) {
                  Text("")
                    .backgroundColor(this.model.getSelectedColor())
                    .width(100.percent)
                    .height(100.percent)
                }
                .width(this.model.getLineWidth())
                .height(this.model.getStrokeWidth())
                .offset(
                    x: (if(this.model.isAnimation()) {
                        ((this.model.getLineWidth() + this.model.getMargin()) * (Float64(this.itemIndex) - this.indicatorOffset / 480.0))
                    } else {
                        (this.model.getLineWidth() + this.model.getMargin()) * Float64(this.itemIndex)
                    }) ,
                    y: 0.0
                )
            }
    }
    .height(this.model.getHeight())
    .width(this.model.getWidth())
    .backgroundColor(this.model.getBackgroundColor())
    }
}
