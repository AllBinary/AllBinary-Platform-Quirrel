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
// package org.allbinary.view

::CenterStaticViewPositionFactory <- class(::JObject) {
    static jclassname = "CenterStaticViewPositionFactory";
    static jpackage = "org.allbinary.view";
    static jinterfaces = " ";

    function initFields_CenterStaticViewPositionFactory() {
    }
    

    function jinit_CenterStaticViewPositionFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CenterStaticViewPositionFactory();
        return this;
    }
    

    function getInstance_1(z) {
        local displayInfoSingleton = ::DisplayInfoSingleton.getInstance_0();
        return ::StaticViewPosition().jinit_StaticViewPosition_3(((displayInfoSingleton.getLastWidth_0() >> (1 & 31))), ((displayInfoSingleton.getLastHeight_0() >> (1 & 31))), z);
    }
}


