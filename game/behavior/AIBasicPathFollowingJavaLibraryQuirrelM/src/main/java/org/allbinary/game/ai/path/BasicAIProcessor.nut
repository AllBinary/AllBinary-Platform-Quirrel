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
// package org.allbinary.game.ai.path

::BasicAIProcessor <- class(::JObject) {
    static jclassname = "BasicAIProcessor";
    static jpackage = "org.allbinary.game.ai.path";
    static jinterfaces = " ";
    name = null;
    geographicMapCellHistory = null;
    geographicMapCellPositionBasicArrayList = null;
    geographicMapCellPathHistoryInfo = null;
    basicAI = null;
    geographicMapDirectionUtil = null;

    function initFields_BasicAIProcessor() {
        ;
        ;
        ;
        ;
        ;
        this.geographicMapDirectionUtil = ::GeographicMapDirectionUtil.getInstance_0();
    }
    

    function jinit_BasicAIProcessor_6(name, geographicMapCellHistory, geographicMapCellPathHistoryInfo, chosenPathList, angleInfo, seed) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicAIProcessor();
        this.name = name;
        this.geographicMapCellHistory = geographicMapCellHistory;
        this.geographicMapCellPositionBasicArrayList = chosenPathList;
        this.geographicMapCellPathHistoryInfo = geographicMapCellPathHistoryInfo;
        this.setName_1(name);
        this.setNewPath_2(geographicMapCellHistory, chosenPathList);
        this.basicAI = ::BasicDirectionAIHelper().jinit_BasicDirectionAIHelper_2(this.getName_0(), angleInfo);
        return this;
    }
    

    function setNewPath_2(geographicMapCellHistory, chosenPathList) {
        this.setGeographicMapCellHistory_1(geographicMapCellHistory);
        this.geographicMapCellPositionBasicArrayList = chosenPathList;
        this.init_0();
    }
    

    function init_0() {
        this.geographicMapCellPathHistoryInfo = ::GeographicMapCellPathHistoryInfo().jinit_GeographicMapCellPathHistoryInfo_0();
        this.geographicMapCellPathHistoryInfo.setPreviousOnPathGeographicMapCellPosition_1(this.geographicMapCellPositionBasicArrayList.get_1(::jint(this.geographicMapCellPositionBasicArrayList.size_0() - 1)));
        this.geographicMapCellPathHistoryInfo.setNextOnPathGeographicMapCellPosition_1(this.geographicMapCellPositionBasicArrayList.get_1(::jint(this.geographicMapCellPositionBasicArrayList.size_0() - 1)));
        this.update_0();
    }
    

    function goTowardNextChosenOnPathPosition_1(currentGeographicMapCellPosition) {
        local keyDirection = ::jint(-1);
        local goToGeographicMapCellPosition = this.geographicMapCellPathHistoryInfo.getNextChosenOnPathGeographicMapCellPosition_0();
        local geographicMapDirectionData = this.geographicMapDirectionUtil.getDirectionFromCellPositionToAdjacentCellPosition_2(currentGeographicMapCellPosition, goToGeographicMapCellPosition);
        if ((geographicMapDirectionData == ::DirectionFactory.getInstance_0().NOT_BORDERED_WITH)) {
            geographicMapDirectionData = this.geographicMapDirectionUtil.getDirectionFromCellPositionToCellPosition_2(currentGeographicMapCellPosition, goToGeographicMapCellPosition);
        }
        keyDirection = this.basicAI.getAIKeyPressedFromDirection_1(geographicMapDirectionData);
        return keyDirection;
    }
    

    function update_0() {
        this.geographicMapCellPathHistoryInfo.setNextUnvisitedOnPathGeographicMapCellPosition_1(this.getGeographicMapCellHistory_0().getFirstUnvisited_0());
        this.geographicMapCellPathHistoryInfo.setNextChosenOnPathGeographicMapCellPosition_1(this.geographicMapCellPathHistoryInfo.getNextUnvisitedOnPathGeographicMapCellPosition_0());
    }
    

    function processAI_2(myManager, currentGeographicMapCellPosition) {
        local keyDirection = ::jint(-1);
        if (::jcall(this.geographicMapCellPositionBasicArrayList, "contains_1", currentGeographicMapCellPosition)) {
            this.update_0();
            keyDirection = this.goTowardNextChosenOnPathPosition_1(currentGeographicMapCellPosition);
            this.geographicMapCellPathHistoryInfo.setPreviousOnPathGeographicMapCellPosition_1(currentGeographicMapCellPosition);
        } else {
            keyDirection = this.goTowardNextChosenOnPathPosition_1(currentGeographicMapCellPosition);
        }
        return keyDirection;
    }
    

    function getName_0() {
        return this.name;
    }
    

    function setName_1(name) {
        this.name = name;
    }
    

    function getGeographicMapCellPathHistoryInfo_0() {
        return this.geographicMapCellPathHistoryInfo;
    }
    

    function setGeographicMapCellPathHistoryInfo_1(geographicMapCellPathHistoryInfo) {
        this.geographicMapCellPathHistoryInfo = geographicMapCellPathHistoryInfo;
    }
    

    function getGeographicMapCellHistory_0() {
        return this.geographicMapCellHistory;
    }
    

    function setGeographicMapCellHistory_1(geographicMapCellHistory) {
        this.geographicMapCellHistory = geographicMapCellHistory;
    }
}


