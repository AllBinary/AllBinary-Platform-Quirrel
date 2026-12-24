/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
// package org.allbinary.game.input.form

::VisibleCellPositionsSingleton <- class(::JObject) {
    static jclassname = "VisibleCellPositionsSingleton";
    static jpackage = "org.allbinary.game.input.form";
    static jinterfaces = " BuildingEventListenerInterface ScrollMapEventListenerInterface ";
    static jclinitstate = [0, "VisibleCellPositionsSingleton"];
    stationaryVisibleCellPositions = null;
    visibleCellPositions = null;
    currentlyVisibleCellPositions = null;
    ALL_VISIBLE_TILEDLAYER = null;
    simpleTiledLayer = null;
    paintSimpleTiledLayer = null;
    currentIndex = 0;

    function initFields_VisibleCellPositionsSingleton() {
        this.stationaryVisibleCellPositions = ::NullUtil.getInstance_0().NULL_SHORT_ARRAY_ARRAY;
        this.visibleCellPositions = ::NullUtil.getInstance_0().NULL_SHORT_ARRAY_ARRAY;
        this.currentlyVisibleCellPositions = ::NullUtil.getInstance_0().NULL_SHORT_ARRAY_ARRAY;
        this.ALL_VISIBLE_TILEDLAYER = ::SimpleTiledLayer().jinit_SimpleTiledLayer_4(0, 0, 0, 0);
        this.simpleTiledLayer = this.ALL_VISIBLE_TILEDLAYER;
        this.paintSimpleTiledLayer = this.ALL_VISIBLE_TILEDLAYER;
        ;
    }
    function staticGet_instance() {
        if (::VisibleCellPositionsSingleton.jclinitstate[0] != 3) {
            ::jclinit(::VisibleCellPositionsSingleton);
            if (!("VisibleCellPositionsSingleton.instance" in ::jstatic)) {
                ::jstatic["VisibleCellPositionsSingleton.instance"] <- null;
                ::jstatic["VisibleCellPositionsSingleton.instance"] <- ::VisibleCellPositionsSingleton().jinit_VisibleCellPositionsSingleton_0();
            }
        }
        return ::jstatic["VisibleCellPositionsSingleton.instance"];
    }
    function staticSet_instance(value) {
        if (::VisibleCellPositionsSingleton.jclinitstate[0] != 3) ::jclinit(::VisibleCellPositionsSingleton);
        ::jstatic["VisibleCellPositionsSingleton.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::VisibleCellPositionsSingleton, ["instance"]);
    }
    

    function getInstance_0() {
        return ::VisibleCellPositionsSingleton.staticGet_instance();
    }
    

    function jinit_VisibleCellPositionsSingleton_0() {
        if (::VisibleCellPositionsSingleton.jclinitstate[0] != 3) ::jclinit(::VisibleCellPositionsSingleton);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_VisibleCellPositionsSingleton();
        ::LocalPlayerBuildingEventHandler.getInstance_0().addListenerInterface_1(this);
        ::ScrollMapEventHandler.getInstance_0().addListenerInterface_1(this);
        return this;
    }
    

    function init_1(simpleTiledLayer) {
        this.paintSimpleTiledLayer = this.ALL_VISIBLE_TILEDLAYER;
        this.currentIndex = 0;
        local rows = simpleTiledLayer.getRows_0();
        local columns = simpleTiledLayer.getColumns_0();
        this.stationaryVisibleCellPositions = ::jnewarray2(rows, columns, 0);
        this.visibleCellPositions = ::jnewarray2(rows, columns, 0);
        this.currentlyVisibleCellPositions = ::jnewarray2(rows, columns, 0);
        this.setSimpleTiledLayer_1(simpleTiledLayer);
    }
    

    function onEvent_1(eventObject) {
        ::ForcedLogUtil.log_2(::EventStrings.getInstance_0().PERFORMANCE_MESSAGE, this);
    }
    

    function onBuildingEvent_1(event) {
        this.paintSimpleTiledLayer = this.simpleTiledLayer;
    }
    

    function onMoveEvent_1(scrollMapEvent) {
        this.move_2(scrollMapEvent.getDx_0(), scrollMapEvent.getDy_0());
    }
    

    function addStationaryCellPositions_1(list) {
        for (local index = ::jint(list.size_0() - 1); (index >= 0); index--) {
            local cellPosition = list.get_1(index);
            this.stationaryVisibleCellPositions[cellPosition.getRow_0()][cellPosition.getColumn_0()] = ::jshort(this.stationaryVisibleCellPositions[cellPosition.getRow_0()][cellPosition.getColumn_0()] + 1);
        }
    }
    

    function removeStationaryCellPositions_1(list) {
        for (local index = ::jint(list.size_0() - 1); (index >= 0); index--) {
            local cellPosition = list.get_1(index);
            this.stationaryVisibleCellPositions[cellPosition.getRow_0()][cellPosition.getColumn_0()] = ::jshort(this.stationaryVisibleCellPositions[cellPosition.getRow_0()][cellPosition.getColumn_0()] - 1);
        }
    }
    

    function update_0() {
        if ((this.currentIndex == 0)) {
            local temp = this.currentlyVisibleCellPositions;
            this.currentlyVisibleCellPositions = this.visibleCellPositions;
            this.visibleCellPositions = temp;
            for (local index = ::jint(this.visibleCellPositions.len() - 1); (index >= 0); index--) {
                for (local index2 = ::jint(this.visibleCellPositions[0].len() - 1); (index2 >= 0); index2--) {
                    this.visibleCellPositions[index][index2] = this.stationaryVisibleCellPositions[index][index2];
                }
            }
        }
        this.currentIndex += (this.currentIndex != 2147483647 ? 1 : -4294967295);
        if ((this.currentIndex > 10)) {
            this.currentIndex = 0;
        }
    }
    

    function shouldProcess_0() {
        if ((this.currentIndex == 0)) {
            return true;
        } else {
            return false;
        }
    }
    

    function addCellPositions_1(list) {
        for (local index = ::jint(list.size_0() - 1); (index >= 0); index--) {
            local cellPosition = list.get_1(index);
            this.visibleCellPositions[cellPosition.getRow_0()][cellPosition.getColumn_0()] = ::jshort(this.visibleCellPositions[cellPosition.getRow_0()][cellPosition.getColumn_0()] + 1);
        }
    }
    

    function isVisible_1(cellPosition) {
        if ((::jint(this.visibleCellPositions[cellPosition.getRow_0()][cellPosition.getColumn_0()]) > 0)) {
            return true;
        } else {
            return false;
        }
    }
    

    function move_2(dx, dy) {
        this.getSimpleTiledLayer_0().moveDXY_2(dx, dy);
    }
    

    function paint_1(graphics) {
        this.paintSimpleTiledLayer.paint_2(graphics, this.currentlyVisibleCellPositions);
    }
    

    function setSimpleTiledLayer_1(simpleTiledLayer) {
        this.simpleTiledLayer = simpleTiledLayer;
    }
    

    function getSimpleTiledLayer_0() {
        return this.simpleTiledLayer;
    }
}


