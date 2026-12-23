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

::MultipassWaypointPathRunnable <- class(::WaypointPathRunnableBase) {
    static jclassname = "MultipassWaypointPathRunnable";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    logUtil = null;
    basicArrayListUtil = null;
    multipassState = null;
    done = false;
    list = null;
    pathFindingInfo = null;
    FIRST_RUNNABLE = null;
    SECOND_RUNNABLE = null;
    END_RUNNABLE = null;
    ALREADY_ENDED_RUNNABLE = null;
    currentPassRunnable = null;

    function initFields_MultipassWaypointPathRunnable() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.basicArrayListUtil = ::BasicArrayListUtil.getInstance_0();
        this.multipassState = ::MultipassState().jinit_MultipassState_0();
        this.done = false;
        this.list = this.basicArrayListUtil.getImmutableInstance_0();
        this.pathFindingInfo = ::NullUtil.getInstance_0().NULL_OBJECT;
        this.FIRST_RUNNABLE = ::MultipassWaypointPathRunnable_FirstRunnable().jinit_MultipassWaypointPathRunnable_FirstRunnable_2(this, this);
        this.SECOND_RUNNABLE = ::MultipassWaypointPathRunnable_SecondRunnable().jinit_MultipassWaypointPathRunnable_SecondRunnable_2(this, this);
        this.END_RUNNABLE = ::MultipassWaypointPathRunnable_EndRunnable().jinit_MultipassWaypointPathRunnable_EndRunnable_2(this, this);
        this.ALREADY_ENDED_RUNNABLE = ::MultipassWaypointPathRunnable_MultipassWaypointPathRunnable_Anon_ALREADY_ENDED_RUNNABLE_1().jinit_MultipassWaypointPathRunnable_MultipassWaypointPathRunnable_Anon_ALREADY_ENDED_RUNNABLE_1_0();
        this.currentPassRunnable = this.FIRST_RUNNABLE;
    }
    

    function jinit_MultipassWaypointPathRunnable_0() {
        ::WaypointPathRunnableBase.jinit_WaypointPathRunnableBase_0.call(this);
        this.initFields_MultipassWaypointPathRunnable();
        return this;
    }
    

    function setRunning_1(isRunning) {
        this.runningP = isRunning;
        if (this.runningP) {
            this.reset_0();
            this.done = false;
        }
    }
    

    function run_0() {
        local logUtil = ::LogUtil.getInstance_0();
        try {
            this.currentPassRunnable.run_0();
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            logUtil.put_4(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
            this.setRunning_1(false);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function reset2_0() {
        this.multipassState.step = 0;
        this.multipassState.iteration = 0;
        this.multipassState.iteration2 = 0;
        this.pathFindingInfo = ::NullUtil.getInstance_0().NULL_OBJECT;
    }
    

    function finish_0() {
        this.reset2_0();
        this.currentPassRunnable = this.ALREADY_ENDED_RUNNABLE;
        this.done = true;
    }
    

    function isDone_0() {
        return this.done;
    }
    

    function reset_0() {
        this.reset2_0();
        this.currentPassRunnable = this.FIRST_RUNNABLE;
        this.done = false;
    }
    

    function processFirstRunnable_0() {
        try {
            this.pathFindingLayer.getWaypointRunnableLogHelper_0().start_1(this.pathFindingLayer);
            this.reset2_0();
            local geographicMapCellPosition = this.pathFindingLayer.getCurrentGeographicMapCellPosition_0();
            if ((geographicMapCellPosition == null)) {
                throw ::Exception().jinit_Exception_1("Should never be running here");
            }
            this.pathFindingInfo = this.targetPathFindingLayer.getWaypointBehavior_0().getWaypoint_0().getPathFindingInfo_1(geographicMapCellPosition);
            local localPathFindingInfo = this.pathFindingInfo;
            this.list = this.targetPathFindingLayer.getWaypointBehavior_0().getWaypoint_0().getPathsList_3(geographicMapCellPosition, localPathFindingInfo, this.multipassState);
            if ((this.list != this.basicArrayListUtil.getImmutableInstance_0())) {
                this.END_RUNNABLE.run_0();
            } else {
                this.currentPassRunnable = this.SECOND_RUNNABLE;
            }
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.put_4(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
            this.setRunning_1(false);
            this.finish_0();
            } else {
                throw jcaught1;
            }
        }
    }
    

    function processSecondRunnable_0() {
        try {
            local geographicMapCellPosition = this.pathFindingLayer.getCurrentGeographicMapCellPosition_0();
            local localPathFindingInfo = this.pathFindingInfo;
            this.list = this.targetPathFindingLayer.getWaypointBehavior_0().getWaypoint_0().getPathsList_3(geographicMapCellPosition, localPathFindingInfo, this.multipassState);
            if ((this.list != this.basicArrayListUtil.getImmutableInstance_0())) {
                this.END_RUNNABLE.run_0();
            }
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.put_4(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
            this.setRunning_1(false);
            this.finish_0();
            } else {
                throw jcaught2;
            }
        }
    }
    

    function processEndRunnable_0() {
        try {
            local waypointBehavior = this.pathFindingLayer.getWaypointBehavior_0();
            waypointBehavior.setWaypointPathsList_1(this.list);
            this.pathFindingLayer.getWaypointRunnableLogHelper_0().end_1(this.pathFindingLayer);
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "Exception")) {
                local e = jcaught3;
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.put_4(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
            this.setRunning_1(false);
            } else {
                throw jcaught3;
            }
        }
        this.finish_0();
    }
}

::MultipassWaypointPathRunnable_FirstRunnable <- class(::ARunnable) {
    static jclassname = "MultipassWaypointPathRunnable_FirstRunnable";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    jouter = null;
    multipassWaypointPathRunnable = null;

    function initFields_MultipassWaypointPathRunnable_FirstRunnable() {
            ;
            ;
    }
        

        function jinit_MultipassWaypointPathRunnable_FirstRunnable_2(jouter, multipassWaypointPathRunnable) {
            ::ARunnable.jinit_ARunnable_0.call(this);
            this.initFields_MultipassWaypointPathRunnable_FirstRunnable();
            this.jouter = jouter;
            this.multipassWaypointPathRunnable = multipassWaypointPathRunnable;
            return this;
        }
        

        function run_0() {
            this.multipassWaypointPathRunnable.processFirstRunnable_0();
        }
}

//    private boolean first = true;
::MultipassWaypointPathRunnable_SecondRunnable <- class(::ARunnable) {
    static jclassname = "MultipassWaypointPathRunnable_SecondRunnable";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    jouter = null;
    multipassWaypointPathRunnable = null;

    function initFields_MultipassWaypointPathRunnable_SecondRunnable() {
            ;
            ;
    }
        

        function jinit_MultipassWaypointPathRunnable_SecondRunnable_2(jouter, multipassWaypointPathRunnable) {
            ::ARunnable.jinit_ARunnable_0.call(this);
            this.initFields_MultipassWaypointPathRunnable_SecondRunnable();
            this.jouter = jouter;
            this.multipassWaypointPathRunnable = multipassWaypointPathRunnable;
            return this;
        }
        

        function run_0() {
            this.multipassWaypointPathRunnable.processSecondRunnable_0();
        }
}

::MultipassWaypointPathRunnable_EndRunnable <- class(::ARunnable) {
    static jclassname = "MultipassWaypointPathRunnable_EndRunnable";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    jouter = null;
    multipassWaypointPathRunnable = null;

    function initFields_MultipassWaypointPathRunnable_EndRunnable() {
            ;
            ;
    }
        

        function jinit_MultipassWaypointPathRunnable_EndRunnable_2(jouter, multipassWaypointPathRunnable) {
            ::ARunnable.jinit_ARunnable_0.call(this);
            this.initFields_MultipassWaypointPathRunnable_EndRunnable();
            this.jouter = jouter;
            this.multipassWaypointPathRunnable = multipassWaypointPathRunnable;
            return this;
        }
        

        function run_0() {
            this.multipassWaypointPathRunnable.processEndRunnable_0();
        }
}

::MultipassWaypointPathRunnable_MultipassWaypointPathRunnable_Anon_ALREADY_ENDED_RUNNABLE_1 <- class(::ARunnable) {
    static jclassname = "MultipassWaypointPathRunnable_MultipassWaypointPathRunnable_Anon_ALREADY_ENDED_RUNNABLE_1";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";

    function initFields_MultipassWaypointPathRunnable_MultipassWaypointPathRunnable_Anon_ALREADY_ENDED_RUNNABLE_1() {
    }
        

        function jinit_MultipassWaypointPathRunnable_MultipassWaypointPathRunnable_Anon_ALREADY_ENDED_RUNNABLE_1_0() {
            ::ARunnable.jinit_ARunnable_0.call(this);
            this.initFields_MultipassWaypointPathRunnable_MultipassWaypointPathRunnable_Anon_ALREADY_ENDED_RUNNABLE_1();
            return this;
        }
        

        function run_0() {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
}


