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

::BasicTouchButtonCellPositionFactory <- class(::JObject) {
    static jclassname = "BasicTouchButtonCellPositionFactory";
    static jpackage = "org.allbinary.input.motion.button";
    static jinterfaces = " ";
    logUtil = null;
    commonStrings = null;
    TOP_RIGHT = null;
    TOP_LEFT = null;
    SECOND_FROM_TOP_LEFT = null;
    SECOND_FROM_TOP_RIGHT = null;
    TOP_SECOND_FROM_LEFT = null;
    TOP_SECOND_FROM_RIGHT = null;
    BOTTOM_RIGHT = null;
    BOTTOM_SECOND_FROM_RIGHT = null;
    SECOND_FROM_BOTTOM_RIGHT = null;
    THIRD_FROM_BOTTOM_RIGHT = null;
    FOURTH_FROM_BOTTOM_RIGHT = null;
    SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT = null;
    SECOND_FROM_BOTTOM_THIRD_FROM_RIGHT = null;
    SECOND_FROM_BOTTOM_FOURTH_FROM_RIGHT = null;
    BOTTOM_THIRD_FROM_RIGHT = null;
    BOTTOM_FOURTH_FROM_RIGHT = null;
    BOTTOM_SECOND_FROM_LEFT = null;
    SECOND_FROM_BOTTOM_LEFT = null;
    THIRD_FROM_BOTTOM_LEFT = null;
    BOTTOM_LEFT = null;
    SECOND_FROM_BOTTOM_SECOND_FROM_LEFT = null;

    function initFields_BasicTouchButtonCellPositionFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        ;
        ;
        this.SECOND_FROM_TOP_LEFT = null;
        this.SECOND_FROM_TOP_RIGHT = null;
        this.TOP_SECOND_FROM_LEFT = null;
        this.TOP_SECOND_FROM_RIGHT = null;
        ;
        ;
        ;
        this.THIRD_FROM_BOTTOM_RIGHT = null;
        this.FOURTH_FROM_BOTTOM_RIGHT = null;
        ;
        this.SECOND_FROM_BOTTOM_THIRD_FROM_RIGHT = null;
        this.SECOND_FROM_BOTTOM_FOURTH_FROM_RIGHT = null;
        this.BOTTOM_THIRD_FROM_RIGHT = null;
        this.BOTTOM_FOURTH_FROM_RIGHT = null;
        ;
        ;
        this.THIRD_FROM_BOTTOM_LEFT = null;
        ;
        ;
    }
    

    function jinit_BasicTouchButtonCellPositionFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicTouchButtonCellPositionFactory();
        this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        local touchButtonLocationHelper = ::TouchButtonLocationHelper().jinit_TouchButtonLocationHelper_0();
        local cellPositionFactory = ::CellPositionFactory.getInstance_0();
        cellPositionFactory.init_2(touchButtonLocationHelper.getTotalColumns_0(), touchButtonLocationHelper.getTotalRows_0());
        this.TOP_LEFT = cellPositionFactory.getInstanceColRow_2(0, 0);
        this.TOP_RIGHT = cellPositionFactory.getInstanceColRow_2(::jint(touchButtonLocationHelper.getTotalColumns_0() - 1), 0);
        this.BOTTOM_LEFT = cellPositionFactory.getInstanceColRow_2(0, ::jint(touchButtonLocationHelper.getTotalRows_0() - 1));
        this.BOTTOM_RIGHT = cellPositionFactory.getInstanceColRow_2(::jint(touchButtonLocationHelper.getTotalColumns_0() - 1), ::jint(touchButtonLocationHelper.getTotalRows_0() - 1));
        this.BOTTOM_SECOND_FROM_RIGHT = cellPositionFactory.getInstanceColRow_2(::jint(touchButtonLocationHelper.getTotalColumns_0() - 2), ::jint(touchButtonLocationHelper.getTotalRows_0() - 1));
        this.SECOND_FROM_BOTTOM_RIGHT = cellPositionFactory.getInstanceColRow_2(::jint(touchButtonLocationHelper.getTotalColumns_0() - 1), ::jint(touchButtonLocationHelper.getTotalRows_0() - 2));
        this.SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT = cellPositionFactory.getInstanceColRow_2(::jint(touchButtonLocationHelper.getTotalColumns_0() - 2), ::jint(touchButtonLocationHelper.getTotalRows_0() - 2));
        this.BOTTOM_SECOND_FROM_LEFT = cellPositionFactory.getInstanceColRow_2(1, ::jint(touchButtonLocationHelper.getTotalRows_0() - 1));
        this.SECOND_FROM_BOTTOM_LEFT = cellPositionFactory.getInstanceColRow_2(0, ::jint(touchButtonLocationHelper.getTotalRows_0() - 2));
        this.SECOND_FROM_BOTTOM_SECOND_FROM_LEFT = cellPositionFactory.getInstanceColRow_2(1, ::jint(touchButtonLocationHelper.getTotalRows_0() - 2));
        if ((touchButtonLocationHelper.getTotalRows_0() > 2)) {
            this.SECOND_FROM_TOP_LEFT = cellPositionFactory.getInstanceColRow_2(0, 1);
            this.SECOND_FROM_TOP_RIGHT = cellPositionFactory.getInstanceColRow_2(::jint(touchButtonLocationHelper.getTotalColumns_0() - 1), 1);
        } else {
            this.SECOND_FROM_TOP_LEFT = cellPositionFactory.NONE;
            this.SECOND_FROM_TOP_RIGHT = cellPositionFactory.NONE;
        }
        if ((touchButtonLocationHelper.getTotalRows_0() >= 4)) {
            this.THIRD_FROM_BOTTOM_RIGHT = cellPositionFactory.getInstanceColRow_2(::jint(touchButtonLocationHelper.getTotalColumns_0() - 1), ::jint(touchButtonLocationHelper.getTotalRows_0() - 3));
            this.FOURTH_FROM_BOTTOM_RIGHT = cellPositionFactory.getInstanceColRow_2(::jint(touchButtonLocationHelper.getTotalColumns_0() - 1), ::jint(touchButtonLocationHelper.getTotalRows_0() - 4));
            this.THIRD_FROM_BOTTOM_LEFT = cellPositionFactory.getInstanceColRow_2(0, ::jint(touchButtonLocationHelper.getTotalRows_0() - 3));
        } else {
            this.THIRD_FROM_BOTTOM_RIGHT = cellPositionFactory.NONE;
            this.FOURTH_FROM_BOTTOM_RIGHT = cellPositionFactory.NONE;
            this.THIRD_FROM_BOTTOM_LEFT = cellPositionFactory.NONE;
        }
        if ((touchButtonLocationHelper.getTotalColumns_0() >= 4)) {
            this.SECOND_FROM_BOTTOM_THIRD_FROM_RIGHT = cellPositionFactory.getInstanceColRow_2(::jint(touchButtonLocationHelper.getTotalColumns_0() - 3), ::jint(touchButtonLocationHelper.getTotalRows_0() - 2));
            this.SECOND_FROM_BOTTOM_FOURTH_FROM_RIGHT = cellPositionFactory.getInstanceColRow_2(::jint(touchButtonLocationHelper.getTotalColumns_0() - 4), ::jint(touchButtonLocationHelper.getTotalRows_0() - 2));
            this.BOTTOM_THIRD_FROM_RIGHT = cellPositionFactory.getInstanceColRow_2(::jint(touchButtonLocationHelper.getTotalColumns_0() - 3), ::jint(touchButtonLocationHelper.getTotalRows_0() - 1));
            this.BOTTOM_FOURTH_FROM_RIGHT = cellPositionFactory.getInstanceColRow_2(::jint(touchButtonLocationHelper.getTotalColumns_0() - 4), ::jint(touchButtonLocationHelper.getTotalRows_0() - 1));
            this.TOP_SECOND_FROM_LEFT = cellPositionFactory.getInstanceColRow_2(1, 0);
            this.TOP_SECOND_FROM_RIGHT = cellPositionFactory.getInstanceColRow_2(::jint(touchButtonLocationHelper.getTotalColumns_0() - 2), 0);
        } else {
            this.SECOND_FROM_BOTTOM_THIRD_FROM_RIGHT = cellPositionFactory.NONE;
            this.SECOND_FROM_BOTTOM_FOURTH_FROM_RIGHT = cellPositionFactory.NONE;
            this.BOTTOM_THIRD_FROM_RIGHT = cellPositionFactory.NONE;
            this.BOTTOM_FOURTH_FROM_RIGHT = cellPositionFactory.NONE;
            this.TOP_SECOND_FROM_LEFT = cellPositionFactory.NONE;
            this.TOP_SECOND_FROM_RIGHT = cellPositionFactory.NONE;
        }
        return this;
    }
}


