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
// package org.allbinary.graphics.displayable

::DisplayInfoSingleton <- class(::JObject) {
    static jclassname = "DisplayInfoSingleton";
    static jpackage = "org.allbinary.graphics.displayable";
    static jinterfaces = " ";
    static jclinitstate = [0, "DisplayInfoSingleton"];
    logUtil = null;
    commonLabels = null;
    commonSeps = null;
    commonStrings = null;
    ORIENTATION = null;
    ADJUSTING_FOR_SCALING_IN_PORTRAIT = null;
    ADJUSTING_FOR_SCALING_IN_LANDSCAPE = null;
    last = null;
    lastHalf = null;
    full = null;
    top = 0;
    left = 0;
    xOffset = 0;
    yOffset = 0;
    scaleLargestTo = 0.0;
    WIDTH = 0;
    HEIGHT = 0;
    CUSTOM_WIDTH = 0;
    CUSTOM_HEIGHT = 0;
    scalableListener = null;
    displayRatio = 0.0;
    ratio = 0.0;
    SET_LAST_SIZE_METHOD_NAME = null;
    FULL_WIDTH = null;
    FULL_HEIGHT = null;
    LAST_WIDTH = null;
    LAST_HEIGHT = null;
    PORTRAIT = null;
    LANDSCAPE = null;
    displayChangeEvent = null;
    FIRE_METHOD_NAME = null;
    REASON = null;
    UPDATE_FROM_ORIENTATION_CHANGE = null;
    list = null;
    DISPLAY_INFO = null;
    FULL = null;
    LAST = null;
    LAST_HALF = null;

    function initFields_DisplayInfoSingleton() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonLabels = ::CommonLabels.getInstance_0();
        this.commonSeps = ::CommonSeps.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.ORIENTATION = "ORIENTATION";
        this.ADJUSTING_FOR_SCALING_IN_PORTRAIT = "Adjusting for Scaling in portrait display ratio: ";
        this.ADJUSTING_FOR_SCALING_IN_LANDSCAPE = "Adjusting for Scaling in landscape display ratio: ";
        this.last = ::jnewarray(4, 0);
        this.lastHalf = ::jnewarray(4, 0);
        this.full = ::jnewarray(4, 0);
        ;
        ;
        ;
        ;
        ;
        this.WIDTH = 0;
        this.HEIGHT = 1;
        this.CUSTOM_WIDTH = 2;
        this.CUSTOM_HEIGHT = 3;
        this.scalableListener = ::BaseScalable().jinit_BaseScalable_0();
        ;
        this.ratio = ::jtofloat(1.0);
        this.SET_LAST_SIZE_METHOD_NAME = "setLastSize";
        this.FULL_WIDTH = " FullWidth: ";
        this.FULL_HEIGHT = " FullHeight: ";
        this.LAST_WIDTH = "LastWidth: ";
        this.LAST_HEIGHT = " LastHeight: ";
        this.PORTRAIT = "Portrait";
        this.LANDSCAPE = "Landscape";
        this.displayChangeEvent = ::DisplayChangeEvent().jinit_DisplayChangeEvent_1(this);
        this.FIRE_METHOD_NAME = "fire";
        this.REASON = "reason: ";
        this.UPDATE_FROM_ORIENTATION_CHANGE = "Updating from Orientation Change ";
        this.list = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.DISPLAY_INFO = "Display Info: ";
        this.FULL = "full";
        this.LAST = "last";
        this.LAST_HALF = "lastHalf";
    }
    function staticGet_SINGLETON() {
        if (::DisplayInfoSingleton.jclinitstate[0] != 3) {
            ::jclinit(::DisplayInfoSingleton);
            if (!("DisplayInfoSingleton.SINGLETON" in ::jstatic)) {
                ::jstatic["DisplayInfoSingleton.SINGLETON"] <- null;
                ::jstatic["DisplayInfoSingleton.SINGLETON"] <- ::DisplayInfoSingleton().jinit_DisplayInfoSingleton_0();
            }
        }
        return ::jstatic["DisplayInfoSingleton.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::DisplayInfoSingleton.jclinitstate[0] != 3) ::jclinit(::DisplayInfoSingleton);
        ::jstatic["DisplayInfoSingleton.SINGLETON"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::DisplayInfoSingleton, ["SINGLETON"]);
    }
    

    function getInstance_0() {
        return ::DisplayInfoSingleton.staticGet_SINGLETON();
    }
    

    function jinit_DisplayInfoSingleton_0() {
        if (::DisplayInfoSingleton.jclinitstate[0] != 3) ::jclinit(::DisplayInfoSingleton);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_DisplayInfoSingleton();
        local size = this.last.len();
        for (local index = 0; (index < size); index++) {
            this.last[index] = 0;
            this.lastHalf[index] = 0;
            this.full[index] = 0;
        }
        if (::AndroidUtil.isAndroid_0()) {
            this.scaleLargestTo = 640.0;
        } else {
            this.scaleLargestTo = 1080.0;
        }
        return this;
    }
    

    function getLastHalf_0() {
        return this.lastHalf;
    }
    

    function getLast_0() {
        return this.last;
    }
    

    function getFull_0() {
        return this.full;
    }
    

    function getScaleLargestTo_0() {
        return this.scaleLargestTo;
    }
    

    function setScaleLargestTo_1(scaleLargestTo) {
        this.scaleLargestTo = ::jtofloat(scaleLargestTo);
    }
    

    function setLastSize_3(aLastWidth, aLastHeight, reason) {
        if (((this.full[this.WIDTH] != aLastWidth) || (this.full[this.HEIGHT] != aLastHeight))) {
            this.setLastSizeForce_3(aLastWidth, aLastHeight, reason);
        }
    }
    

    function setLastSizeForce_3(aLastWidth, aLastHeight, reason) {
        local stringMaker = ::StringMaker().jinit_StringMaker_0();
        this.logUtil.putF_3(::jcall(stringMaker.append_1(::CommonLabels.getInstance_0().START_LABEL).append_1(reason), "toString_0"), this, this.SET_LAST_SIZE_METHOD_NAME);
        local aFullWidth = aLastWidth;
        local aFullHeight = aLastHeight;
        stringMaker.delete_2(0, ::jcall(stringMaker, "length_0"));
        this.logUtil.putF_3(::jcall(stringMaker.append_1(this.FULL_WIDTH).appendint_1(aFullWidth).append_1(this.FULL_HEIGHT).appendint_1(aFullHeight).append_1(this.toString_0()), "toString_0"), this, this.SET_LAST_SIZE_METHOD_NAME);
        local operatingSystemInterface = ::OperatingSystemFactory.getInstance_0().getOperatingSystemInstance_0();
        if (operatingSystemInterface.isOverScan_0()) {
            aLastWidth = (::jint(aLastWidth * operatingSystemInterface.getOverScanXPercent_0()) / 100);
            aLastHeight = (::jint(aLastHeight * operatingSystemInterface.getOverScanYPercent_0()) / 100);
        }
        if (operatingSystemInterface.isScalable_0()) {
            if (this.isPortraitWH_2(aLastWidth, aLastHeight)) {
                if ((::jtofloat(aLastHeight) > this.scaleLargestTo)) {
                    this.displayRatio = ::jtofloat(::jfdiv(this.scaleLargestTo, (::jtofloat(aLastHeight)).tofloat()));
                    this.ratio = ::jtofloat((this.scaleLargestTo != 0 ? (::jtofloat(aLastHeight)).tofloat() / this.scaleLargestTo : ::jfdiv((::jtofloat(aLastHeight)).tofloat(), this.scaleLargestTo)));
                    stringMaker.delete_2(0, ::jcall(stringMaker, "length_0"));
                    this.logUtil.putF_3(::jcall(stringMaker.append_1(this.ADJUSTING_FOR_SCALING_IN_PORTRAIT).appendfloat_1(this.displayRatio), "toString_0"), this, this.SET_LAST_SIZE_METHOD_NAME);
                    aLastWidth = ::jd2i((::jtofloat(::jtofloat(aLastWidth) * this.displayRatio)));
                    aLastHeight = ::jd2i((::jtofloat(::jtofloat(aLastHeight) * this.displayRatio)));
                    this.scalableListener.scale_1(this.ratio);
                } else {
                    this.ratio = ::jtofloat(1.0);
                    this.scalableListener.scale_1(this.ratio);
                }
            } else {
                if ((::jtofloat(aLastWidth) > this.scaleLargestTo)) {
                    this.displayRatio = ::jtofloat(::jfdiv(this.scaleLargestTo, (::jtofloat(aLastWidth)).tofloat()));
                    this.ratio = ::jtofloat((this.scaleLargestTo != 0 ? (::jtofloat(aLastWidth)).tofloat() / this.scaleLargestTo : ::jfdiv((::jtofloat(aLastWidth)).tofloat(), this.scaleLargestTo)));
                    stringMaker.delete_2(0, ::jcall(stringMaker, "length_0"));
                    this.logUtil.putF_3(::jcall(stringMaker.append_1(this.ADJUSTING_FOR_SCALING_IN_LANDSCAPE).appendfloat_1(this.displayRatio), "toString_0"), this, this.SET_LAST_SIZE_METHOD_NAME);
                    aLastWidth = ::jd2i((::jtofloat(::jtofloat(aLastWidth) * this.displayRatio)));
                    aLastHeight = ::jd2i((::jtofloat(::jtofloat(aLastHeight) * this.displayRatio)));
                    this.scalableListener.scale_1(this.ratio);
                } else {
                    this.ratio = ::jtofloat(1.0);
                    this.scalableListener.scale_1(this.ratio);
                }
            }
        }
        stringMaker.delete_2(0, ::jcall(stringMaker, "length_0"));
        this.logUtil.putF_3(::jcall(stringMaker.append_1(this.LAST_WIDTH).appendint_1(aLastWidth).append_1(this.LAST_HEIGHT).appendint_1(aLastHeight), "toString_0"), this, this.SET_LAST_SIZE_METHOD_NAME);
        this.xOffset = ::jint(aFullWidth - aLastWidth);
        this.yOffset = ::jint(aFullHeight - aLastHeight);
        this.left = this.scalableListener.getLeft_1(this.xOffset);
        this.top = this.scalableListener.getTop_1(this.yOffset);
        this.full[this.WIDTH] = aFullWidth;
        this.full[this.HEIGHT] = aFullHeight;
        this.last[this.WIDTH] = aLastWidth;
        { let jix1 = this.WIDTH; this.lastHalf[jix1] = ((this.last[this.WIDTH] >> (1 & 31))) };
        this.last[this.HEIGHT] = aLastHeight;
        { let jix1 = this.HEIGHT; this.lastHalf[jix1] = ((this.last[this.HEIGHT] >> (1 & 31))) };
        ::SWTJOGLProcessor.getInstance_0().setCustom_3(aLastWidth, aLastHeight, this.ratio);
        this.add_1(this.SET_LAST_SIZE_METHOD_NAME);
    }
    

    function isPortraitWH_2(lastWidth, lastHeight) {
        if ((lastHeight > lastWidth)) {
            return true;
        } else {
            return false;
        }
    }
    

    function isPortrait_0() {
        return this.isPortraitWH_2(this.last[this.WIDTH], this.last[this.HEIGHT]);
    }
    

    function add_1(reason) {
        local stringMaker = ::StringMaker().jinit_StringMaker_0();
        this.logUtil.putF_3(::jcall(stringMaker.append_1(this.REASON).append_1(reason), "toString_0"), this, this.FIRE_METHOD_NAME);
        stringMaker.delete_2(0, ::jcall(stringMaker, "length_0"));
        this.logUtil.putF_3(this.toStringAppend_1(stringMaker), this, this.FIRE_METHOD_NAME);
        this.list.add_1(reason);
    }
    

    function process_0() {
        try {
            if ((this.list.size_0() > 0)) {
                this.processForced_0();
            }
            this.list.clear_0();
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            ::PreLogUtil.putOE_4(this.commonStrings.EXCEPTION, this, this.FIRE_METHOD_NAME, e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function processForced_0() {
        try {
            local swtJOGLProcessor = ::SWTJOGLProcessor.getInstance_0();
            swtJOGLProcessor.clear_0();
            ::DisplayChangeEventHandler.getInstance_0().fireEvent_1(this.displayChangeEvent);
            ::LastDisplayChangeEventHandler.getInstance_0().fireEvent_1(this.displayChangeEvent);
            swtJOGLProcessor.onSurfaceChanged_0();
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            ::PreLogUtil.putOE_4(this.commonStrings.EXCEPTION, this, this.FIRE_METHOD_NAME, e);
            } else {
                throw jcaught1;
            }
        }
    }
    

    function update_2(displayable, reason) {
        local aLastWidth = displayable.getWidth_0();
        local aLastHeight = displayable.getHeight_0();
        local aFullWidth = aLastWidth;
        local aFullHeight = aLastHeight;
        local stringMaker = ::StringMaker().jinit_StringMaker_0();
        this.logUtil.putF_3(::jcall(stringMaker.append_1(::CommonLabels.getInstance_0().START_LABEL).append_1(reason).append_1(this.LAST_WIDTH).appendint_1(aLastWidth).append_1(this.LAST_HEIGHT).appendint_1(aLastHeight).append_1(this.commonSeps.SPACE).append_1(this.toString_0()), "toString_0"), this, this.commonStrings.UPDATE);
        if (((aLastWidth > 0) && (aLastHeight > 0))) {
            local features = ::Features.getInstance_0();
            local openGLFeatureFactory = ::OpenGLFeatureFactory.getInstance_0();
            if (((!features.isDefault_1(openGLFeatureFactory.OPENGL) || (this.last[this.WIDTH] != aLastWidth)) || (this.last[this.HEIGHT] != aLastHeight))) {
                stringMaker.delete_2(0, ::jcall(stringMaker, "length_0"));
                this.logUtil.putF_3(::jcall(stringMaker.append_1(this.UPDATE_FROM_ORIENTATION_CHANGE), "toString_0"), this, this.commonStrings.UPDATE);
                local operatingSystemInterface = ::OperatingSystemFactory.getInstance_0().getOperatingSystemInstance_0();
                if (operatingSystemInterface.isOverScan_0()) {
                    aLastWidth = (::jint(aLastWidth * operatingSystemInterface.getOverScanXPercent_0()) / 100);
                    aLastHeight = (::jint(aLastHeight * operatingSystemInterface.getOverScanYPercent_0()) / 100);
                }
                if (operatingSystemInterface.isScalable_0()) {
                    if (this.isPortraitWH_2(aLastWidth, aLastHeight)) {
                        if ((::jtofloat(aLastHeight) > this.scaleLargestTo)) {
                            this.displayRatio = ::jtofloat(::jfdiv(this.scaleLargestTo, (::jtofloat(aLastHeight)).tofloat()));
                            this.ratio = ::jtofloat((this.scaleLargestTo != 0 ? (::jtofloat(aLastHeight)).tofloat() / this.scaleLargestTo : ::jfdiv((::jtofloat(aLastHeight)).tofloat(), this.scaleLargestTo)));
                            stringMaker.delete_2(0, ::jcall(stringMaker, "length_0"));
                            this.logUtil.putF_3(::jcall(stringMaker.append_1(this.ADJUSTING_FOR_SCALING_IN_PORTRAIT).appendfloat_1(this.displayRatio), "toString_0"), this, this.commonStrings.UPDATE);
                            aLastWidth = ::jd2i((::jtofloat(::jtofloat(aLastWidth) * this.displayRatio)));
                            aLastHeight = ::jd2i((::jtofloat(::jtofloat(aLastHeight) * this.displayRatio)));
                            this.scalableListener.scale_1(this.ratio);
                        } else {
                            this.ratio = ::jtofloat(1.0);
                            this.scalableListener.scale_1(this.ratio);
                        }
                    } else {
                        if ((::jtofloat(aLastWidth) > this.scaleLargestTo)) {
                            this.displayRatio = ::jtofloat(::jfdiv(this.scaleLargestTo, (::jtofloat(aLastWidth)).tofloat()));
                            this.ratio = ::jtofloat((this.scaleLargestTo != 0 ? (::jtofloat(aLastWidth)).tofloat() / this.scaleLargestTo : ::jfdiv((::jtofloat(aLastWidth)).tofloat(), this.scaleLargestTo)));
                            stringMaker.delete_2(0, ::jcall(stringMaker, "length_0"));
                            this.logUtil.putF_3(::jcall(stringMaker.append_1(this.ADJUSTING_FOR_SCALING_IN_LANDSCAPE).appendfloat_1(this.displayRatio), "toString_0"), this, this.commonStrings.UPDATE);
                            aLastWidth = ::jd2i((::jtofloat(::jtofloat(aLastWidth) * this.displayRatio)));
                            aLastHeight = ::jd2i((::jtofloat(::jtofloat(aLastHeight) * this.displayRatio)));
                            this.scalableListener.scale_1(this.ratio);
                        } else {
                            this.ratio = ::jtofloat(1.0);
                            this.scalableListener.scale_1(this.ratio);
                        }
                    }
                }
                stringMaker.delete_2(0, ::jcall(stringMaker, "length_0"));
                this.logUtil.putF_3(::jcall(stringMaker.append_1(this.UPDATE_FROM_ORIENTATION_CHANGE).append_1(this.LAST_WIDTH).appendint_1(aLastWidth).append_1(this.LAST_HEIGHT).appendint_1(aLastHeight), "toString_0"), this, this.commonStrings.UPDATE);
                this.xOffset = ::jint(aFullWidth - aLastWidth);
                this.yOffset = ::jint(aFullHeight - aLastHeight);
                this.left = this.scalableListener.getLeft_1(this.xOffset);
                this.top = this.scalableListener.getTop_1(this.yOffset);
                this.full[this.WIDTH] = aFullWidth;
                this.full[this.HEIGHT] = aFullHeight;
                this.last[this.WIDTH] = aLastWidth;
                { let jix1 = this.WIDTH; this.lastHalf[jix1] = ((this.last[this.WIDTH] >> (1 & 31))) };
                this.last[this.HEIGHT] = aLastHeight;
                { let jix1 = this.HEIGHT; this.lastHalf[jix1] = ((this.last[this.HEIGHT] >> (1 & 31))) };
                ::SWTJOGLProcessor.getInstance_0().setCustom_3(aLastWidth, aLastHeight, this.ratio);
                this.add_1(this.commonStrings.UPDATE);
            }
        }
    }
    

    function toString_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        return this.toStringAppend_1(stringBuffer);
    }
    

    function toStringAppend_1(stringBuffer) {
        stringBuffer.append_1(this.DISPLAY_INFO);
        stringBuffer.append_1(this.FULL);
        stringBuffer.append_1(this.commonLabels.WIDTH_LABEL);
        stringBuffer.appendint_1(this.full[this.WIDTH]);
        stringBuffer.append_1(this.commonSeps.SPACE);
        stringBuffer.append_1(this.FULL);
        stringBuffer.append_1(this.commonLabels.HEIGHT_LABEL);
        stringBuffer.appendint_1(this.full[this.HEIGHT]);
        stringBuffer.append_1(this.commonSeps.SPACE);
        stringBuffer.append_1(this.LAST);
        stringBuffer.append_1(this.commonLabels.WIDTH_LABEL);
        stringBuffer.appendint_1(this.last[this.WIDTH]);
        stringBuffer.append_1(this.commonSeps.SPACE);
        stringBuffer.append_1(this.LAST);
        stringBuffer.append_1(this.commonLabels.HEIGHT_LABEL);
        stringBuffer.appendint_1(this.last[this.HEIGHT]);
        stringBuffer.append_1(this.commonSeps.SPACE);
        stringBuffer.append_1(this.LAST_HALF);
        stringBuffer.append_1(this.commonLabels.WIDTH_LABEL);
        stringBuffer.appendint_1(this.lastHalf[this.WIDTH]);
        stringBuffer.append_1(this.commonSeps.SPACE);
        stringBuffer.append_1(this.LAST_HALF);
        stringBuffer.append_1(this.commonLabels.HEIGHT_LABEL);
        stringBuffer.appendint_1(this.lastHalf[this.HEIGHT]);
        stringBuffer.append_1(this.commonSeps.SPACE);
        stringBuffer.append_1((this.isPortrait_0() ? this.PORTRAIT : this.LANDSCAPE));
        return ::jcall(stringBuffer, "toString_0");
    }
    

    function getTop_0() {
        return this.top;
    }
    

    function getLeft_0() {
        return this.left;
    }
    

    function getLastWidth_0() {
        return this.last[this.WIDTH];
    }
    

    function getLastHeight_0() {
        return this.last[this.HEIGHT];
    }
    

    function getLastHalfWidth_0() {
        return this.lastHalf[this.WIDTH];
    }
    

    function getLastHalfHeight_0() {
        return this.lastHalf[this.HEIGHT];
    }
    

    function getCustomLastWidth_0() {
        return this.last[this.CUSTOM_WIDTH];
    }
    

    function getCustomLastHeight_0() {
        return this.last[this.CUSTOM_HEIGHT];
    }
    

    function getRawLastWidth_0() {
        return this.last[this.WIDTH];
    }
    

    function getRawLastHeight_0() {
        return this.last[this.HEIGHT];
    }
    

    function setCustom_2(width, height) {
        this.last[this.CUSTOM_WIDTH] = width;
        { let jix1 = this.CUSTOM_WIDTH; this.lastHalf[jix1] = ((this.last[this.CUSTOM_WIDTH] >> (1 & 31))) };
        this.last[this.CUSTOM_HEIGHT] = height;
        { let jix1 = this.CUSTOM_HEIGHT; this.lastHalf[jix1] = ((this.last[this.CUSTOM_HEIGHT] >> (1 & 31))) };
    }
    

    function setScalableListener_1(scalableListener) {
        this.scalableListener = scalableListener;
    }
    

    function getScalableListener_0() {
        return this.scalableListener;
    }
    

    function getRatio_0() {
        return this.ratio;
    }
    

    function getDisplayRatio_0() {
        return this.displayRatio;
    }
    

    function setOffset_2(left, top) {
        this.left = left;
    }
    

    function getxOffset_0() {
        return this.xOffset;
    }
    

    function getyOffset_0() {
        return this.yOffset;
    }
}


