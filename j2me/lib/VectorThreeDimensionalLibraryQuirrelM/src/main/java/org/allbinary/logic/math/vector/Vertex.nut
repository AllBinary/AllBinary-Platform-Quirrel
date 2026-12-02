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
// package org.allbinary.logic.math.vector

::Vertex <- class(::JObject) {
    static jclassname = "Vertex";
    static jpackage = "org.allbinary.logic.math.vector";
    static jinterfaces = " ";
    x = null;
    y = null;
    z = null;

    function initFields_Vertex() {
        this.x = ::BasicDecimal().jinit_BasicDecimal_1(0);
        this.y = ::BasicDecimal().jinit_BasicDecimal_1(0);
        this.z = ::BasicDecimal().jinit_BasicDecimal_1(0);
    }
    

    function jinit_Vertex_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_Vertex();
        return this;
    }
    

    function toString_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        local positionStrings = ::PositionStrings.getInstance_0();
        stringBuffer.append_1(positionStrings.X_LABEL);
        stringBuffer.append_1(::jcall(this.x, "toString_0"));
        stringBuffer.append_1(::CommonSeps.getInstance_0().SPACE);
        stringBuffer.append_1(positionStrings.Y_LABEL);
        stringBuffer.append_1(::jcall(this.y, "toString_0"));
        stringBuffer.append_1(::CommonSeps.getInstance_0().SPACE);
        stringBuffer.append_1(positionStrings.Z_LABEL);
        stringBuffer.append_1(::jcall(this.z, "toString_0"));
        return ::jcall(stringBuffer, "toString_0");
    }
}


