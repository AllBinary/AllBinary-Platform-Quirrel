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
// package org.allbinary.graphics.draw

::CanvasDrawLineString <- class(::JObject) {
    static jclassname = "CanvasDrawLineString";
    static jpackage = "org.allbinary.graphics.draw";
    static jinterfaces = " UpdateMyFontInterface ";
    static jclinitstate = [0, "CanvasDrawLineString"];
    drawStringUtil = null;
    myFontProcessor = null;
    x = 0;
    y = 0;
    fontHeight = 0;

    function initFields_CanvasDrawLineString() {
        this.drawStringUtil = ::DrawStringUtil.getInstance_0();
        this.myFontProcessor = ::UpdateMyFontProcessor().jinit_UpdateMyFontProcessor_1(this);
        ;
        ;
        this.fontHeight = 0;
    }
    function staticGet_NULL_CANVAS_DRAW_LINE_STRING() {
        if (::CanvasDrawLineString.jclinitstate[0] != 3) {
            ::jclinit(::CanvasDrawLineString);
            if (!("CanvasDrawLineString.NULL_CANVAS_DRAW_LINE_STRING" in ::jstatic)) {
                ::jstatic["CanvasDrawLineString.NULL_CANVAS_DRAW_LINE_STRING"] <- null;
                ::jstatic["CanvasDrawLineString.NULL_CANVAS_DRAW_LINE_STRING"] <- ::CanvasDrawLineString().jinit_CanvasDrawLineString_2(0, 0);
            }
        }
        return ::jstatic["CanvasDrawLineString.NULL_CANVAS_DRAW_LINE_STRING"];
    }
    function staticSet_NULL_CANVAS_DRAW_LINE_STRING(value) {
        if (::CanvasDrawLineString.jclinitstate[0] != 3) ::jclinit(::CanvasDrawLineString);
        ::jstatic["CanvasDrawLineString.NULL_CANVAS_DRAW_LINE_STRING"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::CanvasDrawLineString, ["NULL_CANVAS_DRAW_LINE_STRING"]);
    }
    

    function jinit_CanvasDrawLineString_2(x, y) {
        if (::CanvasDrawLineString.jclinitstate[0] != 3) ::jclinit(::CanvasDrawLineString);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CanvasDrawLineString();
        this.x = x;
        this.y = y;
        return this;
    }
    

    function updateMeasurement_1(graphics) {
        local font = graphics.getFont_0();
        this.fontHeight = font.getHeight_0();
        this.myFontProcessor = ::MyFontProcessor.getInstance_0();
    }
    

    function paint_3(graphics, string, line) {
        this.myFontProcessor.process_1(graphics);
        this.drawStringUtil.drawCenterString_6(graphics, string, 0, ::jcall(string, "length_0"), this.x, ::jint(this.y + (::jint(line * this.fontHeight))));
    }
}


