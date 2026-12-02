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
// package org.allbinary.logic.math

::PrimitiveLongUtil <- class(::JObject) {
    static jclassname = "PrimitiveLongUtil";
    static jpackage = "org.allbinary.logic.math";
    static jinterfaces = " ";
    logUtil = null;
    powerOfTen = 0;
    maxValue = 0;
    maxDigits = 0;
    charArray = null;
    currentTotalDigits = 0;
    primitiveLongSingleton = null;

    function initFields_PrimitiveLongUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        ;
        ;
        ;
        this.currentTotalDigits = 0;
        this.primitiveLongSingleton = ::PrimitiveLongSingleton.getInstance_0();
    }
    

    function createPowerOfTen_1(powerOfTen) {
        local primitiveLongUtil = ::PrimitiveLongUtil().jinit_PrimitiveLongUtil_2(powerOfTen, ::NullUtil.getInstance_0().NULL_OBJECT);
        if (((powerOfTen % 10) != 0)) {
            local logUtil = ::LogUtil.getInstance_0();
            local commonStrings = ::CommonStrings.getInstance_0();
            logUtil.put_4(commonStrings.EXCEPTION, primitiveLongUtil, commonStrings.CONSTRUCTOR, ::Exception().jinit_Exception_1("Max must be power of 10"));
        }
        return primitiveLongUtil;
    }
    

    function jinit_PrimitiveLongUtil_2(powerOfTen, unused) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PrimitiveLongUtil();
        this.maxDigits = ::MathUtil.getInstance_0().getTotalDigits_1(powerOfTen);
        this.powerOfTen = powerOfTen;
        this.maxValue = ::jint((::jint(powerOfTen * 10)) - 1);
        this.charArray = ::jnewarray(this.maxDigits, 0);
        return this;
    }
    

    function getCharArray_1(value) {
        if ((value < 10)) {
            this.setCurrentTotalDigits_1(1);
            return this.primitiveLongSingleton.NUMBER_CHAR_ARRAYS[value];
        }
        if ((value > this.maxValue)) {
            this.setCurrentTotalDigits_1(3);
            return this.primitiveLongSingleton.UNK;
        }
        local index = 0;
        local div = this.powerOfTen;
        local lastValue = 0;
        while ((div >= 1)) {
            local digit = ::jint((::jint(value - lastValue)) / div);
            if (((digit >= 0) && (digit < 10))) {
                if (((digit == 0) && (index == 0))) {
                } else {
                    this.charArray[index++] = this.primitiveLongSingleton.NUMBER_CHAR_ARRAY[digit];
                }
                lastValue = ::jint(lastValue + ::jint(digit * div));
            }
            div = ::jint(div / 10);
        }
        this.setCurrentTotalDigits_1(index);
        return this.charArray;
    }
    

    function setCurrentTotalDigits_1(currentTotalDigits) {
        this.currentTotalDigits = currentTotalDigits;
    }
    

    function getCurrentTotalDigits_0() {
        return this.currentTotalDigits;
    }
    

    function getMaxDigits_0() {
        return this.maxDigits;
    }
}


