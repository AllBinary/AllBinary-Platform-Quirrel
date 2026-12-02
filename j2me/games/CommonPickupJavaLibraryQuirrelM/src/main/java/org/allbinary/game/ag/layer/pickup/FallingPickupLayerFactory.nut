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
// package org.allbinary.game.ag.layer.pickup

::FallingPickupLayerFactory <- class(::JObject) {
    static jclassname = "FallingPickupLayerFactory";
    static jpackage = "org.allbinary.game.ag.layer.pickup";
    static jinterfaces = " AllBinaryLayerFactoryInterface ";

    function initFields_FallingPickupLayerFactory() {
    }

    function jinit_FallingPickupLayerFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_FallingPickupLayerFactory();
        return this;
    }
    

    function getInstance_0() {
        return ::FallingPickupLayer().jinit_FallingPickupLayer_1(::RemoteInfo.staticGet_REMOTE_INFO());
    }
}


