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
// package org.allbinary.game.layer

::WaypointPathRunnableBase <- class(::JObject) {
    static jclassname = "WaypointPathRunnableBase";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " RunnableInterface PriorityRunnable ";
    layerDistanceUtil = null;
    pathFindingLayer = null;
    targetPathFindingLayer = null;
    priorityP = 0;
    runningP = false;

    function initFields_WaypointPathRunnableBase() {
        this.layerDistanceUtil = ::LayerDistanceUtil.getInstance_0();
        this.pathFindingLayer = ::NullPathFindingLayer.staticGet_NULL_PATH_FINDING_LAYER();
        this.targetPathFindingLayer = ::NullPathFindingLayer.staticGet_NULL_PATH_FINDING_LAYER();
        this.priorityP = ::Integer.staticGet_MAX_VALUE();
        this.runningP = false;
    }

    function jinit_WaypointPathRunnableBase_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_WaypointPathRunnableBase();
        return this;
    }
    

    function isRunning_0() {
        return this.runningP;
    }
    

    function setRunning_1(isRunning) {
        this.runningP = isRunning;
    }
    

    function setThread_1(thread) {
    }
    

    function setTargetLayer_1(waypointLayer) {
        this.targetPathFindingLayer = waypointLayer;
        this.setPriority_0();
    }
    

    function setPriority_0() {
        local pathFindingLayer = this.pathFindingLayer;
        local targetLayer = this.targetPathFindingLayer;
        if ((targetLayer != null)) {
            local distance = this.layerDistanceUtil.getDistance_2(targetLayer, pathFindingLayer);
            local distanceCategory = ::jint(distance / 70);
            this.priorityP = distanceCategory;
        }
    }
    

    function getTargetLayer_0() {
        return this.targetPathFindingLayer;
    }
    

    function setUnitLayer_1(unitLayer) {
        this.pathFindingLayer = unitLayer;
    }
    

    function getPriority_0() {
        return this.priorityP;
    }
    

    function isDone_0() {
        return true;
    }
    

    function run_0() {
    }
    

    function reset_0() {
    }
}


