/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package circleindicator.indicators

import ohos.animator.*
import ohos.state_macro_manage.*

@Component
public class CircleIndicator {
    @State var model: CircleModel = CircleModel().setController(Option<TabsController>.None)
    @Link var itemIndex: Int64 = 0
    @State var opacityValue: Float64 = 0.0
    @State var scaleValue: Float32 = 0.0
    @Link @Watch[onCountChange] var count: Int64 = 0
    func onCountChange() {
        this.arr = Array<Int64>(this.count, { i => i + 1 })
    }
    @State var arr: Array<Int64> = []
    private var startX: Float64 = 0.0
    @State var indicatorOffset: Float64 = 0.0
    private var upFlag: Bool = false;//横向移动手势抬起标志

    @State var offsetHORIZONTAL: Float64 = 0.0
    @State var offsetVERTICAL: Float64 = 0.0

    var backAnimator: ?AnimatorResult = None

    protected override func aboutToAppear(): Unit {
        this.model.setOnPageTouchListener({event: TouchEvent, currentIndex: Int64 =>
            this.onIndicatorTouch(event, currentIndex);
        })
        this.onCountChange()
    }

    func onIndicatorTouch(event: TouchEvent, index: Int64) {
        var itemIndex: Int64 = index
        if (this.model.getOrientation() == Orientation.HORIZONTAL) {
            let itemIndex = this.itemIndex
            let startX = this.startX
            match (event.eventType) {
                case TouchType.Down =>
                    this.startX = event.touches[0].x
                    this.upFlag = false;
                case TouchType.Move =>
                    offsetHORIZONTAL = event.touches[0].x - startX
                    if ((offsetHORIZONTAL >= 0.0 && itemIndex > 0) || (offsetHORIZONTAL <= 0.0 && itemIndex < this.count - 1)) {
                        this.indicatorOffset = offsetHORIZONTAL
                    }
                case TouchType.Up =>
                    this.upFlag = true;
                    Timer.once(Duration.millisecond * 1000, { =>
                        offsetHORIZONTAL = 0.0
                        this.indicatorOffset = offsetHORIZONTAL
                    })
                case _ => ()
            }

        } else {
            let startX = this.startX
            match (event.eventType) {
                case TouchType.Down =>
                    this.startX = event.touches[0].y
                case TouchType.Move =>
                    offsetVERTICAL = event.touches[0].y - startX
                    if ((offsetVERTICAL >= 0.0 && itemIndex > 0) || (offsetVERTICAL <= 0.0 && itemIndex < this.count - 1
                    )) {
                        this.indicatorOffset = offsetVERTICAL
                    }
                case TouchType.Up =>
                    if (this.indicatorOffset >= this.model.getHeight() / 2.0 && itemIndex > 0) {
                        itemIndex--
                    }
                    else if (this.indicatorOffset <= -this.model.getHeight() / 2.0 && itemIndex < this.count - 1
                    ) {
                        itemIndex++
                    }
                    if(let Some(tabsController) <- this.model.getTabsController()) {
                        tabsController.changeIndex(Int32(itemIndex))
                    }

                    offsetVERTICAL = 0.0
                    this.indicatorOffset = offsetVERTICAL
                    this.itemIndex = itemIndex
                case _ => ()
            }

        }
    }

