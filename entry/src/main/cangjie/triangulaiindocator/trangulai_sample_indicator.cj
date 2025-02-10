/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package ohos_app_cangjie_entry.triangulaiindocator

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