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
// package org.allbinary.game.layer.pickup

::PickedUpLayerType <- class(::JObject) {
    static jclassname = "PickedUpLayerType";
    static jpackage = "org.allbinary.game.layer.pickup";
    static jinterfaces = " ";
    name = null;

    function initFields_PickedUpLayerType() {
        ;
    }
    

    function jinit_PickedUpLayerType_1(name) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PickedUpLayerType();
        this.name = name;
        return this;
    }
    

    function toString_0() {
        return this.name;
    }
}


