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

//super.paint(graphics, positionString, currentPostString, offset2, offset);
::PositionWidget <- class(::BasicHud) {
    static jclassname = "PositionWidget";
    static jpackage = "org.allbinary.game.layer.hud.basic";
    static jinterfaces = " ";
    position = 0;
    positionString = null;

    function initFields_PositionWidget() {
        this.position = 0;
        this.positionString = ::StringUtil.getInstance_0().EMPTY_STRING;
    }
    

    function jinit_PositionWidget_4(position, location, direction, basicColor) {
        ::BasicHud.jinit_BasicHud_4.call(this, location, direction, 2, basicColor);
        this.initFields_PositionWidget();
        this.updateMaxHeight = 10;
        this.updateMaxWidth = 40;
        return this;
    }
    

    function get_0() {
        return this.position;
    }
    

    function set_1(position) {
        this.position = position;
        this.positionString = ::PositionWidget.toString_1(this.get_0());
    }
    

    function paint_1(graphics) {
        ::BasicHud.paintString_2.call(this, graphics, this.positionString);
    }
    

    function toString_1(position) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(::Integer.toString_1(position));
        if ((position == 1)) {
            stringBuffer.append_1("st");
        } else if ((position == 2)) {
            stringBuffer.append_1("nd");
        } else if ((position == 3)) {
            stringBuffer.append_1("rd");
        } else {
            stringBuffer.append_1("th");
        }
        return ::jcall(stringBuffer, "toString_0");
    }
}


