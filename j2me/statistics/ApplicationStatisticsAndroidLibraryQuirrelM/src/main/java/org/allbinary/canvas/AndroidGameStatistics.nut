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
// package org.allbinary.canvas

::AndroidGameStatistics <- class(::BaseGameStatistics) {
    static jclassname = "AndroidGameStatistics";
    static jpackage = "org.allbinary.canvas";
    static jinterfaces = " ";
    view = null;
    totalOnDraws = 0;
    ANDROID_STRING_ARRAY = null;
    TOTAL_ONDRAWS = null;
    ONDRAWS_RATE = null;

    function initFields_AndroidGameStatistics() {
        this.view = ::BaseViewWrapper.staticGet_NULL_VIEW_WRAPPER();
        this.totalOnDraws = 0;
        this.ANDROID_STRING_ARRAY = ::jnewarray(14, null);
        this.TOTAL_ONDRAWS = " Total onDraws: ";
        this.ONDRAWS_RATE = " onDraws(/10) Sec: ";
    }
    

    function jinit_AndroidGameStatistics_0() {
        ::BaseGameStatistics.jinit_BaseGameStatistics_0.call(this);
        this.initFields_AndroidGameStatistics();
        local stringUtil = ::StringUtil.getInstance_0();
        for (local index = 0; (index < this.ANDROID_STRING_ARRAY.len()); index++) {
            this.ANDROID_STRING_ARRAY[index] = stringUtil.EMPTY_STRING;
        }
        return this;
    }
    

    function initView_1(view) {
        ::BaseGameStatistics.init_0.call(this);
        this.view = ::ViewWrapper().jinit_ViewWrapper_1(view);
        this.totalOnDraws = 0;
    }
    

    function process_0() {
        this.view.postInvalidate_0();
    }
    

    function nextOnDraw_0() {
        this.totalOnDraws++;
    }
    

    function toStringArray_0() {
        local stringArray = ::BaseGameStatistics.toStringArray_0.call(this);
        for (local index = 0; (index < stringArray.len()); index++) {
            this.ANDROID_STRING_ARRAY[index] = stringArray[index];
        }
        local totalTime = this.getTimeDelayHelper_0().getElapsed_1(this.gameTickTimeDelayHelper.startTime);
        totalTime = ((totalTime / 10000));
        this.ANDROID_STRING_ARRAY[10] = this.TOTAL_ONDRAWS;
        this.ANDROID_STRING_ARRAY[11] = ::Long.toString_1(this.totalOnDraws);
        this.ANDROID_STRING_ARRAY[12] = this.ONDRAWS_RATE;
        this.ANDROID_STRING_ARRAY[13] = ::Long.toString_1((this.totalOnDraws / totalTime));
        return this.ANDROID_STRING_ARRAY;
    }
    

    function toString_0() {
        local totalTime = this.getTimeDelayHelper_0().getElapsed_1(this.gameTickTimeDelayHelper.startTime);
        totalTime = ((totalTime / 1000));
        if ((totalTime > 0)) {
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1(::BaseGameStatistics.toStringAt_1.call(this, totalTime));
            if ((this.totalOnDraws > 0)) {
                stringBuffer.append_1(this.TOTAL_ONDRAWS);
                stringBuffer.append_1(::Long.toString_1(this.totalOnDraws));
                stringBuffer.append_1(this.ONDRAWS_RATE);
                local drawsOverTime = ::Long.toString_1((this.totalOnDraws / totalTime));
                stringBuffer.append_1(drawsOverTime);
            }
            return ::jcall(stringBuffer, "toString_0");
        } else {
            return this.NOT;
        }
    }
}


