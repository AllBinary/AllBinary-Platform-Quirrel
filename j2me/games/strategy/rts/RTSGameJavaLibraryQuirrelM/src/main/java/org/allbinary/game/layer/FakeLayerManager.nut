/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot  
 */
// Generated Code Do Not Modify
// package org.allbinary.game.layer

::FakeLayerManager <- class(::AllBinaryGameLayerManager) {
    static jclassname = "FakeLayerManager";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " GeographicMapCompositeInterface ";
    geographicMapInterfaceArray = null;
    cachedGeographicMapCellTypes = null;

    function initFields_FakeLayerManager() {
        this.geographicMapInterfaceArray = ::BasicGeographicMap.staticGet_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY();
        this.cachedGeographicMapCellTypes = ::GeographicMapCellType.staticGet_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY();
    }
    

    function jinit_FakeLayerManager_1(gameInfo) {
        ::AllBinaryGameLayerManager.jinit_AllBinaryGameLayerManager_3.call(this, ::BasicColorFactory.getInstance_0().BLACK, ::BasicColorFactory.getInstance_0().WHITE, gameInfo);
        this.initFields_FakeLayerManager();
        return this;
    }
    

    function getGeographicMapInterface_0() {
        return this.geographicMapInterfaceArray;
    }
    

    function setGeographicMapInterface_1(geographicMapInterfaceArray) {
        this.geographicMapInterfaceArray = geographicMapInterfaceArray;
        this.cachedGeographicMapCellTypes = ::jnewarray(this.geographicMapInterfaceArray.len(), null);
    }
    

    function geographicMapCellTypeArray_0() {
        return this.cachedGeographicMapCellTypes;
    }
}


