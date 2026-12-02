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
// package org.allbinary.graphics.form.item

::CustomTextBox <- class(::GameCommandCanvas) {
    static jclassname = "CustomTextBox";
    static jpackage = "org.allbinary.graphics.form.item";
    static jinterfaces = " RawKeyEventListener ";
    textFieldItem = null;
    inputFactory = null;

    function initFields_CustomTextBox() {
        ;
        this.inputFactory = ::InputFactory.getInstance_0();
    }
    

    function jinit_CustomTextBox_8(cmdListener, label, text, maxSize, constraints, font, backgroundBasicColor, foregroundBasicColor) {
        ::GameCommandCanvas.jinit_GameCommandCanvas_4.call(this, cmdListener, label, backgroundBasicColor, foregroundBasicColor);
        this.initFields_CustomTextBox();
        local stringUtil = ::StringUtil.getInstance_0();
        local textFieldItem = ::ABTextFieldItem().jinit_ABTextFieldItem_10(this, ::TextItemVisitor().jinit_TextItemVisitor_0(), stringUtil.EMPTY_STRING, stringUtil.EMPTY_STRING, maxSize, 0, stringUtil.EMPTY_STRING, font, backgroundBasicColor, foregroundBasicColor);
        textFieldItem.setString_1(text);
        this.textFieldItem = textFieldItem;
        this.setTitle_1(label);
        return this;
    }
    

    function submit_0() {
    }
    

    function onEventRaw_3(keyCode, deviceId, repeated) {
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.commonStrings.START).appendint_1(keyCode), "toString_0"), this, "onEvent");
        this.keyPressedByDevice_2(keyCode, deviceId);
    }
    

    function keyPressed_1(keyCode) {
        this.keyPressedByDevice_2(keyCode, 0);
    }
    

    function keyReleased_1(keyCode) {
        this.keyReleasedByDevice_2(keyCode, 0);
    }
    

    function keyRepeated_1(keyCode) {
        this.keyRepeatedByDevice_2(keyCode, 0);
    }
    

    function keyPressedByDevice_2(keyCode, deviceId) {
        try {
            this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(::CommonSeps.getInstance_0().SPACE).appendint_1(keyCode), "toString_0"), this, this.gameInputStrings.KEY_PRESSED);
            local platformKeyFactory = ::PlatformKeyFactory.getInstance_0();
            local input = this.inputFactory.getInstanceById_1(keyCode);
            if (platformKeyFactory.isSubmission_1(input)) {
                this.submit_0();
            } else {
                this.textFieldItem.keyPressed_1(keyCode);
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.gameInputStrings.KEY_PRESSED, e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function keyReleasedByDevice_2(keyCode, deviceId) {
    }
    

    function paint_1(graphics) {
        graphics.setColor_1(this.backgroundColor);
        graphics.fillRect_4(0, 0, this.displayInfo.getLastWidth_0(), this.displayInfo.getLastHeight_0());
        graphics.setColor_1(this.foregroundColor);
        if (!::J2MEUtil.isJ2ME_0()) {
            graphics.drawString_4(this.getTitle_0(), 8, 1, 0);
        }
        this.paintXY_3(graphics, 8, ::jint(graphics.getFont_0().getHeight_0() + 2));
        ::GameCommandCanvas.paint_1.call(this, graphics);
    }
    

    function paintXY_3(graphics, x, y) {
        this.textFieldItem.paintXY_3(graphics, x, y);
    }
    

    function getTextFieldItem_0() {
        return this.textFieldItem;
    }
}


