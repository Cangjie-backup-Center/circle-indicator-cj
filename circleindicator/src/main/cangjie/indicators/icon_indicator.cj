/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package circleindicator.indicators

import ohos.state_macro_manage.*

@Component
public class IconIndicator {
    @State
    var model: IconModel = IconModel()
    @Link
    @Watch[itemIndexChange]
    var itemIndex: Int64 = 0
    func itemIndexChange() {
        if(let Some(listener) <- this.model.getChangeListener()) {
            listener(this.itemIndex)
        }

    }
    @State
    var iconItems: ObservedArray<IconItem> = ObservedArray<IconItem>()

    private var startX: Float64 = 0.0
    private var indicatorOffset: Float64 = 0.0
    var isMove: Int64 = 0 // 0 停止  1左  2右

    protected override func aboutToAppear(): Unit {
        this.model = this.model.setController(Option<TabsController>.None)
        let margin: Float64 = (this.model.getWidth() - this.model.getSize() * Float64(this.iconItems.size)) / Float64(this.iconItems.size - 1)
        if(this.model.getMargin() > margin) {
            this.model.setMargin(margin)
        }
        this.model.setOnPageTouchListener({event: TouchEvent, currentIndex: Int64 =>
            this.onIndicatorTouch(event, currentIndex);
        })
    }

    func onIndicatorTouch(event: TouchEvent, currentIndex: Int64) {
        var newCurrentIndex: Int64 = currentIndex
        let startX: Float64 = this.startX
        var offset: Float64 = 0.0

        match (event.eventType) {
        	case TouchType.Down =>
                this.startX = event.touches[0].x
        	case TouchType.Move =>
                offset = event.touches[0].x - startX
                if (offset <= 0.0) {
                    this.isMove = 2
                } else {
                    this.isMove = 1
                }
                if ((offset >= 0.0 && newCurrentIndex > 0) || (offset <= 0.0 && newCurrentIndex < this.iconItems.size - 1)) {
                    this.indicatorOffset = offset
                }
        	case TouchType.Up =>
                if (this.indicatorOffset >= this.model.getWidth() / 2.0 && newCurrentIndex > 0) {
                    newCurrentIndex--
                }
                else if (this.indicatorOffset <= -this.model.getWidth() / 2.0 && newCurrentIndex < this.iconItems.size - 1) {
                    newCurrentIndex++
                }
                this.model.getTabsController()?.changeIndex(Int32(newCurrentIndex))
                this.itemIndex = newCurrentIndex
                offset = 0.0
                this.indicatorOffset = offset
                this.isMove = 0

                if (this.model.getChangeListener().isSome()) {
                    this.model.getChangeListener()()(currentIndex)
                }
        	case _ => ()
        }

    }

    func build() {
        Flex(FlexParams(direction: FlexDirection.Column, alignItems: ItemAlign.Center, justifyContent: FlexAlign.Center)
        ) {
            Row(this.model.getMargin()) {
                ForEach(this.iconItems,
                    itemGeneratorFunc: {
                    item: IconItem, idx: Int64 => if (idx == this.itemIndex) {
                        Image(item.selected()).width(this.model.getSize()).height(this.model.getSize())
                        .onClick({ evt =>
                            if(let Some(controller) <- this.model.getTabsController()) {
                                controller.changeIndex(Int32(item.index))
                            }
                            this.itemIndex = item.index
                            if (item.index == 0) {
                                this.model.getChangeListener()()(item.index)
                            }
                        })
                    } else {
                        Image(item.normal()).width(this.model.getSize()).height(this.model.getSize())
                        .onClick({ evt =>
                            if(let Some(controller) <- this.model.getTabsController()) {
                                controller.changeIndex(Int32(item.index))
                            }
                            this.itemIndex = item.index
                        })
                    }
                })
            }.width(
                this.model.getSize() * Float64(this.iconItems.size) + this.model.getMargin() * Float64(this.iconItems.size - 1)
            )
        }.width(this.model.getWidth()).backgroundColor(this.model.getBackgroundColor()).height(this.model.getHeight())
    }
}
