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
// package org.allbinary.game.ag.layer.hud.basic

::NumberStringHud <- class(::BasicHud) {
    static jclassname = "NumberStringHud";
    static jpackage = "org.allbinary.game.ag.layer.hud.basic";
    static jinterfaces = " PaintableInterface ";
    primitiveLongUtil = null;
    prependString = null;
    PREPEND_STRING = null;
    value = 0;
    max = 0;
    offset = 0;
    valueString = null;
    valueTotalDigits = 0;

    function initFields_NumberStringHud() {
        ;
        ;
        ;
        ;
        ;
        this.offset = 0;
        ;
        this.valueTotalDigits = 0;
    }
    

    function jinit_NumberStringHud_6(prependString, max, location, direction, bufferZone, basicColor) {
        ::BasicHud.jinit_BasicHud_4.call(this, location, direction, bufferZone, basicColor);
        this.initFields_NumberStringHud();
        this.prependString = prependString;
        this.PREPEND_STRING = ::jcall(prependString, "toCharArray_0");
        this.valueString = ::PrimitiveLongSingleton.getInstance_0().NUMBER_CHAR_ARRAYS[0];
        this.primitiveLongUtil = ::PrimitiveLongUtil.createPowerOfTen_1(::jint(max + 1));
        this.max = max;
        this.value = 0;
        if ((direction == 0)) {
            throw ::RuntimeException().jinit_RuntimeException_1(::BasicHudFactory.getInstance_0().DIRECTION_EXCEPTION);
        }
        return this;
    }
    

    function updateMeasurement_1(graphics) {
        local font = graphics.getFont_0();
        this.offset = ::jint(font.stringWidth_1(this.prependString) + ::MyFontProcessor.defaultCharWidth_1(font));
        ::BasicHud.updateMeasurement_1.call(this, graphics);
    }
    

    function get_0() {
        return this.value;
    }
    

    function add_1(value) {
        this.set_1(::jint(this.value + value));
    }
    

    function set_1(value) {
        this.value = value;
        if ((this.value > this.max)) {
            this.value = 0;
        }
        this.valueString = this.primitiveLongUtil.getCharArray_1(this.value);
        this.valueTotalDigits = this.primitiveLongUtil.getCurrentTotalDigits_0();
    }
    

    function reduce_1(value) {
        this.set_1(::jint(this.value - value));
    }
    

    function paint_1(graphics) {
        ::BasicHud.paintDX_8.call(this, graphics, this.PREPEND_STRING, 0, this.PREPEND_STRING.len(), this.valueString, 0, this.valueTotalDigits, this.offset);
    }
    

    function paintXY_3(graphics, x, y) {
        this.myFontProcessor.process_1(graphics);
        local charArray = this.PREPEND_STRING;
        local len = this.PREPEND_STRING.len();
        local charArray2 = this.valueString;
        local len2 = this.valueTotalDigits;
        this.basicSetColorUtil.setBasicColorP_2(graphics, this.getBasicColorP_0());
        graphics.drawChars_6(charArray, 0, len, x, y, 0);
        graphics.drawChars_6(charArray2, 0, len2, ::jint(x - this.offset), y, 0);
    }
    

    function paintThreed_1(graphics) {
    }
}


