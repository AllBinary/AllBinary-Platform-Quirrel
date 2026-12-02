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

::KeyValueDrawCharArray <- class(::JObject) {
    static jclassname = "KeyValueDrawCharArray";
    static jpackage = "org.allbinary.graphics.draw";
    static jinterfaces = " UpdateMyFontInterface ";
    myFontProcessor = null;
    LABEL = null;
    labelX = 0;
    valueX = 0;
    value = null;
    len = 0;

    function initFields_KeyValueDrawCharArray() {
        this.myFontProcessor = ::UpdateMyFontProcessor().jinit_UpdateMyFontProcessor_1(this);
        ;
        ;
        this.valueX = 0;
        this.value = ::CharArrayFactory.getInstance_0().getZeroCharArray_0();
        this.len = 0;
    }
    

    function jinit_KeyValueDrawCharArray_2(label, x) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_KeyValueDrawCharArray();
        this.LABEL = label;
        this.labelX = x;
        return this;
    }
    

    function updateMeasurement_1(graphics) {
        local labelWidth = ::jint(graphics.getFont_0().stringWidth_1(this.LABEL) - ::jcall(this.LABEL, "length_0"));
        this.valueX = ::jint(labelWidth + this.labelX);
        this.myFontProcessor = ::MyFontProcessor.getInstance_0();
    }
    

    function paint_2(graphics, y) {
        this.myFontProcessor.process_1(graphics);
        graphics.drawString_4(this.LABEL, this.labelX, y, 0);
        graphics.drawChars_6(this.value, 0, this.len, this.valueX, y, 0);
    }
    

    function update_2(value, len) {
        this.value = value;
        this.len = len;
    }
}


