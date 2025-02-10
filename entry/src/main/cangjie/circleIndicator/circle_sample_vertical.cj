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
public class CircleSampleVertical {
  private var text: Array<String> = ["CUPCAKE", "DONUT", "ECLAIR", "GINGERBREAD",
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
      .setCentered(true)
      .setRadius(8.0)
      .setOrientation(Orientation.VERTICAL) //设置垂直方向
      .setBackgroundColor(Color(0xdddddd))
      .setWidth(72.0)
      .setHeight(500.0)
    this.count = this.text.size
  }

  func build() {
    Row() {
        Row() {
             Tabs(this.controller, Int32(this.itemIndex)) {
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
              .vertical(true)

              .onChange({ index=>
                this.itemIndex = Int64(index)
              })
              .onTouch({event: TouchEvent =>
                this.model.notifyTouch(event, this.itemIndex)
              })
         }.width(90.percent).height(100.percent)

        Row() {
            CircleIndicator(itemIndex: this.itemIndex, model: this.model, count: this.count )
        }.width(10.percent).height(100.percent)

    }
    .width(100.percent)
    .height(100.percent)
    .backgroundColor(Color(0xffc0cb))
  }
}