    func build() {
        if (this.model.getOrientation() == Orientation.HORIZONTAL) {
            Row() {
                Stack(Alignment.Start) {
                if (this.model.isBorderLines() == true) {
                    if (this.model.isRectangle() == false) {
                        Row(this.model.getMargin() ) {
                            ForEach(this.arr, itemGeneratorFunc: {item: Int64, _: Int64 =>
                                Stack(Alignment.Center) {
                                    Circle()
                                    .height(this.model.getRadius() + 1.0)
                                    .width(this.model.getRadius() + 1.0)
                                    .fill(this.model.getStrokeColor())

                                    Circle()
                                    .height(this.model.getRadius() - 1.0)
                                    .width(this.model.getRadius() - 1.0)
                                    .fill(this.model.getUnselectedColor())
                                }
                            })
                        }.height(this.model.getHeight())
                    } else {
                        Row(this.model.getMargin()) {
                            ForEach(this.arr, itemGeneratorFunc: {item: Int64, _: Int64 =>
                                Stack(Alignment.Center) {
                                    Rect()
                                    .radius(this.model.getRectangleRadius())
                                    .height(this.model.getItemHeight() - this.model.getMargin())
                                    .width(this.model.getItemWidth() + this.model.getMargin())
                                    .fill(this.model.getStrokeColor())
                                    .opacity(0.5)

                                    Rect()
                                    .radius(this.model.getRectangleRadius())
                                    .height(this.model.getItemHeight() - this.model.getMargin())
                                    .width(this.model.getItemWidth() - 8.0 + this.model.getMargin())
                                    .fill(this.model.getUnselectedColor())
                                    .opacity(0.5)
                                }
                            })
                        }.height(this.model.getHeight())
                    }
                } else {
                    if (this.model.isRectangle() == false) {
                        Row(this.model.getMargin()) {
                            ForEach(this.arr, itemGeneratorFunc: {item: Int64, _: Int64 =>
                                Stack(Alignment.Center) {
                                    Circle()
                                    .height(this.model.getRadius() + 1.0)
                                    .width(this.model.getRadius() + 1.0)
                                    .fill(this.model.getUnselectedColor())
                                }
                            })
                        }.height(this.model.getHeight())
                    } else {
                        Row(this.model.getMargin()) {
                            if (this.model.isRotate() == false) {
                                ForEach(this.arr, itemGeneratorFunc: {item: Int64, _: Int64 =>
                                    Stack(Alignment.Center) {
                                        Rect()
                                        .radius(this.model.getRectangleRadius())
                                        .height(this.model.getItemHeight() - this.model.getMargin())
                                        .width(this.model.getItemWidth() + this.model.getMargin())
                                        .fill(this.model.getUnselectedColor())
                                        .opacity(0.5)
                                    }
                                })
                            } else {

                                ForEach(this.arr, itemGeneratorFunc: {item: Int64, _: Int64 =>
                                    Rect()
                                      .radius(this.model.getRectangleRadius())
                                      .height(this.model.getItemHeight() - this.model.getMargin())
                                      .width(this.model.getItemWidth() + 1.0 + this.model.getMargin())
                                      //.fill(if((item == this.itemIndex)) {Color(0xeeeeee) } else {this.model.getUnselectedColor() } )
                                      .fill(this.model.getUnselectedColor() )
                                      .opacity(0.5)
                                  })
                                }
                        }.height(this.model.getHeight())
                    }
                }

                if(this.model.isRectangle() == false) {
                    if (this.model.isBackgroundGradient() == true) {
                        if (this.model.isScale() == true) {

                            Flex(FlexParams(alignItems: ItemAlign.Center, justifyContent: FlexAlign.Center)) {
                                Circle()
                                  .height(this.model.getRadius())
                                  .width(this.model.getRadius())
                                  .opacity(1.0 - (this.indicatorOffset / 950.0))
                                  .fill(this.model.getFillColor())
                                  .scale(
                                    x: if(this.indicatorOffset / 950.0 < 0.0) {Float32((1.0 - (-(this.indicatorOffset / 950.0))) + 0.5)}else { Float32((1.0 - ((this.indicatorOffset / 950.0))) + 0.5)} ,
                                    y: if(this.indicatorOffset / 950.0 < 0.0) {Float32((1.0 - (-(this.indicatorOffset / 950.0))) + 0.5) } else { Float32((1.0 - ((this.indicatorOffset / 950.0))) + 0.5)}
                                  )

                              }
                            .height(this.model.getRadius())
                            .width(this.model.getRadius())
                            .offset(
                                x: if(this.model.isSnap()) {Float64 (((this.model.getRadius() + this.model.getMargin() + 1.0) * (Float64(this.itemIndex) - this.indicatorOffset / 1080.0)) + 0.5)}else { Float64(((this.model.getRadius() + this.model.getMargin() + 1.0) * Float64(this.itemIndex)) + 0.5)} ,
                                y: 0.0 )
                        } else {//设置了背景没有设置缩放
                            Flex(FlexParams( alignItems: ItemAlign.Center, justifyContent: FlexAlign.Center)) {
                                Circle()
                                  .height(this.model.getRadius())
                                  .width(this.model.getRadius())
                                  .opacity(1.0 - (this.indicatorOffset / 950.0))
                                  .fill(this.model.getFillColor())

                              }
                            .height(this.model.getRadius())
                            .width(this.model.getRadius())
                            .offset(
                                x:if(this.model.isSnap()) { Float64(((this.model.getRadius() + this.model.getMargin() + 1.0) * (Float64(this.itemIndex) - this.indicatorOffset / 1080.0)) + 0.5)} else { Float64(((this.model.getRadius() + this.model.getMargin() + 1.0) * Float64(this.itemIndex)) + 0.5)} ,
                                y: 0.0 )

                        }
                    } else {//没有设置背景，设置了缩放
                        if (this.model.isScale() == true) {

                            Flex(FlexParams( alignItems: ItemAlign.Center, justifyContent: FlexAlign.Center)) {
                                Circle()
                                  .height(this.model.getRadius())
                                  .width(this.model.getRadius())
                                  .fill(this.model.getFillColor())
                                  .scale(
                                    x: if(this.indicatorOffset / 950.0 < 0.0 ) { Float32((1.0 - (-(this.indicatorOffset / 950.0))) + 0.5)}else { Float32((1.0 - ((this.indicatorOffset / 950.0))) + 0.5)} ,
                                    y: if(this.indicatorOffset / 950.0 < 0.0){ Float32((1.0 - (-(this.indicatorOffset / 950.0))) + 0.5)}else { Float32((10.0 - ((this.indicatorOffset / 950.0))) + 0.5)}
                                  )

                              }
                            .height(this.model.getRadius())
                            .width(this.model.getRadius())
                            .offset(
                                x: if(this.model.isSnap()) {Float64(((this.model.getRadius() + this.model.getMargin() + 1.0) * (Float64(this.itemIndex) - this.indicatorOffset / 1080.0)) + 0.5) } else { Float64(((this.model.getRadius() + this.model.getMargin() + 1.0) * Float64(this.itemIndex)) + 0.5)},
                                y: 0.0 )

                        } else {// 没有设置背景，没有设置缩放
                            Flex(FlexParams( alignItems: ItemAlign.Center, justifyContent: FlexAlign.Center)) {
                                Circle()
                                  .height(this.model.getRadius())
                                  .width(this.model.getRadius())
                                  .fill(this.model.getFillColor())

                              }
                            .height(this.model.getRadius())
                            .width(this.model.getRadius())
                            .offset(
                                x: if(this.model.isSnap()){ Float64(((this.model.getRadius() + this.model.getMargin() + 1.0) * (Float64(this.itemIndex) - (this.indicatorOffset) / 1080.0)) + 0.5)} else { Float64(((this.model.getRadius() + this.model.getMargin() + 1.0) * Float64(this.itemIndex)) + 0.5)} ,
                                y: 0.0)

                        }

                    }

                } else {// 矩形

                    if (this.model.isBackgroundGradient() == true) { //设置了背景透明
                        if (this.model.isScale() == true) { //设置了背景，设置了缩放,不设置旋转

                            Flex(FlexParams( alignItems: ItemAlign.Center, justifyContent: FlexAlign.Center)) {
                                Rect()
                                  .radius(this.model.getRectangleRadius())
                                  .height(this.model.getItemHeight() - this.model.getMargin())
                                  .width(this.model.getItemWidth() + this.model.getMargin())
                                  .opacity(1.0 - (this.indicatorOffset / 950.0))
                                  .fill(this.model.getFillColor())
                                  .scale(
                                    x: if(this.indicatorOffset / 950.0 < 0.0) { Float32((1.0 - (-(this.indicatorOffset / 950.0))) + 0.5)} else { Float32((1.0 - ((this.indicatorOffset / 950.0))) + 0.5)} ,
                                    y: if(this.indicatorOffset / 950.0 < 0.0) {Float32((1.0 - (-(this.indicatorOffset / 950.0))) + 0.5)} else { Float32((1.0 - ((this.indicatorOffset / 950.0))) + 0.5)}
                                  )
                              }
                            .height(this.model.getItemHeight() - 1.0)
                            .width(this.model.getItemWidth() - 8.0)
                            .offset(
                                x: if(this.model.isSnap()) {Float64((((this.model.getItemWidth() + this.model.getMargin() + 1.0) * (Float64(this.itemIndex) - this.indicatorOffset / 1080.0)) + (this.model.getMargin() * Float64(this.itemIndex)))) } else {Float64(((this.model.getItemWidth() + this.model.getMargin() + 1.0) * Float64(this.itemIndex) + (this.model.getMargin() * Float64(this.itemIndex)))) } ,
                                y: 0.0 )

                        } else {// 设置了背景，未设置缩放

                            Flex(FlexParams( alignItems: ItemAlign.Center, justifyContent: FlexAlign.Center)) {
                                Rect()
                                  .radius(this.model.getRectangleRadius())
                                  .height(this.model.getItemHeight() - this.model.getMargin() + 2.0)
                                  .width(this.model.getItemWidth() + this.model.getMargin() + 2.0)
                                  .opacity(1.0 - (this.indicatorOffset / 950.0))
                                  .fill(this.model.getFillColor())
                              }
                            .height(this.model.getItemHeight() - 1.0)
                            .width(this.model.getItemWidth() - 8.0)
                            .offset(
                                x: if(this.model.isSnap()) { Float64((((this.model.getItemWidth() + this.model.getMargin() + 1.0) * (Float64(this.itemIndex) - this.indicatorOffset / 1080.0)) + (this.model.getMargin() * Float64(this.itemIndex))))} else { Float64((((this.model.getItemWidth() + this.model.getMargin() + 1.0) * Float64(this.itemIndex) + (this.model.getMargin() * Float64(this.itemIndex)))))},
                                y: 0.0 )

                        }
                    } else { //未设置背景透明
                        if (this.model.isScale() == true) { // 未设置背景透明，设置了缩放

                            Flex(FlexParams( alignItems: ItemAlign.Center, justifyContent: FlexAlign.Center)) {
                                Rect()
                                  .radius(this.model.getRectangleRadius())
                                  .height(this.model.getItemHeight() - this.model.getMargin())
                                  .width(this.model.getItemWidth() + this.model.getMargin())
                                  .fill(this.model.getFillColor())
                                  .scale(
                                    x: if(this.indicatorOffset / 950.0 < 0.0) { Float32((1.0 - (-(this.indicatorOffset / 950.0))) + 0.5)}else { Float32((1.0 - ((this.indicatorOffset / 950.0))) + 0.5)} ,
                                    y: if(this.indicatorOffset / 950.0 < 0.0) { Float32((1.0 - (-(this.indicatorOffset / 950.0))) + 0.5)}else {Float32((1.0 - ((this.indicatorOffset / 950.0))) + 0.5) }
                                  )
                              }
                            .height(this.model.getItemHeight() - 1.0)
                            .width(this.model.getItemWidth() - 8.0)
                            .offset(
                                x: if(this.model.isSnap()) { Float64((((this.model.getItemWidth() + this.model.getMargin() + 1.0) * (Float64(this.itemIndex) - this.indicatorOffset / 1080.0)) + (this.model.getMargin() * Float64(this.itemIndex))))}else { Float64((((this.model.getItemWidth() + this.model.getMargin() + 1.0) * Float64(this.itemIndex) + (this.model.getMargin() * Float64(this.itemIndex)))))},
                                y: 0.0 )

//                            Flex(FlexParams( alignItems: ItemAlign.Center, justifyContent: FlexAlign.Center)) {
//                                Rect()
//                                  .radius(this.model.getRectangleRadius())
//                                  .height(this.model.getItemHeight() - this.model.getMargin())
//                                  .width(this.model.getItemWidth() + this.model.getMargin())
//                                  .fill(if(this.indicatorOffset >= 0.0) { Color.WHITE}else {if(this.indicatorOffset > 0.6) {(this.model.getFillColor()) } else { Color.BLACK}})
//                                  .scale( x: Float32((-(this.indicatorOffset / 950.0)) + 0.5), y: Float32((-(this.indicatorOffset / 950.0)) + 0.5) )
//                              }
//                            .height(this.model.getItemHeight() - 1.0)
//                            .width(this.model.getItemWidth() - 8.0)
//                            .offset(
//                                x: if(this.model.isSnap()) {Float64((((this.model.getItemWidth() + this.model.getMargin() + 1.0) * (Float64(this.itemIndex) - this.indicatorOffset / 1080.0)) + (this.model.getMargin() * (Float64(this.itemIndex) + 1.0)))) }else { Float64(((this.model.getItemWidth() + this.model.getMargin() + 1.0) * (Float64(this.itemIndex) + 1.0)) + (this.model.getMargin() * (Float64(this.itemIndex) + 1.0)))},
//                                y: 0.0 )
                        } else if(this.model.isRotate() == true) { //未设置背景透明,未设置缩放//只有这里能设置旋转
//                            Flex(FlexParams( alignItems: ItemAlign.Center, justifyContent: FlexAlign.Center)) {
//                                Rect().radius(this.model.getRectangleRadius())
//                                  .height(this.model.getItemHeight() - this.model.getMargin())
//                                  .width(this.model.getItemWidth() + this.model.getMargin())
//                                  .fill(if(this.indicatorOffset <= 0.0) { Color.BLACK} else { if(this.indicatorOffset < -0.6) { (this.model.getFillColor())} else { Color.BLACK}})
//                              }
//                            .height(this.model.getItemHeight() - 1.0)
//                            .width(this.model.getItemWidth() - 8.0)
//                            .offset(
//                                x: if(this.model.isSnap()) {Float64((((this.model.getItemWidth() + this.model.getMargin() + 1.0) * (Float64(this.itemIndex) - this.indicatorOffset / 1080.0)) + (this.model.getMargin() * (Float64(this.itemIndex) - 1.0)))) }else {Float64(((this.model.getItemWidth() + this.model.getMargin() + 1.0) * (Float64(this.itemIndex) - 10.0) + (this.model.getMargin() * (Float64(this.itemIndex) - 1.0)))) },
//                                y: 0.0 )

                            Flex(FlexParams( alignItems: ItemAlign.Center, justifyContent: FlexAlign.Center )) {

                                ForEach(this.arr, itemGeneratorFunc: {item: Int64, _: Int64 =>
                                    //if (item == this.itemIndex) {
                                      if (this.itemIndex == 0) {
                                        Rect().radius(this.model.getRectangleRadius())
                                          .height(this.model.getItemHeight() - this.model.getMargin())
                                          .width(this.model.getItemWidth() + this.model.getMargin())
                                          .fill(this.model.getFillColor())
                                      } else {
                                        Flex() {
                                          Rect().radius(this.model.getRectangleRadius())
                                            .height(this.model.getItemHeight() - this.model.getMargin())
                                            .width(this.model.getItemWidth() + this.model.getMargin())
                                            .fill(this.model.getFillColor())
                                        }
                                        .rotate(
                                          x: this.scaleValue,
                                          y: this.scaleValue,
                                          z: this.scaleValue * 18.0,
                                          centerX:  (this.model.getItemHeight() +( if(this.model.getItemWidth() >= 15.0 ) { (this.model.getItemWidth() - 15.0) * 0.5} else { -((15.0 - this.model.getItemWidth()) * 0.5)} )).vp,
                                          angle: this.scaleValue * 180.0
                                        )
                                        .onAppear({=>
                                          animateTo(
                                            AnimateParam(
                                                duration: 500,
                                                delay: 10,
                                                onFinish: { =>
                                                  Timer.once(Duration.millisecond * 0.0, { =>
                                                    this.scaleValue = 0.0
                                                })
                                            },
                                          ),{ =>
                                            this.scaleValue = 1.0
                                          })
                                        })
                                      }
                                   // }
                                  })

                              }
                            .height(this.model.getItemHeight() - 1.0)
                            .width(this.model.getItemWidth() - 8.0)
                             .offset(
                                x: if(this.model.isSnap()) { Float64((((this.model.getItemWidth() + this.model.getMargin() + 1.0) * (Float64(this.itemIndex) - this.indicatorOffset / 1080.0)) + (this.model.getMargin() * Float64(this.itemIndex))))} else { ((this.model.getItemWidth() + this.model.getMargin() + 1.0) * Float64(this.itemIndex) + (this.model.getMargin() * Float64(this.itemIndex)))},
                                y: 0.0
                              )

                        } else {

                            Flex(FlexParams( alignItems: ItemAlign.Center, justifyContent: FlexAlign.Center)) {
                                Rect()
                                .radius(this.model.getRectangleRadius())
                                  .height(this.model.getItemHeight() - this.model.getMargin())
                                  .width(this.model.getItemWidth() + this.model.getMargin())
                                  .fill(this.model.getFillColor())
                              }
                            .height(this.model.getItemHeight() - 1.0)
                            .width(this.model.getItemWidth() - 8.0)
                            .offset(
                                x: if(this.model.isSnap()) { Float64((((this.model.getItemWidth() + this.model.getMargin() + 1.0) * (Float64(this.itemIndex) - this.indicatorOffset / 1080.0)) + (this.model.getMargin() * Float64(this.itemIndex))))} else { Float64((((this.model.getItemWidth() + this.model.getMargin() + 1.0) * Float64(this.itemIndex) + (this.model.getMargin() * Float64(this.itemIndex)))))} ,
                                y: 0.0 )

                        }
                    }
                }
            }.backgroundColor(this.model.getBackgroundColor())
            }.justifyContent(if(this.model.isCentered()){FlexAlign.Center} else {FlexAlign.Start}).width(this.model.getWidth()).backgroundColor(this.model.getBackgroundColor())

        } else if (this.model.getOrientation() == Orientation.VERTICAL) {
            Flex(FlexParams(
                alignItems: if(this.model.isCentered()) {ItemAlign.Center }else { ItemAlign.Start} ,
                justifyContent: FlexAlign.Center
              )) {
                Stack( Alignment.Top ) {
                    Flex(FlexParams( alignItems: ItemAlign.Center, justifyContent: FlexAlign.Center)) {
                        Column(0) {
                            ForEach(this.arr, itemGeneratorFunc: {item: Int64, _: Int64 =>
                                Stack(Alignment.Center) {
                                    Circle()
                                    .height(this.model.getRadius() + this.model.getStrokeWidth())
                                    .width(this.model.getRadius() + this.model.getStrokeWidth())
                                    .fill(this.model.getStrokeColor())
                                    Circle()
                                    .height(this.model.getRadius())
                                    .width(this.model.getRadius())
                                    .fill(this.model.getUnselectedColor())
                                }.margin( bottom: this.model.getMargin() )
                            })
                        }
                    }.height(100.percent)
+
                    Flex(FlexParams( alignItems: ItemAlign.Center, justifyContent: FlexAlign.Center)) {
                        Circle()
                          .height(this.model.getRadius() + this.model.getStrokeWidth() / 2.0)
                          .width(this.model.getRadius() + this.model.getStrokeWidth() / 2.0)
                          .fill(this.model.getFillColor())
                    }
                    .height(this.model.getRadius() + this.model.getStrokeWidth())
                    .width(this.model.getRadius() + this.model.getStrokeWidth())
                    .offset(
                        y: (this.model.getRadius() + this.model.getMargin() + this.model.getStrokeWidth()) * Float64(this.itemIndex) + (if(this.model.isSnap()) { 0.0 }  else { -this.indicatorOffset / this.model.getHeight() * (this.model.getRadius() + this.model.getStrokeWidth() + this.model.getMargin()) }) ,
                        x: 0.0
                    )
                }
                .height((this.model.getRadius() + this.model.getStrokeWidth() + this.model.getMargin()) * Float64(this.count) - this.model.getMargin())
              }.height(this.model.getHeight()).width(this.model.getWidth()).backgroundColor(this.model.getBackgroundColor())
        }
    }


}