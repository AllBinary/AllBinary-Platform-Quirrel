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

::DrawVerticalStringUtil <- class(::JObject) {
    static jclassname = "DrawVerticalStringUtil";
    static jpackage = "org.allbinary.graphics.draw";
    static jinterfaces = " ";
    static jclinitstate = [0, "DrawVerticalStringUtil"];
    EMPTY_STRING = null;
    anchor = 0;
    charHeight = 0;
    offsetY = 0;
    offsetXArray = null;

    function initFields_DrawVerticalStringUtil() {
        this.EMPTY_STRING = ::StringUtil.getInstance_0().EMPTY_STRING;
        this.anchor = ::Anchor.staticGet_TOP_LEFT();
        ;
        ;
        this.offsetXArray = ::NullUtil.getInstance_0().NULL_INT_ARRAY;
    }

    function jinit_DrawVerticalStringUtil_0() {
        if (::DrawVerticalStringUtil.jclinitstate[0] != 3) ::jclinit(::DrawVerticalStringUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_DrawVerticalStringUtil();
        return this;
    }
    function staticGet_instance() {
        if (::DrawVerticalStringUtil.jclinitstate[0] != 3) {
            ::jclinit(::DrawVerticalStringUtil);
            if (!("DrawVerticalStringUtil.instance" in ::jstatic)) {
                ::jstatic["DrawVerticalStringUtil.instance"] <- null;
                ::jstatic["DrawVerticalStringUtil.instance"] <- ::DrawVerticalStringUtil().jinit_DrawVerticalStringUtil_0();
            }
        }
        return ::jstatic["DrawVerticalStringUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::DrawVerticalStringUtil.jclinitstate[0] != 3) ::jclinit(::DrawVerticalStringUtil);
        ::jstatic["DrawVerticalStringUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::DrawVerticalStringUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::DrawVerticalStringUtil.staticGet_instance();
    }
    

    function updateMeasurement_2(graphics, string) {
        local openGLFeatureUtil = ::OpenGLFeatureUtil.getInstance_0();
        local font = graphics.getFont_0();
        this.charHeight = font.getHeight_0();
        this.offsetY = 0;
        if (::J2MEUtil.isHTML_0()) {
            this.charHeight += (this.charHeight <= 2147483646 ? 1 : 1 - 4294967296);
        } else if (openGLFeatureUtil.isAnyThreed_0()) {
            this.charHeight += (this.charHeight <= 2147483645 ? 2 : 2 - 4294967296);
            if (::AndroidUtil.isAndroid_0()) {
            } else {
                this.offsetY = ::jint(2 + ((::jint(this.charHeight * 2) / 3)));
            }
        }
        local size = ::jcall(string, "length_0");
        local aChar = 0;
        local offsetXArray = ::jnewarray(size, 0);
        for (local index = ::jint(size - 1); (index >= 0); index--) {
            aChar = ::jcall(string, "charAt_1", index);
            if (openGLFeatureUtil.isAnyThreed_0()) {
                offsetXArray[index] = (font.charWidth_1(aChar) / 2);
            }
        }
        this.offsetXArray = offsetXArray;
    }
    

    function paintVerticle_5(graphics, string, x, y, anchor) {
        local size = ::jcall(string, "length_0");
        local aChar = 0;
        for (local index = ::jint(size - 1); (index >= 0); index--) {
            aChar = ::jcall(string, "charAt_1", index);
            graphics.drawChar_4(aChar, ::jint(x + this.offsetXArray[index]), ::jint(::jint(y + (::jint(this.charHeight * index))) + this.offsetY), anchor);
        }
    }
    

    function drawCenterString_6(graphics, string, offset, length, x, y) {
        local width = ((graphics.getFont_0().substringWidth_3(string, offset, length) >> (1 & 31)));
        try {
            graphics.drawSubstring_6(string, offset, length, ::jint(x - width), y, this.anchor);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            ::PreLogUtil.put_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("Exception: stringLength: ").appendint_1(::jcall(string, "length_0")).append_1(" offset: ").appendint_1(offset).append_1(" currentLength: ").appendint_1(length), "toString_0"), this, "drawCenterString");
            } else {
                throw jcaught0;
            }
        }
    }
    

    function drawCenterStrings_5(graphics, stringArray, maxWidth, x, y) {
        local extraLines = 0;
        for (local index = 0; (index < stringArray.len()); index++) {
            local string = stringArray[index];
            if ((string != this.EMPTY_STRING)) {
                local width = graphics.getFont_0().stringWidth_1(string);
                local minTotalLines = 1;
                if ((width > maxWidth)) {
                    minTotalLines = ::jint((::jint(width / maxWidth)) + 1);
                }
                local linePortion = ::jint(::jcall(string, "length_0") / minTotalLines);
                local offset = 0;
                local currentLength = linePortion;
                local size = ::jcall(string, "length_0");
                while ((offset < size)) {
                    if ((::jint(offset + currentLength) > size)) {
                        currentLength = ::jint(size - offset);
                    }
                    if ((::jint(offset + currentLength) != size)) {
                        while (((currentLength > 0) && (::jcall(stringArray[index], "charAt_1", ::jint(offset + currentLength)) != ' '))) {
                            currentLength -= (currentLength != -2147483648 ? 1 : -4294967295);
                        }
                        if ((currentLength <= 4)) {
                            currentLength = linePortion;
                        }
                    }
                    this.drawCenterString_6(graphics, string, offset, currentLength, x, ::jint(y + (::jint((::jint(index + (extraLines++ == 2147483647 ? (extraLines -= 4294967296) + 4294967295 : extraLines - 1))) * this.charHeight))));
                    offset = ::jint(offset + currentLength);
                    currentLength = linePortion;
                }
                extraLines -= (extraLines != -2147483648 ? 1 : -4294967295);
            }
        }
    }
}


