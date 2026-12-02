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
// package org.allbinary.input.motion.button

::TouchButtonsMappingPaintable <- class(::Paintable) {
    static jclassname = "TouchButtonsMappingPaintable";
    static jpackage = "org.allbinary.input.motion.button";
    static jinterfaces = " ";
    logUtil = null;
    foregroundColor = 0;
    paintableTable = null;
    touchButtonLocationHelper = null;

    function initFields_TouchButtonsMappingPaintable() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        this.paintableTable = ::jnewarray2(0, 0, null);
        this.touchButtonLocationHelper = ::TouchButtonLocationHelper().jinit_TouchButtonLocationHelper_0();
    }
    

    function jinit_TouchButtonsMappingPaintable_1(basicColor) {
        ::Paintable.jinit_Paintable_0.call(this);
        this.initFields_TouchButtonsMappingPaintable();
        this.foregroundColor = ::jcall(basicColor, "intValue_0");
        this.init_0();
        return this;
    }
    

    function init_0() {
        try {
            this.paintableTable = this.createPaintableTable_0();
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.put_4(commonStrings.EXCEPTION, this, "updateRectangle", e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function createPaintableTable_0() {
        local totalColumns = this.touchButtonLocationHelper.getTotalColumns_0();
        local totalRows = this.touchButtonLocationHelper.getTotalRows_0();
        local paintableTable = ::jnewarray2(totalColumns, totalRows, null);
        local cellPositionFactory = ::CellPositionFactory.getInstance_0();
        local commonButtons = ::CommonButtons.getInstance_0();
        for (local index = ::jint(totalColumns - 1); (index >= 0); index--) {
            for (local rowIndex = ::jint(totalRows - 1); (rowIndex >= 0); rowIndex--) {
                this.paintableTable[index][rowIndex] = ::TouchButton.createButton_6(::BasicTouchInputFactory.getInstance_0().NONE, ::TouchButtonBlankResource.getInstance_0(), commonButtons.NORMAL_BUTTON, cellPositionFactory.getInstanceColRow_2(index, rowIndex), this.touchButtonLocationHelper.getColumnsRemainderHalf_0(), this.touchButtonLocationHelper.getRowsRemainderHalf_0());
            }
        }
        return paintableTable;
    }
    

    function paint_1(graphics) {
        local totalColumns = this.touchButtonLocationHelper.getTotalColumns_0();
        local totalRows = this.touchButtonLocationHelper.getTotalRows_0();
        for (local index = ::jint(totalColumns - 1); (index >= 0); index--) {
            for (local rowIndex = ::jint(totalRows - 1); (rowIndex >= 0); rowIndex--) {
                this.paintableTable[index][rowIndex].paint_1(graphics);
            }
        }
    }
}


