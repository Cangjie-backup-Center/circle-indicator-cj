/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package ohos_app_cangjie_entry.circleIndicator

import ohos.state_macro_manage.Entry
import ohos.state_macro_manage.Component
import ohos.state_macro_manage.State
import ohos.state_macro_manage.r
import ohos.state_macro_manage.Builder
import ohos.hilog.Hilog


@Entry
@Component
public class CircleSampleDynamicAdapter {
    @State var text: ObservedArrayList<String> = ObservedArrayList<String>([" "])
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
        this.model.setUnselectedColor(Color(0xf5eff5)).setWidth(160.0) //总体宽度
            .setHeight(50.0) //总体高度
            .setMargin(10.0).
            setBackgroundGradient(true) //背景渐变
            .setScale(true) //放大缩小
            .setBackgroundColor(Color(0xffc0cb))

        this.count = this.text.size
    }

    func build() {
        Column() {
            Row() {
                Button("remove").shape(ShapeType.Normal).fontSize(20).fontWeight(W500).width(100).height(50).
                    backgroundColor(Color(0x555555)).borderRadius(5).onClick(
                    {
                        evt =>
                        if (this.text.size > 1) {
                            this.text.remove(this.text.size - 1)
                        }
                        this.count = this.text.size
                        if (this.itemIndex == this.count && this.itemIndex != 0) {
                            this.itemIndex = this.itemIndex - 1
                        }
                    }
                )
                Button("add").shape(ShapeType.Normal).fontSize(20).fontWeight(W500).width(100).height(50).backgroundColor(
                    Color(0x555555)).borderRadius(5).margin(left: 80).onClick(
                    {
                        evt =>
                        this.text.append(" ")
                        this.count = this.text.size
                    }
                )
            }

            Tabs(this.controller, Int32(this.itemIndex)) {
                ForEach(this.text, itemGeneratorFunc: {
                    item  : String, index: Int64 => this.TabContentSimple(index)
                })
            }.width(100.percent).height(70.percent).onChange({
                index => this.itemIndex = Int64(index)
            }).onTouch({
                event: TouchEvent => this.model.notifyTouch(event, this.itemIndex)
            })
            CircleIndicator(itemIndex: this.itemIndex, model: this.model, count: this.count)
        }.width(100.percent).height(100.percent).backgroundColor(Color(0xffc0cb))
    }
}
