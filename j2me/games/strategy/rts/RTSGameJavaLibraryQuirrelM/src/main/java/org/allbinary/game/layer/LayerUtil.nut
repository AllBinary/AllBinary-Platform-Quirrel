/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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
// package org.allbinary.game.layer

::LayerUtil <- class(::JObject) {
    static jclassname = "LayerUtil";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";

    function initFields_LayerUtil() {
    }

    function jinit_LayerUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LayerUtil();
        return this;
    }
    function staticGet_HASHTABLE() {
        if (!("LayerUtil.HASHTABLE" in ::jstatic)) {
            ::jstatic["LayerUtil.HASHTABLE"] <- null;
            ::jstatic["LayerUtil.HASHTABLE"] <- "Hashtable: ";
        }
        return ::jstatic["LayerUtil.HASHTABLE"];
    }
    function staticSet_HASHTABLE(value) {
        ::jstatic["LayerUtil.HASHTABLE"] <- value;
        return value;
    };
    

    function toString_4(hashtable, x, y, z) {
        local commonSeps = ::CommonSeps.getInstance_0();
        local positionStrings = ::PositionStrings.getInstance_0();
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(::LayerUtil.staticGet_HASHTABLE());
        stringBuffer.append_1(::jcall(::StringUtil.getInstance_0(), "toString_1", hashtable));
        stringBuffer.append_1(commonSeps.SPACE);
        stringBuffer.append_1(positionStrings.X_LABEL);
        stringBuffer.appendint_1(x);
        stringBuffer.append_1(commonSeps.SPACE);
        stringBuffer.append_1(positionStrings.Y_LABEL);
        stringBuffer.appendint_1(y);
        stringBuffer.append_1(commonSeps.SPACE);
        stringBuffer.append_1(positionStrings.Z_LABEL);
        stringBuffer.appendint_1(z);
        return ::jcall(stringBuffer, "toString_0");
    }
}


