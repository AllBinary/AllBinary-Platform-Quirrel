/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
// package org.allbinary.graphics.form.item

::SelectableTextItem <- class(::ABTextItem) {
    static jclassname = "SelectableTextItem";
    static jpackage = "org.allbinary.graphics.form.item";
    static jinterfaces = " ";

    function initFields_SelectableTextItem() {
    }
    

    function jinit_SelectableTextItem_5(label, layout, altText, backgroundBasicColor, foregroundBasicColor) {
        ::ABTextItem.jinit_ABTextItem_5.call(this, label, layout, altText, backgroundBasicColor, foregroundBasicColor);
        this.initFields_SelectableTextItem();
        return this;
    }
    

    function isFocusable_0() {
        return true;
    }
    

    function paintXY_3(graphics, x, y) {
        this.myFontProcessor.process_1(graphics);
        local stringComponent = this.getLabelStringComponent_0();
        if ((stringComponent != null)) {
            graphics.setColor_1(::jcall(stringComponent.getForegroundBasicColor_0(), "intValue_0"));
        }
        graphics.drawString_4(this.getLabel_0(), ::jint(x + 2), y, 0);
    }
}


