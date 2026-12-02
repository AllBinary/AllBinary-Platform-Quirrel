/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.game.behavior.topview

::TopViewCharacterBehavior <- class(::JObject) {
    static jclassname = "TopViewCharacterBehavior";
    static jpackage = "org.allbinary.game.behavior.topview";
    static jinterfaces = " ";

    function initFields_TopViewCharacterBehavior() {
    }

    function jinit_TopViewCharacterBehavior_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TopViewCharacterBehavior();
        return this;
    }
    

    function terrainEvent_6(layer, direction, x, y, geographicMapInterfaceArray, geographicMapCellPosition) {
    }
    

    function terrainMove_4(layer, geographicMapInterfaceArray, x, y) {
    }
    

    function hasSolidBlock_2(geographicMapInterfaceArray, geographicMapCellTypeArray) {
        local size = geographicMapInterfaceArray.len();
        local basicTopViewGeographicMapCellTypeFactory = null;
        for (local index = 0; (index < size); index++) {
            basicTopViewGeographicMapCellTypeFactory = geographicMapInterfaceArray[index].getGeographicMapCellTypeFactory_0();
            if (basicTopViewGeographicMapCellTypeFactory.BLOCK_CELL_TYPE.isType_1(geographicMapCellTypeArray[index])) {
                return true;
            }
        }
        return false;
    }
}


