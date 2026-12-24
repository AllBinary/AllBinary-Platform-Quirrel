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
// package org.allbinary.media.graphics.geography.map.racetrack

::BasePathFindingInfoFactory <- class(::JObject) {
    static jclassname = "BasePathFindingInfoFactory";
    static jpackage = "org.allbinary.media.graphics.geography.map.racetrack";
    static jinterfaces = " ";
    logUtil = null;

    function initFields_BasePathFindingInfoFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
    }

    function jinit_BasePathFindingInfoFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasePathFindingInfoFactory();
        return this;
    }
    

    function init_3(geographicMapInterface, pathFindingInfo, mapArray) {
        local jlocalouter_BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor = this; ::BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor <- class(::JObject) {
    static jclassname = "BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor";
    static jpackage = "org.allbinary.media.graphics.geography.map.racetrack";
    static jinterfaces = " GeographicMapCellPositionFactoryInitVisitorInterface ";
    startLineId = 0;
    finishLineId = 0;
    pathFindingInfoFactory = null;
    geographicMapInterface = null;
    pathFindingInfo = null;
    mapArray = null;

    function initFields_BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor() {
                ;
                ;
                ;
                ;
                ;
                ;
    }
            

            function jinit_BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor_4(pathFindingInfoFactory, geographicMapInterface, pathFindingInfo, mapArray) {
                ::JObject.jinit_JObject_0.call(this);
                this.initFields_BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor();
                this.pathFindingInfoFactory = pathFindingInfoFactory;
                this.geographicMapInterface = geographicMapInterface;
                this.pathFindingInfo = pathFindingInfo;
                this.mapArray = mapArray;
                local raceTrackGeographicMapCellTypeFactory = geographicMapInterface.getGeographicMapCellTypeFactory_0();
                this.startLineId = raceTrackGeographicMapCellTypeFactory.getStartType_0();
                this.finishLineId = raceTrackGeographicMapCellTypeFactory.getEndType_0();
                return this;
            }
            

            function visit_2(tiledLayer, cellPosition) {
                local row = cellPosition.getRow_0();
                local column = cellPosition.getColumn_0();
                try {
                    local cellTypeId = this.mapArray[row][column];
                    local geographicCellType = this.geographicMapInterface.getCellTypeFromMapCellTypeInt_1(cellTypeId);
                    if ((geographicCellType == this.startLineId)) {
                        this.pathFindingInfoFactory.addStartPathFindingNode_2(this.pathFindingInfo, cellPosition);
                    }
                    if ((geographicCellType == this.finishLineId)) {
                        if ((geographicCellType == this.startLineId)) {
                            this.pathFindingInfoFactory.addEndPathFindingNode_2(this.pathFindingInfo, this.geographicMapInterface.getGeographicMapCellPositionFactoryInterface_0().getInstance_7(this.geographicMapInterface, cellPosition.getColumn_0(), cellPosition.getRow_0(), tiledLayer.getColumns_0(), tiledLayer.getRows_0(), tiledLayer.getCellWidth_0(), tiledLayer.getCellHeight_0()));
                        } else {
                            this.pathFindingInfoFactory.addEndPathFindingNode_2(this.pathFindingInfo, cellPosition);
                        }
                    }
                    local raceTrackGeographicMapCellTypeFactory = this.geographicMapInterface.getGeographicMapCellTypeFactory_0();
                    local geographicMapCellTypeFactory = ::GeographicMapCellTypeFactory.getInstance_0();
                    if (raceTrackGeographicMapCellTypeFactory.isPath_1(geographicMapCellTypeFactory.get_1(geographicCellType))) {
                        ::RaceTrackRoadsGeographicMapCellHistoryFactory.getInstance_0().track_1(cellPosition);
                    } else {
                    }
                } catch (jcaught0v) {
                    local jcaught0 = ::jcatch(jcaught0v);
                    if (::jinstanceof(jcaught0, "Exception")) {
                        local e = jcaught0;
                    local commonSeps = ::CommonSeps.getInstance_0();
                    this.pathFindingInfoFactory.logUtil.put_4(::jcall(::StringMaker().jinit_StringMaker_0().append_1(commonSeps.BRACKET_OPEN).appendint_1(row).append_1(commonSeps.BRACKET_CLOSE).append_1(commonSeps.BRACKET_OPEN).appendint_1(column).append_1("] in [").appendint_1(this.mapArray.len()).append_1(commonSeps.BRACKET_CLOSE).append_1(commonSeps.BRACKET_OPEN).appendint_1(this.mapArray[0].len()).append_1(commonSeps.BRACKET_CLOSE), "toString_0"), this, "visit", e);
                    throw e;
                    } else {
                        throw jcaught0;
                    }
                }
            }
};

        geographicMapInterface.getGeographicMapCellPositionFactory_0().visit_1(::BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor().jinit_BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor_4(this, geographicMapInterface, pathFindingInfo, mapArray));
    }
    

    function addStartPathFindingNode_2(pathFindingInfo, startGeographicMapCellPosition) {
        pathFindingInfo.addStartPathFindingNode_1(::PathFindingNode().jinit_PathFindingNode_2(::NullUtil.getInstance_0().NULL_OBJECT, startGeographicMapCellPosition));
    }
    

    function addEndPathFindingNode_2(pathFindingInfo, endGeographicMapCellPosition) {
        pathFindingInfo.addEndPathFindingNode_1(::PathFindingNode().jinit_PathFindingNode_2(::NullUtil.getInstance_0().NULL_OBJECT, endGeographicMapCellPosition));
    }
    

    function getInstancePathFindingInfo_2(geographicMapInterface, graphArray) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
}


