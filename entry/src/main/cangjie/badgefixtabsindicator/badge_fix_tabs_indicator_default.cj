/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package ohos_app_cangjie_entry.badgefixtabsindicator

import ohos.state_macro_manage.Entry
import ohos.state_macro_manage.Component
import ohos.state_macro_manage.State
import ohos.state_macro_manage.r
import ohos.state_macro_manage.Builder

@Entry
@Component
public class BadgeFixTabsIndicatorDefault {
    private var data: Array<String> = ["KITKAT", "NOUGAT", "DONUT"]
    private var itemWidths1: Array<Float64> = [75.0, 85.0, 75.0]
    private var badgeTypes1: Array<BadgeType> =
        [BadgeType.COUNT,
        BadgeType.COUNT,
        BadgeType.DOT]
    private var badgeText1: Array<String> = ["1", "2", ""]
    private var badgeRulesX1: Array<BadgeRule> =
        [BadgeRule(BadgeAnchor.LEFT, 15.0),
        BadgeRule(BadgeAnchor.RIGHT, -15.0),
        BadgeRule(BadgeAnchor.CENTER_X, 0.0)]
    private var badgeRulesY1: Array<BadgeRule> =
        [BadgeRule(BadgeAnchor.TOP, 20.0),
        BadgeRule(BadgeAnchor.TOP, 20.0),
        BadgeRule(BadgeAnchor.BOTTOM, -10.0)]
    private var itemWidths2: Array<Float64> = [170.0, 100.0, 90.0]
    private var badgeTypes2: Array<BadgeType> =
        [BadgeType.NONE,
        BadgeType.DOT,
        BadgeType.NONE]
    private var badgeText2: Array<String> = ["", "", ""]
    private var badgeRulesX2: Array<BadgeRule> = [BadgeRule(BadgeAnchor.CENTER_X, 0.0)]
    private var badgeRulesY2: Array<BadgeRule > = [BadgeRule(BadgeAnchor.BOTTOM, -10.0)]
    private var controller: TabsController = TabsController()
    @State var model1: BadgeFixTabsModel = BadgeFixTabsModel(this.controller)
    @State var model2: BadgeFixTabsModel = BadgeFixTabsModel(this.controller)
    @State var itemIndex: Int64 = 0

  protected override func aboutToAppear(): Unit {
    this.model1
      .setHeight(50.0)
      .setBackgroundColor(Color(0x455a64))
      .setSplit(true)
      .setUnselectedTextColor(Color(0xA9A9A9))
      .setSelectedTextColor(Color.WHITE)
      .setUnselectedTextSize(13.0)
      .setItemWidths(this.itemWidths1)
      .setIndicatorHeight(3.0)
      .setIndicatorColor(Color(0x40c4ff))
      .setIndicatorYOffset(22.0)
      .setBadgeTypes(this.badgeTypes1)
      .setBadgeTexts(this.badgeText1)
      .setXBadgeRules(this.badgeRulesX1)
      .setYBadgeRules(this.badgeRulesY1)
      .setChangeListener({itemIndex: Int64 =>
        Hilog.info(0,"test", "model1 change page to " + this.data[itemIndex])
      })
      .setClickListener({itemIndex: Int64 =>
        Hilog.info(0,"test", "model1 click index: " + this.data[itemIndex])
      })

    this.model2
      .setHeight(50.0)
      .setBackgroundColor(Color.WHITE)
      .setChangeTextSize(true)
      .setUnselectedTextColor(Color(0x616161))
      .setSelectedTextColor(Color(0xf57c00))
      .setUnselectedTextSize(13.0)
      .setSelectedTextSize(18.0)
      .setItemWidths(this.itemWidths2)
      .setIndicatorAnimation(true)
      .setIndicatorHeight(1.0)
      .setIndicatorColor(Color(0xf57c00))
      .setIndicatorYOffset(-22.0)
      .setBadgeTypes(this.badgeTypes2)
      .setBadgeTexts(this.badgeText2)
      .setXBadgeRules(this.badgeRulesX2)
      .setYBadgeRules(this.badgeRulesY2)
      .setAutoCancelBadge(true)
      .setChangeListener({itemIndex: Int64 =>
        Hilog.info(0,"test", "model2 change page to " + this.data[itemIndex])
      })
      .setClickListener({itemIndex: Int64 =>
        Hilog.info(0,"test", "model2 click index: " + this.data[itemIndex])
      })
  }

    @Builder
    func SquareText(index: Int64) {
        Flex( FlexParams(direction: FlexDirection.Column, alignItems: ItemAlign.Center, justifyContent: FlexAlign.Center) ) {
          Text(this.data[index]).fontSize(30).textAlign(TextAlign.Center)
        }
        .height(100.percent)
        .width(100.percent)
        .padding(15)
    }

    @Builder
    func TabContentSample(index: Int64) {
        TabContent() {
          this.SquareText(index)
        }.tabBar("green")
  }

  func build() {
    Column( 10 ) {
      BadgeFixTabsIndicator( itemIndex: this.itemIndex, model: this.model1, titles: this.data )
      BadgeFixTabsIndicator( itemIndex: this.itemIndex, model: this.model2, titles: this.data )
      Tabs( this.controller, Int32(this.itemIndex) ) {
        this.TabContentSample(0)
        this.TabContentSample(1)
        this.TabContentSample(2)
      }
      .onChange({index: Int32 =>
        this.itemIndex = Int64(index)
      })
      .barWidth(0)
      .onTouch({event: TouchEvent =>
        this.model1.notifyTouch(event, this.itemIndex)
        this.model2.notifyTouch(event, this.itemIndex)
      })
      .padding( bottom: 180 )
    }.backgroundColor(Color(0xeeeeee)).padding( top: 10 )
  }
}