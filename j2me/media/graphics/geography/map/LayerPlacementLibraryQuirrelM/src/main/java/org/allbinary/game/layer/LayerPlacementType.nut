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
// package org.allbinary.game.layer

::LayerPlacementType <- class(::JObject) {
    static jclassname = "LayerPlacementType";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    type_ = 0;

    function initFields_LayerPlacementType() {
        ;
    }
    

    function jinit_LayerPlacementType_1(type_) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LayerPlacementType();
        this.type_ = type_;
        return this;
    }
    

    function getType_0() {
        return this.type_;
    }
    

    function setType_1(type_) {
        this.type_ = type_;
    }
}


