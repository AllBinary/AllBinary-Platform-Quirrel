/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2007 AllBinary 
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

::PreGameScrollSelectionTouchButtonsBuilder <- class(::BaseTouchInput) {
    static jclassname = "PreGameScrollSelectionTouchButtonsBuilder";
    static jpackage = "org.allbinary.input.motion.button";
    static jinterfaces = " ";
    logUtil = null;

    function initFields_PreGameScrollSelectionTouchButtonsBuilder() {
        this.logUtil = ::LogUtil.getInstance_0();
    }

    function jinit_PreGameScrollSelectionTouchButtonsBuilder_0() {
        ::BaseTouchInput.jinit_BaseTouchInput_0.call(this);
        this.initFields_PreGameScrollSelectionTouchButtonsBuilder();
        return this;
    }
    

    function getList_0() {
        try {
            this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.GET_LIST);
            local list = ::BasicArrayListD().jinit_BasicArrayListD_0();
            local touchButtonLocationHelper = ::TouchButtonLocationHelper().jinit_TouchButtonLocationHelper_0();
            local commonButtons = ::CommonButtons.getInstance_0();
            local basicTouchButtonCellPositionFactory = ::BasicTouchButtonCellPositionFactory().jinit_BasicTouchButtonCellPositionFactory_0();
            local LEFT = ::TouchButton.createButton_6(::BasicTouchInputFactory.getInstance_0().LEFT, ::TouchButtonStrafeLeftResource.getInstance_0(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.TOP_LEFT, touchButtonLocationHelper.getColumnsRemainderHalf_0(), touchButtonLocationHelper.getRowsRemainderHalf_0());
            local RIGHT = ::TouchButton.createButton_6(::BasicTouchInputFactory.getInstance_0().RIGHT, ::TouchButtonStrafeRightResource.getInstance_0(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.TOP_RIGHT, touchButtonLocationHelper.getColumnsRemainderHalf_0(), touchButtonLocationHelper.getRowsRemainderHalf_0());
            local START = ::TouchButton.createButton_6(::BasicTouchInputFactory.getInstance_0().SPECIAL_BUTTON_FIVE, ::TouchButtonStartResource.getInstance_0(), commonButtons.NORMAL_BUTTON, basicTouchButtonCellPositionFactory.BOTTOM_RIGHT, touchButtonLocationHelper.getColumnsRemainderHalf_0(), touchButtonLocationHelper.getRowsRemainderHalf_0());
            list.add_1(LEFT);
            list.add_1(RIGHT);
            list.add_1(START);
            return list;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.GET_LIST, e);
            return ::BasicArrayListUtil.getInstance_0().getImmutableInstance_0();
            } else {
                throw jcaught0;
            }
        }
    }
}


