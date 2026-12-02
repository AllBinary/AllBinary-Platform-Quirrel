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

::LayerPlacer <- class(::JObject) {
    static jclassname = "LayerPlacer";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    enumerationUtil = null;
    layerInterfaceVisitor = null;
    dimension = null;

    function initFields_LayerPlacer() {
        this.enumerationUtil = ::EnumerationUtil.getInstance_0();
        ;
        ;
    }
    

    function jinit_LayerPlacer_2(layerInterfaceVisitor, dimension) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LayerPlacer();
        this.layerInterfaceVisitor = layerInterfaceVisitor;
        this.dimension = dimension;
        return this;
    }
    

    function processList_1(list) {
        local size = list.size_0();
        local layerPlacementInterface = null;
        for (local index = 0; (index < size); index++) {
            layerPlacementInterface = list.objectArray[index];
            this.process_1(layerPlacementInterface);
        }
    }
    

    function process_1(layerPlacementInterface) {
        local relativePoint = this.getPoint_1(layerPlacementInterface);
        local layerInterfaceFactory = ::LayerInterfaceFactory.getInstance_0();
        local hashtable = layerPlacementInterface.getInstance_0();
        local enumeration = hashtable.keys_0();
        local point = null;
        local layerHashtable = null;
        local x = 0;
        local y = 0;
        local z = 0;
        local layerInterface = null;
        while (this.enumerationUtil.hasMoreElements_1(enumeration)) {
            point = this.enumerationUtil.nextElement_1(enumeration);
            layerHashtable = hashtable.get_1(point);
            x = ::jint(point.getX_0() + relativePoint.getX_0());
            y = ::jint(point.getY_0() + relativePoint.getY_0());
            z = ::jint(point.getZ_0() + relativePoint.getZ_0());
            layerInterface = layerInterfaceFactory.getNexInstance_4(layerHashtable, x, y, z);
            this.layerInterfaceVisitor.visit_1(layerInterface);
        }
    }
    

    function getPoint_1(layerPlacementInterface) {
        local pointFactory = ::PointFactory.getInstance_0();
        local layerPlacementType = layerPlacementInterface.getLayerType_0();
        if ((layerPlacementType == ::LayerPlacementTypeFactory.getInstance_0().MAP)) {
            local width = layerPlacementInterface.getWidth_0();
            local height = layerPlacementInterface.getHeight_0();
            local x = (::jint((::jint(this.dimension.getX_0() - width)) / 2));
            local y = (::jint((::jint(this.dimension.getY_0() - height)) / 2));
            return pointFactory.createXY_2(x, y);
        } else if ((layerPlacementType == ::LayerPlacementTypeFactory.getInstance_0().UP)) {
            local width = layerPlacementInterface.getWidth_0();
            local height = layerPlacementInterface.getHeight_0();
            local x = (::jint((::jint(this.dimension.getX_0() - width)) / 2));
            local y = ::jint(-height);
            return pointFactory.createXY_2(x, y);
        } else {
            throw ::Exception().jinit_Exception_1("PlacementType Not Recognized");
        }
    }
}


