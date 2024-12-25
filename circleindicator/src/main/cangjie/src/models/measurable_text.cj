/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package circleindicator.models

import ohos.state_macro_manage.*

@Component
public class MeasurableText {
    var scroller: Scroller = Scroller()
    @State
    @Watch[onTextChange]
    var model: MeasurableTextModel = MeasurableTextModel()
    @Prop
    @Watch[onTextChange]
    var text: String
    private var measured: Bool = false
    @State
    var textWidth: Float64 = 0.0
    @State
    var textHeight: Float64 = 0.0

    func build() {
        Stack() {
            Scroll(this.scroller) {
                Row() {
                    Flex(FlexParams()).width(100.percent).height(100.percent)
                    Stack() {
                        Text(this.text).fontSize(this.model.getFontSize()).fontWeight(this.model.getFontWeight()).
                            fontColor(this.model.getTextColor()).fontFamily(this.model.getFontFamily()).opacity(
                            this.model.getCenterOffset())
                        Text(this.text).fontSize(this.model.getFontSize()).fontWeight(this.model.getFontWeight()).
                            fontColor(this.model.getSelectedColor()).fontFamily(this.model.getFontFamily()).opacity(
                            1.0 - this.model.getCenterOffset())
                    }
                }
            }.enabled(false).scrollable(ScrollDirection.Horizontal).height(evaluateTextHeight(this.model.getFontSize())).
                width(this.textWidth).backgroundColor(this.model.getBackgroundColor()).onScroll(
                {
                _ => if (!this.measured) {
                    this.scroller.scrollTo(xOffset: 100.percent, yOffset: 0.percent)
                }
            }).onScrollEnd(
                {
                => if (this.textWidth != this.scroller.currentOffset().xOffset) {
                    this.textWidth = this.scroller.currentOffset().xOffset
                    this.measured = true
                    this.model.getMeasuredListener()(this.model.key, this.textWidth,
                        evaluateTextHeight(this.model.getFontSize()))
                }
            }).scrollBar(BarState.Off)
        }.enabled(false)
    }

    func onTextChange() {
        this.scroller.scrollTo(xOffset: 360, yOffset: 0, //xOffset设为100%只有第一次有效，之后只能设一个极大坐标来滑到新的终点
            )
    }
}

public class MeasurableTextModel {
    var fontSize: Float64 = 15.0
    var fontWeight: FontWeight = FontWeight.Normal
    var textColor: Color = Color(0xff0000)
    var selectedColor: Color = Color(0xff0000)
    var backgroundColor: Color = Color.WHITE
    var fontFamily: String = "sans-serif"
    var centerOffset: Float64 = 0.0
    var measuredListener: (key: Int64, width: Float64, height: Float64) -> Unit = {key: Int64, width: Float64, height: Float64 =>}
    var key: Int64 = 0

    public func setFontSize(fontSize: Float64): MeasurableTextModel {
        this.fontSize = fontSize
        return this
    }

    public func getFontSize(): Float64 {
        return this.fontSize
    }

    public func setFontWeight(fontWeight: FontWeight): MeasurableTextModel {
        this.fontWeight = fontWeight
        return this
    }

    public func getFontWeight(): FontWeight {
        return this.fontWeight
    }

    public func setTextColor(textColor: Color): MeasurableTextModel {
        this.textColor = textColor
        return this
    }

    public func getTextColor(): Color {
        return this.textColor
    }

    public func setSelectedColor(selectedColor: Color): MeasurableTextModel {
        this.selectedColor = selectedColor
        return this
    }

    public func getSelectedColor(): Color {
        return this.selectedColor
    }

    public func setBackgroundColor(backgroundColor: Color): MeasurableTextModel {
        this.backgroundColor = backgroundColor
        return this
    }

    public func getBackgroundColor(): Color {
        return this.backgroundColor
    }

    public func setFontFamily(fontFamily: String): MeasurableTextModel {
        this.fontFamily = fontFamily
        return this
    }

    public func getFontFamily(): String {
        return this.fontFamily
    }

    public func setCenterOffset(centerOffset: Float64): MeasurableTextModel {
        this.centerOffset = max(min(centerOffset, 1.0), 0.0)
        return this
    }

    public func getCenterOffset() {
        return this.centerOffset
    }

    public func setMeasuredListener(measuredListener: (key: Int64, width: Float64, height: Float64) -> Unit, key: Int64): MeasurableTextModel {
        this.measuredListener = measuredListener
        this.key = key
        return this
    }

    public func getMeasuredListener(): (key: Int64, width: Float64, height: Float64) -> Unit {
        return this.measuredListener
    }
}
