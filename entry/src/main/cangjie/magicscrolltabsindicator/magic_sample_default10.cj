/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package ohos_app_cangjie_entry.magicscrolltabsindicator

import ohos.state_macro_manage.Entry
import ohos.state_macro_manage.Component
import ohos.state_macro_manage.State
import ohos.state_macro_manage.r
import ohos.state_macro_manage.Builder

@Entry
@Component
public class MagicSamplePinnedTab {
  private var initData: Array<String>
    = ["CUPCAKE", "DONUT", "ECLAIR", "GINGERBREAD", "HONEYCOMB", "ICE_CREAM_SANDWICH", "JELLY_BEAN", "KITKAT", "LOLLIPOP", "M", "NOUGAT"]
  @State var curData: ObservedArray<String> = ObservedArray<String>(this.initData)
  private var controller: TabsController = TabsController()

  @State var model: MagicScrollTabsModel = MagicScrollTabsModel().setController(this.controller)

  @State
  var index: Int64 = 0


  @Builder
   func buildButton(text: String, click: () -> Unit, auto: Bool) {
    Column() {
      Text(if(auto) {text} else {"不${text}"} ).fontSize(20)

      Flex(FlexParams()) {
      }.height(10).width(50)
      .border(width: 1.vp, color: Color(0x999999), radius: 5.vp )
      .backgroundColor(if(auto) {Color(0x66ff66) } else { Color.WHITE})
    }
    .backgroundColor(Color(0xeeeeee))
    .padding(10)
    .border( width: 2.vp, color: Color(0x999999), radius: 5.vp )
    .onClick({evt =>
      click()
    })
  }



  @Builder
   func numButton(num: Int64) {
    Column() {
      Text("${num}个").fontSize(16)
    }.backgroundColor(0xeeeeee)
    .padding(10)
    .border(width: 2.vp, color: Color(0x999999), radius: 5.vp )
    .onClick({evt =>
      this.curData = ObservedArray<String>(this.initData[0..num])
      this.model.setMaxNum(num)
      if (num <= this.index) {
        this.index = 0
      }
    })
  }

   @Builder
    func SquareText(idx: Int64) {
    Flex(FlexParams( direction: FlexDirection.Column, alignItems: ItemAlign.Center, justifyContent: FlexAlign.Center )) {
      Text("界面${idx}加载完成").fontSize(16).textAlign(TextAlign.Center)
    }
    .height(100.percent).width(100.percent)
    .padding(15)
  }

  @Builder
  func TabContentSimple(idx: Int64) {
    TabContent() {
      this.SquareText(idx)
    }
  }

  protected override func aboutToAppear():Unit {

    this.model
      .setWidth(px2vp(lpx2px(720.lpx).getOrThrow().value.px).getOrThrow().value)
      .setTitles(this.initData)
      .setPinnedTabView(true)
      .setAdjustMode(false)
      .setCursorType(TabCursorType.WRAP)
      .setHorizontalPadding(5.0)
      .setFillColor(Color.WHITE)
      .setUnselectedTextColor(Color.WHITE)
      .setSelectedTextColor(Color(0xff0000))
      .setBackgroundColor(Color(0xff0000))
      .setTitleMode(TitleMode.COLOR_GRADIENT)
      .setPinnedTabBgColor(Color(0xff0000))

  }

  func build() {
    Column(5) {
      Flex(FlexParams( direction: FlexDirection.Column, alignItems: ItemAlign.Start, justifyContent: FlexAlign.Start )) {
        Row(20 ) {
          this.buildButton("自动布局",{  =>
            this.model = this.model.setAdjustMode(!this.model.isAdjustMode())

          }, this.model.isAdjustMode())
          this.buildButton("固定首个tab", {  =>
            this.model = this.model.setPinnedTabView(!this.model.isPinnedTabView())

          }, this.model.isPinnedTabView())
        }

        Row(20 ) {
          this.numButton(3)
          this.numButton(4)
          this.numButton(5)
          this.numButton(8)
        }.margin( top: 5, bottom: 5 )
      }
      .width(100.percent).height(16.percent)

      MagicScrollTabsIndicator( index: this.index, model: this.model, titles: this.initData )
      Tabs(this.controller, Int32(this.index) ) {
        ForEach(this.curData, itemGeneratorFunc: {item: String, idx: Int64 =>
          this.TabContentSimple(idx)
        })
      }
      .width(100.percent)
      .height(60.percent)
      .onChange({index: Int32=>
        this.index = Int64(index)
      })
      .onTouch({event: TouchEvent =>
        this.model.notifyTouch(event, this.index)
      })
    }
    .width(100.percent)
    .height(100.percent)
    .backgroundColor(Color(0xeeeeee))
  }
}
