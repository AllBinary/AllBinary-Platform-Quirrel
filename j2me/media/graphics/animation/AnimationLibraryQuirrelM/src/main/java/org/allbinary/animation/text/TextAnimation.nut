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
// package org.allbinary.animation.text

::TextAnimation <- class(::IndexedAnimation) {
    static jclassname = "TextAnimation";
    static jpackage = "org.allbinary.animation.text";
    static jinterfaces = " UpdateMyFontInterface ";
    updateMyFontProcessor = null;
    myFontProcessor = null;
    textArrayP = null;
    anchor = 0;
    fontHeight = 0;
    offsetY = 0;
    textChangeListener = null;

    function initFields_TextAnimation() {
        this.updateMyFontProcessor = ::UpdateMyFontProcessor().jinit_UpdateMyFontProcessor_1(this);
        this.myFontProcessor = this.updateMyFontProcessor;
        this.textArrayP = ::StringUtil.getInstance_0().ONE_EMPTY_STRING_ARRAY;
        this.anchor = ::Anchor.staticGet_TOP_LEFT();
        this.fontHeight = 0;
        this.offsetY = 0;
        this.textChangeListener = ::TextChangeListener.getInstance_0();
    }
    

    function jinit_TextAnimation_2(text, animationBehavior) {
        ::IndexedAnimation.jinit_IndexedAnimation_1.call(this, animationBehavior);
        this.initFields_TextAnimation();
        this.setText_1(text);
        return this;
    }
    

    function updateMeasurement_1(graphics) {
        local font = graphics.getFont_0();
        this.fontHeight = font.getHeight_0();
        local adjustedFontHeight = ::jd2i(-(((this.fontHeight).tofloat() * 2.00)));
        this.offsetY = (::SWTJOGLProcessor.getInstance_0().isJOGL_0() ? adjustedFontHeight : 0);
        this.textChangeListener.onMeasure_0();
        this.textChangeListener = ::TextChangeListener.getInstance_0();
        this.myFontProcessor = ::MyFontProcessor.getInstance_0();
    }
    

    function nextFrame_0() {
    }
    

    function paintXY_3(graphics, x, y) {
        this.myFontProcessor.process_1(graphics);
        this.paintXYNoUpdate_3(graphics, x, y);
    }
    

    function paintXYNoUpdate_3(graphics, x, y) {
        this.basicSetColorUtil.setBasicColorP3_3(graphics, this.getBasicColorP_0(), this.getColor_0());
        local size = this.textArrayP.len();
        for (local index = 0; (index < size); index++) {
            graphics.drawString_4(this.textArrayP[index], x, ::jint(::jint(y + this.offsetY) + (::jint(index * this.fontHeight))), this.anchor);
        }
    }
    

    function setTextWithOnMeasure_2(text, textChangeListener) {
        this.setText_1(text);
        this.textChangeListener = textChangeListener;
    }
    

    function setText_1(text) {
        local list = ::BasicArrayListD().jinit_BasicArrayListD_0();
        if ((::jcall(text, "length_0") > 0)) {
            local index = 0;
            local startIndex = 0;
            local endIndex = 0;
            while ((index >= 0)) {
                startIndex = index;
                index = ::jcall(text, "indexOf_2", '\n', startIndex);
                endIndex = index;
                if ((index < 0)) {
                    endIndex = ::jcall(text, "length_0");
                }
                list.add_1(::jcall(text, "substring_2", startIndex, endIndex));
                if ((index < 0)) {
                    break;
                }
                index += (index != 2147483647 ? 1 : -4294967295);
            }
        }
        if ((list.size_0() > 0)) {
            local textArray = ::jnewarray(list.size_0(), null);
            local size = list.size_0();
            for (local index = 0; (index < size); index++) {
                textArray[index] = list.get_1(index);
            }
            this.textArrayP = textArray;
        } else {
            this.textArrayP = ::StringUtil.getInstance_0().ONE_EMPTY_STRING_ARRAY;
        }
        this.myFontProcessor = this.updateMyFontProcessor;
    }
    

    function getTextArray_0() {
        return this.textArrayP;
    }
    

    function getFontHeight_0() {
        return this.fontHeight;
    }
}


