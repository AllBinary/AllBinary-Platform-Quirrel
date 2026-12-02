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
// package org.allbinary.media.graphics.geography.map.drop

::BaseDropCellPositionGenerator <- class(::JObject) {
    static jclassname = "BaseDropCellPositionGenerator";
    static jpackage = "org.allbinary.media.graphics.geography.map.drop";
    static jinterfaces = " DropCellPositionGeneratorInterface ";

    function initFields_BaseDropCellPositionGenerator() {
    }

    function jinit_BaseDropCellPositionGenerator_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BaseDropCellPositionGenerator();
        return this;
    }
    

    function getName_0() {
        return ::jcall(::jgetclass(this), "getName_0");
    }
    

    function update_2(allBinaryGameLayerManager, geographicMapInterface) {
    }
    

    function isDropAllowedAt_1(geographicMapCellPosition) {
        return true;
    }
    

    function processTick_1(allBinaryLayerManager) {
    }
}


