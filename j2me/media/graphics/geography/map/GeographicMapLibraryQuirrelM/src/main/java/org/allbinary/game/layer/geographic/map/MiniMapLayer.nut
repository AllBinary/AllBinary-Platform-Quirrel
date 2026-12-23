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
// package org.allbinary.game.layer.geographic.map

::MiniMapLayer <- class(::AllBinaryLayer) {
    static jclassname = "MiniMapLayer";
    static jpackage = "org.allbinary.game.layer.geographic.map";
    static jinterfaces = " GeographicMapCellPositionEventListenerInterface ";
    allBinaryTiledLayer = null;
    geographicMapCellPositionFactory = null;
    list = null;
    basicColorList = null;
    positionList = null;
    animationInterface = null;

    function initFields_MiniMapLayer() {
        ;
        ;
        ;
        ;
        ;
        ;
    }
    

    function jinit_MiniMapLayer_2(geographicMapInterface, viewPosition) {
        ::AllBinaryLayer.jinit_AllBinaryLayer_3.call(this, ::StringUtil.getInstance_0().EMPTY_STRING, ::Rectangle().jinit_Rectangle_3(::PointFactory.getInstance_0().createXY_2(0, viewPosition.getY_0()), geographicMapInterface.getAllBinaryTiledLayer_0().getWidth_0(), geographicMapInterface.getAllBinaryTiledLayer_0().getHeight_0()), viewPosition);
        this.initFields_MiniMapLayer();
        this.allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer_0();
        this.geographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory_0();
        this.animationInterface = ::CircleFilledAnimation().jinit_CircleFilledAnimation_3(this.allBinaryTiledLayer.getCellWidth_0(), this.allBinaryTiledLayer.getCellHeight_0(), ::BasicColorFactory.getInstance_0().WHITE);
        this.list = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.basicColorList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.positionList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        ::GeographicMapCellPositionEventHandler.getInstance_0().addListener_1(this);
        this.init_0();
        return this;
    }
    

    function init_0() {
        this.allBinaryTiledLayer.setPosition_3(this.x, this.y, this.z);
    }
    

    function onEvent_1(eventObject) {
        ::ForcedLogUtil.log_2(::EventStrings.getInstance_0().PERFORMANCE_MESSAGE, this);
    }
    

    function onRemoveGeographicMapCellPositionEvent_1(geographicMapCellPositionEvent) {
        local colorCompositeInterface = geographicMapCellPositionEvent.getSource_0();
        local index = ::jcall(this.list, "indexOf_1", colorCompositeInterface);
        if ((index >= 0)) {
            this.list.removeAt_1(index);
            this.basicColorList.removeAt_1(index);
            this.positionList.removeAt_1(index);
        }
    }
    

    function onGeographicMapCellPositionEvent_1(geographicMapCellPositionEvent) {
        local colorCompositeInterface = geographicMapCellPositionEvent.getSource_0();
        local layerIndex = ::jint(-1);
        local size = this.list.size_0();
        local nextColorCompositeInterface = null;
        for (local index = 0; (index < size); index++) {
            nextColorCompositeInterface = this.list.get_1(index);
            if ((nextColorCompositeInterface == colorCompositeInterface)) {
                layerIndex = index;
                break;
            }
        }
        local geographicMapCellPosition = this.geographicMapCellPositionFactory.getInstance_1(geographicMapCellPositionEvent.getGeographicMapCellPosition_0());
        local point = geographicMapCellPosition.getPoint_0();
        if ((layerIndex == ::jint(-1))) {
            this.list.add_1(colorCompositeInterface);
            local basicColor = colorCompositeInterface.getBasicColorP_0();
            this.basicColorList.add_1(basicColor);
            this.positionList.add_1(point);
            layerIndex = ::jint(this.basicColorList.size_0() - 1);
        } else {
            this.positionList.set_2(layerIndex, point);
        }
    }
    

    function paintDots_1(graphics) {
        local localPositionList = this.positionList;
        local localBasicColorList = this.basicColorList;
        local length = localPositionList.size_0();
        local point = null;
        local basicColor = null;
        for (local index = length; ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
            point = localPositionList.get_1(index);
            basicColor = localBasicColorList.get_1(index);
            graphics.setColor_1(::jcall(basicColor, "intValue_0"));
            this.animationInterface.setBasicColorP_1(basicColor);
            this.animationInterface.paintXY_3(graphics, (point.getX_0() + this.x), (point.getY_0() + this.y));
        }
    }
    

    function paint_1(graphics) {
        this.allBinaryTiledLayer.paint_1(graphics);
        this.paintDots_1(graphics);
    }
}


