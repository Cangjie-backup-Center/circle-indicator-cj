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
public class CircleSampleDefault {
    private let text: Array<String> = ["CUPCAKE", "DONUT", "ECLAIR", "GINGERBREAD",
    "HONEYCOMB", "ICE_CREAM_SANDWICH", "JELLY_BEAN", "KITKAT", "LOLLIPOP", "M", "NOUGAT"]
    private var controller: TabsController = TabsController()
    @State var model: CircleModel= CircleModel().setController(this.controller)
    @State var model2: CircleModel= CircleModel().setController(this.controller)
    @State var model1: CircleModel= CircleModel().setController(this.controller)
    @State var model3: CircleModel= CircleModel().setController(this.controller)
    @State var itemIndex: Int64 = 0
    @State var count: Int64 = 0

    @Builder
    func SquareText(index: Int64) {
        Flex(FlexParams( direction: FlexDirection.Column, alignItems: ItemAlign.Center, justifyContent: FlexAlign.Center )) {
            Text(this.text[index]).fontSize(40).textAlign(TextAlign.Center)
        }
        .height(100.percent)
        .width(100.percent)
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
          .setUnselectedColor(Color(0xf5eff5))
          .setBackgroundColor(Color(0xffc0cb))
          .setFillColor(Color.RED)
          .setStrokeColor(Color.RED)
          .setWidth(230.0) //总体宽度
          .setHeight(50.0) //总体高度
          .setRadius(15.0)
          .setMargin(5.0)
          .setSnap(true) //移动轨迹

        this.model2 //旋转的矩形
          .setUnselectedColor(Color(0x817c81)) //矩形背景色
          .setFillColor(Color.RED)
          .setBackgroundColor(Color(0xffc0cb))
          .setWidth(230.0) //总体宽度
          .setHeight(50.0) //总体高度
          .setRectangle(true) //是否矩形
          .setItemWidth(10.0) //矩形宽度
          .setItemHeight(10.0) //矩形高度
          .setRotate(true) //开启旋转

        this.model3 //设置移动轨迹
          .setMargin(5.0) //间隔
          .setRadius(15.0) //圆形弧度
          .setWidth(230.0)
          .setHeight(50.0)
          .setBorderLines(true) //是否显示变框线
          .setStrokeColor(Color(0x336699)) //边框线颜色
          .setBackgroundColor(Color(0xffc0cb))

        this.count = this.text.size
    }

    func build() {
        Column() {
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
          }
          .width(100.percent).height(70.percent)
          .onChange({ index=>
            this.itemIndex = Int64(index)
             Hilog.error(0,"","1---${this.itemIndex}")
          })
          .onTouch({event: TouchEvent =>
            this.model.notifyTouch(event, this.itemIndex)
          })

          CircleIndicator( itemIndex: this.itemIndex, model: this.model, count: this.count )
          CircleIndicator( itemIndex: this.itemIndex, model: this.model2, count: this.count )
          CircleIndicator( itemIndex: this.itemIndex, model: this.model3, count: this.count )
        }
        .width(100.percent)
        .height(100.percent)
        .backgroundColor(Color(0xffc0cb))
    }
}