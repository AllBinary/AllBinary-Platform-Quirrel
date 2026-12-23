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
// package org.allbinary.game.layer.hud.basic

::VelocityWidget <- class(::BasicHud) {
    static jclassname = "VelocityWidget";
    static jpackage = "org.allbinary.game.layer.hud.basic";
    static jinterfaces = " ";
    KILOMETERS_PER_HOUR_STR = null;
    totalChars = 0;
    velocity = 0;
    maxVelocity = 0;
    string = null;
    totalDigits = 0;
    powerOfTenVelocity = 0;
    primitiveLongUtil = null;
    offset = 0;
    offset2 = 0;

    function initFields_VelocityWidget() {
        this.KILOMETERS_PER_HOUR_STR = [' ', 'k', 'm', '/', 'h'];
        this.totalChars = this.KILOMETERS_PER_HOUR_STR.len();
        ;
        ;
        this.string = ::PrimitiveLongSingleton.getInstance_0().ZERO;
        this.totalDigits = 1;
        ;
        ;
        this.offset = 0;
        this.offset2 = 0;
    }
    

    function jinit_VelocityWidget_4(powerOfTenVelocity, location, direction, basicColor) {
        ::BasicHud.jinit_BasicHud_4.call(this, location, direction, 2, basicColor);
        this.initFields_VelocityWidget();
        this.powerOfTenVelocity = powerOfTenVelocity;
        this.maxVelocity = powerOfTenVelocity;
        this.velocity = 0;
        this.primitiveLongUtil = ::PrimitiveLongUtil.createPowerOfTen_1(powerOfTenVelocity);
        this.updateMaxHeight = 14;
        return this;
    }
    

    function updateMeasurement_1(graphics) {
        local font = graphics.getFont_0();
        this.updateMaxWidth = ::jint(font.getSize_0() * (::jint(::jint(5 + ::MathUtil.getInstance_0().getTotalDigits_1(this.powerOfTenVelocity)) + 1)));
        ::BasicHud.updateMeasurement_1.call(this, graphics);
        this.offset = ::jint(::MyFontProcessor.defaultStringWidth_2(font, this.primitiveLongUtil.getMaxDigits_0()) + ::MyFontProcessor.defaultStringWidth_2(font, 2));
        this.offset2 = ::jint(::jint(this.offset - ::MyFontProcessor.defaultStringWidth_2(font, this.totalDigits)) - ::MyFontProcessor.defaultStringWidth_2(font, 2));
    }
    

    function get_0() {
        return this.velocity;
    }
    

    function add_1(value) {
        this.set_1(::jint(this.velocity + value));
    }
    

    function set_1(value) {
        local lastVelocity = this.velocity;
        this.velocity = value;
        if ((this.velocity > this.maxVelocity)) {
            this.velocity = 0;
        }
        if ((lastVelocity != this.velocity)) {
            this.string = this.primitiveLongUtil.getCharArray_1(::jint(this.velocity * 18));
            if (::OpenGLFeatureUtil.getInstance_0().isAnyThreed_0()) {
                this.totalDigits = ::jint(this.primitiveLongUtil.getCurrentTotalDigits_0() + 1);
            } else {
                this.totalDigits = this.primitiveLongUtil.getCurrentTotalDigits_0();
            }
            this.myFontProcessor = this.updateMyFontProcessor;
        }
    }
    

    function reduce_1(value) {
        this.set_1(::jint(this.velocity - value));
    }
    

    function paint_1(graphics) {
        ::BasicHud.paintDXY_9.call(this, graphics, this.string, 0, this.totalDigits, this.KILOMETERS_PER_HOUR_STR, 0, this.totalChars, this.offset2, this.offset);
    }
}


