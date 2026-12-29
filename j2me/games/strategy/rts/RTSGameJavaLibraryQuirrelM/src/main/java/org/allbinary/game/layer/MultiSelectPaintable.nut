/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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
// package org.allbinary.game.layer

::MultiSelectPaintable <- class(::SelectionHudPaintable) {
    static jclassname = "MultiSelectPaintable";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    rootNameList = null;
    totalCharArray = null;
    rootNamesString = null;
    TOTAL = null;
    backgroundColor_pMultiSelectPaintable = 0;
    totalWidth = 0;
    textLine2Y = 0;

    function initFields_MultiSelectPaintable() {
        this.rootNameList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.totalCharArray = ::NullUtil.getInstance_0().NULL_CHAR_ARRAY;
        this.rootNamesString = ::StringUtil.getInstance_0().EMPTY_STRING;
        this.TOTAL = "Total Selected: ";
        this.backgroundColor_pMultiSelectPaintable = ::jcall(::BasicColorFactory.getInstance_0().GREY, "intValue_0");
        ;
        ;
    }
    

    function jinit_MultiSelectPaintable_0() {
        ::SelectionHudPaintable.jinit_SelectionHudPaintable_0.call(this);
        this.initFields_MultiSelectPaintable();
        return this;
    }
    

    function updateMeasurement_1(graphics) {
        ::SelectionHudPaintable.updateMeasurement_1.call(this, graphics);
        local font = graphics.getFont_0();
        this.totalWidth = font.stringWidth_1(this.TOTAL);
        this.textLine2Y = ((this.y + font.getHeight_0()));
    }
    

    function update_1(list) {
        this.clear_0();
        local size = list.size_0();
        this.totalCharArray = this.getPrimitiveLongUtil_0().getCharArray_1(size);
        for (local index = ::jint(list.size_0() - 1); (index >= 0); index--) {
            local rtsLayer = list.get_1(index);
            if (!::jcall(this.rootNameList, "contains_1", rtsLayer.getRootName_0())) {
                this.rootNameList.add_1(rtsLayer.getRootName_0());
            }
        }
        local COMMA_SEP = ::CommonSeps.getInstance_0().COMMA_SEP;
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        for (local index = ::jint(this.rootNameList.size_0() - 1); (index >= 0); index--) {
            local rootName = this.rootNameList.get_1(index);
            stringBuffer.append_1(rootName);
            if ((index != 0)) {
                stringBuffer.append_1(COMMA_SEP);
            }
        }
        this.rootNamesString = ::jcall(stringBuffer, "toString_0");
    }
    

    function clear_0() {
        this.rootNameList.clear_0();
    }
    

    function paint_1(graphics) {
        graphics.setColor_1(this.backgroundColor_pMultiSelectPaintable);
        graphics.drawRect_4(this.getX_0(), this.y, this.getWidth_0(), this.getHeight_0());
        graphics.setColor_1(this.getColor_0());
        graphics.drawString_4(this.TOTAL, this.textX, this.y, 0);
        graphics.drawChars_6(this.totalCharArray, 0, this.getPrimitiveLongUtil_0().getCurrentTotalDigits_0(), (this.textX + this.totalWidth), this.y, 0);
        graphics.drawString_4(this.rootNamesString, this.textX, this.textLine2Y, 0);
    }
}


