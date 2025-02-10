/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package ohos_app_cangjie_entry.iconindicator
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