/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package circleindicator.models

public class  TabIcon {
    public var text: String = ""
    public var selectIcon: ?CJResource = Option<CJResource>.None
    public var normalIcon: ?CJResource = Option<CJResource>.None
    public init(text!: String, selectIcon!: CJResource, normalIcon!: CJResource) {
        this.text = text
        this.selectIcon = selectIcon
        this.normalIcon = normalIcon
    }
}