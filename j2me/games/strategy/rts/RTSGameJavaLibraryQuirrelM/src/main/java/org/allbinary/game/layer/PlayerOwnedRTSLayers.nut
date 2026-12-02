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

::PlayerOwnedRTSLayers <- class(::JObject) {
    static jclassname = "PlayerOwnedRTSLayers";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    rtsLayerList = null;

    function initFields_PlayerOwnedRTSLayers() {
        this.rtsLayerList = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }

    function jinit_PlayerOwnedRTSLayers_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PlayerOwnedRTSLayers();
        return this;
    }
    

    function toString_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1("All: ");
        stringBuffer.appendint_1(this.rtsLayerList.size_0());
        return ::jcall(stringBuffer, "toString_0");
    }
}


