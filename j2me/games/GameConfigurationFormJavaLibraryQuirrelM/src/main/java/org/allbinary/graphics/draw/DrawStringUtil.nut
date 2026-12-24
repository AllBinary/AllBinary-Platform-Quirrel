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

::DrawStringUtil <- class(::JObject) {
    static jclassname = "DrawStringUtil";
    static jpackage = "org.allbinary.graphics.draw";
    static jinterfaces = " ";
    static jclinitstate = [0, "DrawStringUtil"];
    EMPTY_STRING = null;
    anchor = 0;

    function initFields_DrawStringUtil() {
        this.EMPTY_STRING = ::StringUtil.getInstance_0().EMPTY_STRING;
        this.anchor = ::Anchor.staticGet_TOP_LEFT();
    }

    function jinit_DrawStringUtil_0() {
        if (::DrawStringUtil.jclinitstate[0] != 3) ::jclinit(::DrawStringUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_DrawStringUtil();
        return this;
    }
    function staticGet_instance() {
        if (::DrawStringUtil.jclinitstate[0] != 3) {
            ::jclinit(::DrawStringUtil);
            if (!("DrawStringUtil.instance" in ::jstatic)) {
                ::jstatic["DrawStringUtil.instance"] <- null;
                ::jstatic["DrawStringUtil.instance"] <- ::DrawStringUtil().jinit_DrawStringUtil_0();
            }
        }
        return ::jstatic["DrawStringUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::DrawStringUtil.jclinitstate[0] != 3) ::jclinit(::DrawStringUtil);
        ::jstatic["DrawStringUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::DrawStringUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::DrawStringUtil.staticGet_instance();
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
    

    function drawCenterStrings_6(graphics, stringArray, maxWidth, charHeight, x, y) {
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
                    this.drawCenterString_6(graphics, string, offset, currentLength, x, ::jint(y + (::jint((::jint(index + (extraLines++ == 2147483647 ? (extraLines -= 4294967296) + 4294967295 : extraLines - 1))) * charHeight))));
                    offset = ::jint(offset + currentLength);
                    currentLength = linePortion;
                }
                extraLines -= (extraLines != -2147483648 ? 1 : -4294967295);
            }
        }
    }
}


