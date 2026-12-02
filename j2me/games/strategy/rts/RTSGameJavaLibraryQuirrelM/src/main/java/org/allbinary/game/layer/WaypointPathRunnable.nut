/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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

::WaypointPathRunnable <- class(::WaypointPathRunnableBase) {
    static jclassname = "WaypointPathRunnable";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    logUtil = null;

    function initFields_WaypointPathRunnable() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    

    function jinit_WaypointPathRunnable_0() {
        ::WaypointPathRunnableBase.jinit_WaypointPathRunnableBase_0.call(this);
        this.initFields_WaypointPathRunnable();
        return this;
    }
    

    function run_0() {
        try {
            this.pathFindingLayer.getWaypointRunnableLogHelper_0().start_1(this.pathFindingLayer);
            local waypointBehavior = this.pathFindingLayer.getWaypointBehavior_0();
            local geographicMapCellPosition = this.pathFindingLayer.getCurrentGeographicMapCellPosition_0();
            if ((geographicMapCellPosition == null)) {
                throw ::Exception().jinit_Exception_1("Should never be running here");
            }
            waypointBehavior.setWaypointPathsList_1(this.targetPathFindingLayer.getWaypointBehavior_0().getWaypoint_0().getPathsListRunnable_1(geographicMapCellPosition));
            this.pathFindingLayer.getWaypointRunnableLogHelper_0().end_1(this.pathFindingLayer);
            ::Thread.sleep_1((15 + ((this.priorityP * 2))));
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.put_4(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
            this.setRunning_1(false);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function isDone_0() {
        return true;
    }
}


