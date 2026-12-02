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

::BasicLayerPlacement <- class(::JObject) {
    static jclassname = "BasicLayerPlacement";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    layerType = null;
    width = 0;
    height = 0;

    function initFields_BasicLayerPlacement() {
        ;
        ;
        ;
    }
    

    function jinit_BasicLayerPlacement_3(layerType, width, height) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicLayerPlacement();
        this.layerType = layerType;
        this.width = width;
        this.height = height;
        return this;
    }
    

    function getWidth_0() {
        return this.width;
    }
    

    function getHeight_0() {
        return this.height;
    }
    

    function getLayerType_0() {
        return this.layerType;
    }
    

    function setLayerType_1(layerType) {
        this.layerType = layerType;
    }
}


