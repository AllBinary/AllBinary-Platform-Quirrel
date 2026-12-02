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
// package org.allbinary.logic.visual.dhtml.style.color

::ColorsView <- class(::JObject) {
    static jclassname = "ColorsView";
    static jpackage = "org.allbinary.logic.visual.dhtml.style.color";
    static jinterfaces = " DomNodeInterface ";
    commonPhoneStrings = null;
    HEXRADIX = 0;
    MAX = 0;
    delta = 0;

    function initFields_ColorsView() {
        this.commonPhoneStrings = ::CommonPhoneStrings.getInstance_0();
        this.HEXRADIX = 16;
        this.MAX = 255;
        this.delta = 20;
    }
    

    function jinit_ColorsView_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ColorsView();
        return this;
    }
    

    function getColorNode_4(document, redIndex, greenIndex, blueIndex) {
        local hexColorStringBuffer = ::StringMaker().jinit_StringMaker_0();
        if ((redIndex < this.HEXRADIX)) {
            hexColorStringBuffer.append_1(this.commonPhoneStrings.ZERO);
        }
        hexColorStringBuffer.append_1(::Integer.toString_2(redIndex, this.HEXRADIX));
        if ((greenIndex < this.HEXRADIX)) {
            hexColorStringBuffer.append_1(this.commonPhoneStrings.ZERO);
        }
        hexColorStringBuffer.append_1(::Integer.toString_2(greenIndex, this.HEXRADIX));
        if ((blueIndex < this.HEXRADIX)) {
            hexColorStringBuffer.append_1(this.commonPhoneStrings.ZERO);
        }
        hexColorStringBuffer.append_1(::Integer.toString_2(blueIndex, this.HEXRADIX));
        local colorNode = ::ModDomHelper.createNameValueNodes_3(document, ::ColorData.getInstance_0().NAME, ::jcall(hexColorStringBuffer, "toString_0"));
        return colorNode;
    }
    

    function toXmlNode_1(document) {
        local node = ::ModDomHelper.createNameValueNodes_3(document, ::ColorsData.getInstance_0().NAME, "RGB Colors In Hex");
        local blackNode = ::ModDomHelper.createNameValueNodes_3(document, ::ColorData.getInstance_0().NAME, "000000");
        node.appendChild_1(blackNode);
        for (local index = 0; (index < this.MAX); index = ::jint(index + this.delta)) {
            local hexColorStringBuffer = ::StringMaker().jinit_StringMaker_0();
            if ((index < this.HEXRADIX)) {
                hexColorStringBuffer.append_1(this.commonPhoneStrings.ZERO);
            }
            hexColorStringBuffer.append_1(::Integer.toString_2(index, this.HEXRADIX));
            if ((index < this.HEXRADIX)) {
                hexColorStringBuffer.append_1(this.commonPhoneStrings.ZERO);
            }
            hexColorStringBuffer.append_1(::Integer.toString_2(index, this.HEXRADIX));
            if ((index < this.HEXRADIX)) {
                hexColorStringBuffer.append_1(this.commonPhoneStrings.ZERO);
            }
            hexColorStringBuffer.append_1(::Integer.toString_2(index, this.HEXRADIX));
            local colorNode = ::ModDomHelper.createNameValueNodes_3(document, ::ColorData.getInstance_0().NAME, ::jcall(hexColorStringBuffer, "toString_0"));
            node.appendChild_1(colorNode);
        }
        local whiteNode = ::ModDomHelper.createNameValueNodes_3(document, ::ColorData.getInstance_0().NAME, "FFFFFF");
        node.appendChild_1(whiteNode);
        for (local blueIndex = ::jint(this.MAX / 2); (blueIndex < this.MAX); blueIndex = ::jint(blueIndex + this.delta)) {
            for (local greenIndex = 0; (greenIndex < ::jint(this.MAX / 2)); greenIndex = ::jint(greenIndex + this.delta)) {
                for (local redIndex = 0; (redIndex < ::jint(this.MAX / 2)); redIndex = ::jint(redIndex + this.delta)) {
                    node.appendChild_1(this.getColorNode_4(document, redIndex, greenIndex, blueIndex));
                }
            }
        }
        for (local redIndex = ::jint(this.MAX / 2); (redIndex < this.MAX); redIndex = ::jint(redIndex + this.delta)) {
            for (local greenIndex = 0; (greenIndex < ::jint(this.MAX / 2)); greenIndex = ::jint(greenIndex + this.delta)) {
                for (local blueIndex = 0; (blueIndex < ::jint(this.MAX / 2)); blueIndex = ::jint(blueIndex + this.delta)) {
                    node.appendChild_1(this.getColorNode_4(document, redIndex, greenIndex, blueIndex));
                }
            }
        }
        for (local greenIndex = ::jint(this.MAX / 2); (greenIndex < this.MAX); greenIndex = ::jint(greenIndex + this.delta)) {
            for (local redIndex = 0; (redIndex < ::jint(this.MAX / 2)); redIndex = ::jint(redIndex + this.delta)) {
                for (local blueIndex = 0; (blueIndex < ::jint(this.MAX / 2)); blueIndex = ::jint(blueIndex + this.delta)) {
                    node.appendChild_1(this.getColorNode_4(document, redIndex, greenIndex, blueIndex));
                }
            }
        }
        for (local greenIndex = 0; (greenIndex < this.MAX); greenIndex = ::jint(greenIndex + ::jint(2 * this.delta))) {
            for (local redIndex = 0; (redIndex < this.MAX); redIndex = ::jint(redIndex + ::jint(2 * this.delta))) {
                for (local blueIndex = 0; (blueIndex < this.MAX); blueIndex = ::jint(blueIndex + ::jint(2 * this.delta))) {
                    node.appendChild_1(this.getColorNode_4(document, redIndex, greenIndex, blueIndex));
                }
            }
        }
        return node;
    }
}


