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

::BaseGameStatistics <- class(::JObject) {
    static jclassname = "BaseGameStatistics";
    static jpackage = "org.allbinary.canvas";
    static jinterfaces = " ";
    timeDelayHelper = null;
    updateDelayHelper = null;
    totalRefreshes = 0;
    totalFrames = 0;
    gameTickTimeDelayHelper = null;
    DEFAULT_SCALE_FACTOR = 0;
    NOT = null;
    EMPTY_STRING = null;
    STRING_ARRAY = null;
    SPACE_CHAR = 0;
    PLUS_CHAR = 0;
    X_CHAR = 0;
    CHAR_ARRAY = null;
    primitiveLongSingleton = null;

    function initFields_BaseGameStatistics() {
        this.timeDelayHelper = ::TimeDelayHelper().jinit_TimeDelayHelper_1(::Integer.staticGet_MAX_VALUE());
        this.updateDelayHelper = ::TimeDelayHelper().jinit_TimeDelayHelper_1(2000);
        this.totalRefreshes = 0;
        this.totalFrames = 0;
        this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
        this.DEFAULT_SCALE_FACTOR = ::ScaleFactorFactory.getInstance_0().DEFAULT_SCALE_FACTOR;
        this.NOT = "Not enough Time to Calculate";
        this.EMPTY_STRING = ::StringUtil.getInstance_0().EMPTY_STRING;
        this.STRING_ARRAY = [" Total Time: ", this.EMPTY_STRING, " Total Frames: ", this.EMPTY_STRING, " Frames/10 Sec: ", this.EMPTY_STRING, " Total Paints: ", this.EMPTY_STRING, " Paints/10 Sec: ", this.EMPTY_STRING];
        this.SPACE_CHAR = ' ';
        this.PLUS_CHAR = '+';
        this.X_CHAR = 'X';
        this.CHAR_ARRAY = [['F', 'r', 'a', 'm', 'e', 's', '/', '1', '0', ' ', 'S', 'e', 'c', ':'], ['X', 'X'], ['P', 'a', 'i', 'n', 't', 's', '/', '1', '0', ' ', 'S', 'e', 'c', ':'], ['X', 'X']];
        this.primitiveLongSingleton = ::PrimitiveLongSingleton.getInstance_0();
    }
    

    function jinit_BaseGameStatistics_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BaseGameStatistics();
        return this;
    }
    

    function init_0() {
        this.timeDelayHelper.setStartTimeTNT_0();
        this.totalRefreshes = 0;
        this.totalFrames = 0;
    }
    

    function add_1(string) {
    }
    

    function process_0() {
    }
    

    function nextFrame_0() {
        this.totalFrames++;
    }
    

    function nextRefresh_0() {
        this.totalRefreshes++;
    }
    

    function getRefreshRate_0() {
        local elapsed = this.timeDelayHelper.getElapsed_1(this.gameTickTimeDelayHelper.startTime);
        if ((elapsed > 1)) {
            local time = ::jshort(((this.totalRefreshes / ((elapsed >> (this.DEFAULT_SCALE_FACTOR & 63))))));
            return time;
        } else {
            return 0;
        }
    }
    

    function getTimeDelayHelper_0() {
        return this.timeDelayHelper;
    }
    

    function to2DCharArray_0() {
        local totalTime = this.timeDelayHelper.getElapsed_1(this.gameTickTimeDelayHelper.startTime);
        totalTime = ((totalTime >> (this.DEFAULT_SCALE_FACTOR & 63)));
        if (((totalTime > 0) && this.updateDelayHelper.isTime_1(this.gameTickTimeDelayHelper.startTime))) {
            local framesPerSec = ::jint(((this.totalFrames / totalTime)));
            if ((framesPerSec < 10)) {
                this.CHAR_ARRAY[1][0] = this.SPACE_CHAR;
                this.CHAR_ARRAY[1][1] = this.primitiveLongSingleton.NUMBER_CHAR_ARRAY[framesPerSec];
            } else if ((framesPerSec < 100)) {
                local tens = ::jint(framesPerSec / 10);
                local removeTens = ::jint(tens * 10);
                this.CHAR_ARRAY[1][0] = this.primitiveLongSingleton.NUMBER_CHAR_ARRAY[tens];
                this.CHAR_ARRAY[1][1] = this.primitiveLongSingleton.NUMBER_CHAR_ARRAY[::jint(framesPerSec - removeTens)];
            } else {
                this.CHAR_ARRAY[1][0] = this.PLUS_CHAR;
                this.CHAR_ARRAY[1][1] = this.PLUS_CHAR;
            }
            local refreshesPerSec = ::jint(((this.totalRefreshes / totalTime)));
            if ((refreshesPerSec < 10)) {
                this.CHAR_ARRAY[3][0] = this.X_CHAR;
                this.CHAR_ARRAY[3][1] = this.primitiveLongSingleton.NUMBER_CHAR_ARRAY[refreshesPerSec];
            } else if ((refreshesPerSec < 100)) {
                local tens = ::jint(refreshesPerSec / 10);
                local removeTens = ::jint(tens * 10);
                this.CHAR_ARRAY[3][0] = this.primitiveLongSingleton.NUMBER_CHAR_ARRAY[::jint(refreshesPerSec / 10)];
                this.CHAR_ARRAY[3][1] = this.primitiveLongSingleton.NUMBER_CHAR_ARRAY[::jint(refreshesPerSec - removeTens)];
            } else {
                this.CHAR_ARRAY[3][0] = this.PLUS_CHAR;
                this.CHAR_ARRAY[3][1] = this.PLUS_CHAR;
            }
        }
        return this.CHAR_ARRAY;
    }
    

    function toStringArray_0() {
        local totalTime = this.timeDelayHelper.getElapsed_1(this.gameTickTimeDelayHelper.startTime);
        totalTime = ((totalTime / 10000));
        if ((totalTime > 0)) {
            this.STRING_ARRAY[1] = ::Long.toString_1(totalTime);
            this.STRING_ARRAY[3] = ::Long.toString_1(this.totalFrames);
            this.STRING_ARRAY[5] = ::Long.toString_1((this.totalFrames / totalTime));
            this.STRING_ARRAY[7] = ::Long.toString_1(this.totalRefreshes);
            this.STRING_ARRAY[9] = ::Long.toString_1((this.totalRefreshes / totalTime));
        } else {
            local string = this.EMPTY_STRING;
            this.STRING_ARRAY[1] = string;
            this.STRING_ARRAY[3] = string;
            this.STRING_ARRAY[5] = string;
            this.STRING_ARRAY[7] = string;
            this.STRING_ARRAY[9] = string;
        }
        return this.STRING_ARRAY;
    }
    

    function toStringAt_1(totalTime) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(this.STRING_ARRAY[0]);
        stringBuffer.appendlong_1(totalTime);
        stringBuffer.append_1(this.STRING_ARRAY[2]);
        stringBuffer.appendlong_1(this.totalFrames);
        stringBuffer.append_1(this.STRING_ARRAY[4]);
        stringBuffer.appendlong_1((this.totalFrames / totalTime));
        if ((this.totalRefreshes > 0)) {
            stringBuffer.append_1(this.STRING_ARRAY[6]);
            stringBuffer.appendlong_1(this.totalRefreshes);
            stringBuffer.append_1(this.STRING_ARRAY[8]);
            stringBuffer.appendlong_1((this.totalRefreshes / totalTime));
            stringBuffer.append_1(::CommonSeps.getInstance_0().NEW_LINE);
        }
        return ::jcall(stringBuffer, "toString_0");
    }
    

    function toString_0() {
        local totalTime = this.timeDelayHelper.getElapsed_1(this.gameTickTimeDelayHelper.startTime);
        totalTime = ((totalTime / 1000));
        if ((totalTime > 0)) {
            return this.toStringAt_1(totalTime);
        } else {
            return this.NOT;
        }
    }
}


