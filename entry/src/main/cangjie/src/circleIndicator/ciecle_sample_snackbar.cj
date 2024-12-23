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
public class CircleSampleSnackbar {
    private let text: Array<String> = ["1", "2", "3", "4", "5"]
    private var controller: TabsController = TabsController()
    @State
    var model: CircleModel = CircleModel().setController(this.controller)
    @State
    var itemIndex: Int64 = 0
    @State
    var count: Int64 = 0
    @State
    var flag: Bool = false
    @State
    var snackbar: String = "Snackbar"
    @State
    var scaleValue: Float64 = 0.0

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

    @Builder
    func Snackbar(flag: Bool, snackbar: String) {
        if (this.flag == true) {
            Flex(FlexParams(justifyContent: FlexAlign.Center)) {
                Text(snackbar).fontSize(25).width(100.percent).height(100.percent).fontColor(Color(0xffffff))
            }.width(100.percent).height(10.percent).backgroundColor(Color(0x373337)).translate(x: this.scaleValue * -0.5,
                y: this.scaleValue * -70.0, z: this.scaleValue).onAppear(
                {
                => animateTo(
                    AnimateParam(
                        duration: 500,
                        delay: 10,
                        onFinish: {
                            => Timer.once(Duration.millisecond * 2000, {
                                => this.scaleValue = 0.0
                            })
                        },
                    ),
                    {
                        => this.scaleValue = 1.0
                    }
                )
            })
        }
    }
    protected override func aboutToAppear(): Unit {
        this.model.setUnselectedColor(Color(0xf5eff5)).setWidth(130.0) //总体宽度
            .setHeight(50.0) //总体高度
            .setMargin(10.0).
            setBackgroundGradient(true) //背景渐变
            .setScale(true) //放大缩小
            .setFillColor(Color(0xffffff)).setUnselectedColor(Color(0x555555))

        this.count = this.text.size
    }

    func build() {
        Column() {
            Row() {
                Button("TOGGLE SNACKBAR").shape(ShapeType.Normal).fontSize(15).width(200).height(50).backgroundColor(
                    Color(0x555555)).borderRadius(5).onClick({
                    evt => this.flag = true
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

            if (this.flag == true) {
                Column() {
                    CircleIndicator(itemIndex: this.itemIndex, model: this.model, count: this.count)
                }.translate(x: this.scaleValue * -0.5, y: this.scaleValue * -70.0, z: this.scaleValue).onAppear(
                    {
                    => animateTo(
                        AnimateParam(duration: 500, delay: 10,
                            onFinish: {
                            => Timer.once(
                                Duration.millisecond * 2000,
                                {
                                    =>
                                    this.scaleValue = 0.0
                                    this.flag = false
                                }
                            )
                        },),
                        {
                            => this.scaleValue = 1.0
                        }
                    )
                })
            } else {
                CircleIndicator(itemIndex: this.itemIndex, model: this.model, count: this.count)
            }

            if (this.flag == true) {
                this.Snackbar(this.flag, "Snackbar")
            } else {
                this.Snackbar(false, "Snackbar")
            }
        }.width(100.percent).height(100.percent).backgroundColor(Color(0xffc0cb))
    }
}
