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

::RaceTrackAdjacentDropCellPositionGenerator <- class(::RaceTrackDropCellPositionGenerator) {
    static jclassname = "RaceTrackAdjacentDropCellPositionGenerator";
    static jpackage = "org.allbinary.media.graphics.geography.map.racetrack.drop";
    static jinterfaces = " ";
    static jclinitstate = [0, "RaceTrackAdjacentDropCellPositionGenerator"];
    layerCoveringCellPositionsUtil = null;
    groupCommonFactory = null;
    surroundingCellPositions = null;
    hashtable = null;
    geographicMapDirectionUtil = null;

    function initFields_RaceTrackAdjacentDropCellPositionGenerator() {
        this.layerCoveringCellPositionsUtil = ::LayerCoveringCellPositionsUtil.getInstance_0();
        this.groupCommonFactory = ::GroupCommonFactory.getInstance_0();
        this.surroundingCellPositions = ::jnewarray(4, null);
        this.hashtable = ::StdUtil.getInstance_0().createHashtable_0();
        this.geographicMapDirectionUtil = ::GeographicMapDirectionUtil.getInstance_0();
    }
    function staticGet_SINGLETON() {
        if (::RaceTrackAdjacentDropCellPositionGenerator.jclinitstate[0] != 3) {
            ::jclinit(::RaceTrackAdjacentDropCellPositionGenerator);
            if (!("RaceTrackAdjacentDropCellPositionGenerator.SINGLETON" in ::jstatic)) {
                ::jstatic["RaceTrackAdjacentDropCellPositionGenerator.SINGLETON"] <- null;
                ::jstatic["RaceTrackAdjacentDropCellPositionGenerator.SINGLETON"] <- ::RaceTrackAdjacentDropCellPositionGenerator().jinit_RaceTrackAdjacentDropCellPositionGenerator_0();
            }
        }
        return ::jstatic["RaceTrackAdjacentDropCellPositionGenerator.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::RaceTrackAdjacentDropCellPositionGenerator.jclinitstate[0] != 3) ::jclinit(::RaceTrackAdjacentDropCellPositionGenerator);
        ::jstatic["RaceTrackAdjacentDropCellPositionGenerator.SINGLETON"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::RaceTrackAdjacentDropCellPositionGenerator, ["SINGLETON"]);
    }
    

    function getInstance_0() {
        return ::RaceTrackAdjacentDropCellPositionGenerator.staticGet_SINGLETON();
    }
    

    function jinit_RaceTrackAdjacentDropCellPositionGenerator_0() {
        if (::RaceTrackAdjacentDropCellPositionGenerator.jclinitstate[0] != 3) ::jclinit(::RaceTrackAdjacentDropCellPositionGenerator);
        ::RaceTrackDropCellPositionGenerator.jinit_RaceTrackDropCellPositionGenerator_0.call(this);
        this.initFields_RaceTrackAdjacentDropCellPositionGenerator();
        return this;
    }
    

    function getFirstNonRoadAdjacentCellPosition_2(column, row) {
        local nonRoadGeographicMapCellPosition = ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION();
        local geographicMapCellPositionFactory = this.raceTrackGeographicMap.getGeographicMapCellPositionFactory_0();
        this.surroundingCellPositions[0] = geographicMapCellPositionFactory.getAt_2(column, ::jint(row - 1));
        this.surroundingCellPositions[1] = geographicMapCellPositionFactory.getAt_2(column, ::jint(row + 1));
        this.surroundingCellPositions[2] = geographicMapCellPositionFactory.getAt_2(::jint(column - 1), row);
        this.surroundingCellPositions[3] = geographicMapCellPositionFactory.getAt_2(::jint(column + 1), row);
        local baseRaceTrackGeographicMap = this.raceTrackGeographicMap;
        local raceTrackGeographicMapCellTypeFactory = baseRaceTrackGeographicMap.getGeographicMapCellTypeFactory_0();
        local geographicMapCellPosition = null;
        local raceTrackGeographicMapCellType = null;
        for (local index = this.surroundingCellPositions.len(); ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
            geographicMapCellPosition = this.surroundingCellPositions[index];
            raceTrackGeographicMapCellType = this.raceTrackGeographicMap.getCellTypeAt_1(geographicMapCellPosition);
            if (!raceTrackGeographicMapCellTypeFactory.isPath_1(raceTrackGeographicMapCellType)) {
                nonRoadGeographicMapCellPosition = geographicMapCellPosition;
                break;
            }
        }
        return nonRoadGeographicMapCellPosition;
    }
    

    function update_2(allBinaryGameLayerManager, geographicMapInterface) {
        this.hashtable.put_2(::AllBinaryGameLayerManager.staticGet_ID(), allBinaryGameLayerManager);
        ::RaceTrackDropCellPositionGenerator.update_2.call(this, allBinaryGameLayerManager, geographicMapInterface);
    }
    

    function drop_2(allBinaryLayerManager, index) {
        local geographicMapCellPosition = this.list.get_1(index);
        local randomGeographicMapCellPosition = this.getFirstNonRoadAdjacentCellPosition_2(geographicMapCellPosition.getColumn_0(), geographicMapCellPosition.getRow_0());
        if ((randomGeographicMapCellPosition == null)) {
            return;
        }
        local dropCellPositionHistory = ::DropCellPositionHistory.getInstance_0();
        if (!dropCellPositionHistory.isCellPositionWithDrop_1(geographicMapCellPosition)) {
            local direction = this.geographicMapDirectionUtil.getDirectionFromCellPositionToAdjacentCellPosition_2(randomGeographicMapCellPosition, geographicMapCellPosition);
            local objectCanBeNull = this.hashtable.get_1(this.groupCommonFactory.ID);
            if ((objectCanBeNull != null)) {
            } else {
                this.hashtable.put_2(this.groupCommonFactory.ID, ::BasicGroupFactory.getInstance_0().NONE_ARRAY);
            }
            this.hashtable.put_2(::DirectionFactory.getInstance_0().NAME, direction);
            local point = randomGeographicMapCellPosition.getPoint_0();
            local x = point.getX_0();
            local y = point.getY_0();
            local z = point.getZ_0();
            local layerInterface = ::RaceTrackAdjacentDropLayerFactory.getInstance_0().getRandomInstance_0().getNextInstance_4(this.hashtable, x, y, z);
            local baseRaceTrackGeographicMap = this.raceTrackGeographicMap;
            local list = this.layerCoveringCellPositionsUtil.getAll_4(baseRaceTrackGeographicMap, randomGeographicMapCellPosition, layerInterface, ::BasicArrayListD().jinit_BasicArrayListD_0());
            if (dropCellPositionHistory.anyCellPositionWithDrop_1(list)) {
                return;
            }
            local geographicMapCellType = null;
            for (local index2 = list.size_0(); ((--index2 == -2147483649 ? (index2 += 4294967296) : index2) >= 0); ) {
                geographicMapCellType = this.raceTrackGeographicMap.getCellTypeAt_1(list.get_1(index2));
                if (this.raceTrackGeographicMapCellTypeFactory.isPath_1(geographicMapCellType)) {
                    return;
                }
            }
            dropCellPositionHistory.addAll_2(list, layerInterface);
            allBinaryLayerManager.append_1(layerInterface);
        }
    }
}


