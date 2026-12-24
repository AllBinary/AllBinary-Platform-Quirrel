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
// package org.allbinary.media.graphics.geography.map.racetrack.drop

::RaceTrackRandomDropCellPositionGenerator <- class(::RaceTrackDropCellPositionGenerator) {
    static jclassname = "RaceTrackRandomDropCellPositionGenerator";
    static jpackage = "org.allbinary.media.graphics.geography.map.racetrack.drop";
    static jinterfaces = " ";
    static jclinitstate = [0, "RaceTrackRandomDropCellPositionGenerator"];
    myRandomFactory = null;
    cellsPerRowOrColumn = 0;
    totalCells = 0;
    rowArray = null;
    columnArray = null;
    cellWidth = 0;
    cellHeight = 0;

    function initFields_RaceTrackRandomDropCellPositionGenerator() {
        this.myRandomFactory = ::MyRandomFactory.getInstance_0();
        this.cellsPerRowOrColumn = 3;
        this.totalCells = ::jint(this.cellsPerRowOrColumn * this.cellsPerRowOrColumn);
        this.rowArray = [0, 1, 2, 0, 1, 2, 0, 1, 2];
        this.columnArray = [0, 0, 0, 1, 1, 1, 2, 2, 2];
        ;
        ;
    }
    function staticGet_SINGLETON() {
        if (::RaceTrackRandomDropCellPositionGenerator.jclinitstate[0] != 3) {
            ::jclinit(::RaceTrackRandomDropCellPositionGenerator);
            if (!("RaceTrackRandomDropCellPositionGenerator.SINGLETON" in ::jstatic)) {
                ::jstatic["RaceTrackRandomDropCellPositionGenerator.SINGLETON"] <- null;
                ::jstatic["RaceTrackRandomDropCellPositionGenerator.SINGLETON"] <- ::RaceTrackRandomDropCellPositionGenerator().jinit_RaceTrackRandomDropCellPositionGenerator_0();
            }
        }
        return ::jstatic["RaceTrackRandomDropCellPositionGenerator.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::RaceTrackRandomDropCellPositionGenerator.jclinitstate[0] != 3) ::jclinit(::RaceTrackRandomDropCellPositionGenerator);
        ::jstatic["RaceTrackRandomDropCellPositionGenerator.SINGLETON"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::RaceTrackRandomDropCellPositionGenerator, ["SINGLETON"]);
    }
    

    function getInstance_0() {
        return ::RaceTrackRandomDropCellPositionGenerator.staticGet_SINGLETON();
    }
    

    function jinit_RaceTrackRandomDropCellPositionGenerator_0() {
        if (::RaceTrackRandomDropCellPositionGenerator.jclinitstate[0] != 3) ::jclinit(::RaceTrackRandomDropCellPositionGenerator);
        ::RaceTrackDropCellPositionGenerator.jinit_RaceTrackDropCellPositionGenerator_0.call(this);
        this.initFields_RaceTrackRandomDropCellPositionGenerator();
        return this;
    }
    

    function update_2(allBinaryGameLayerManager, geographicMapInterface) {
        ::RaceTrackDropCellPositionGenerator.update_2.call(this, allBinaryGameLayerManager, geographicMapInterface);
        local tiledLayer = geographicMapInterface.getAllBinaryTiledLayer_0();
        this.cellWidth = ::jint(tiledLayer.getCellWidth_0() / this.cellsPerRowOrColumn);
        this.cellHeight = ::jint(tiledLayer.getCellHeight_0() / this.cellsPerRowOrColumn);
    }
    

    function drop_2(allBinaryLayerManager, index) {
        local geographicMapCellPosition = this.list.get_1(index);
        local point = geographicMapCellPosition.getPoint_0();
        local randomCell = this.myRandomFactory.getAbsoluteNextInt_1(this.totalCells);
        local row = this.rowArray[randomCell];
        local column = this.columnArray[randomCell];
        local x = ::jint(point.getX_0() + (::jint(row * this.cellWidth)));
        local y = ::jint(point.getY_0() + (::jint(column * this.cellHeight)));
        local pickedUpLayerInterfaceFactory = ::DropLayerFactory.getInstance_0().getRandomInstance_0();
        local tiledLayer = this.raceTrackGeographicMap.getAllBinaryTiledLayer_0();
        local pickupLayer = ::PickupLayerCircularStaticPool.getInstance_0().getInstanceXYZ_4(pickedUpLayerInterfaceFactory, x, y, ::jint(tiledLayer.getZP_0() + 3));
        pickupLayer.setTiledLayer_1(tiledLayer);
        allBinaryLayerManager.append_1(pickupLayer);
    }
}


