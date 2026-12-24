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
// package org.allbinary.canvas

::ProfilingRefreshHelper <- class(::AndroidGameStatistics) {
    static jclassname = "ProfilingRefreshHelper";
    static jpackage = "org.allbinary.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "ProfilingRefreshHelper"];
    firstTime = false;
    bestFrameProcessingTime = 0;
    worstFrameProcessingTime = 0;
    frameProcessingTimeElapsed = 0;

    function initFields_ProfilingRefreshHelper() {
        this.firstTime = true;
        ;
        ;
        ;
    }
    function staticGet_instance() {
        if (::ProfilingRefreshHelper.jclinitstate[0] != 3) {
            ::jclinit(::ProfilingRefreshHelper);
            if (!("ProfilingRefreshHelper.instance" in ::jstatic)) {
                ::jstatic["ProfilingRefreshHelper.instance"] <- null;
                ::jstatic["ProfilingRefreshHelper.instance"] <- ::ProfilingRefreshHelper().jinit_ProfilingRefreshHelper_0();
            }
        }
        return ::jstatic["ProfilingRefreshHelper.instance"];
    }
    function staticSet_instance(value) {
        if (::ProfilingRefreshHelper.jclinitstate[0] != 3) ::jclinit(::ProfilingRefreshHelper);
        ::jstatic["ProfilingRefreshHelper.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ProfilingRefreshHelper, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ProfilingRefreshHelper.staticGet_instance();
    }
    

    function jinit_ProfilingRefreshHelper_0() {
        if (::ProfilingRefreshHelper.jclinitstate[0] != 3) ::jclinit(::ProfilingRefreshHelper);
        ::AndroidGameStatistics.jinit_AndroidGameStatistics_0.call(this);
        this.initFields_ProfilingRefreshHelper();
        return this;
    }
    

    function initView_1(view) {
        ::AndroidGameStatistics.initView_1.call(this, view);
        this.frameProcessingTimeElapsed = this.getTimeDelayHelper_0().getStartTime_0();
        this.bestFrameProcessingTime = ::Integer.staticGet_MAX_VALUE();
        this.worstFrameProcessingTime = 0;
    }
    

    function nextFrame_0() {
        this.frameProcessingTimeElapsed = (::System.currentTimeMillis_0() - this.frameProcessingTimeElapsed);
        if ((this.firstTime != true)) {
            if ((this.frameProcessingTimeElapsed > this.worstFrameProcessingTime)) {
                this.worstFrameProcessingTime = ::jint(this.frameProcessingTimeElapsed);
            }
            if ((this.frameProcessingTimeElapsed < this.bestFrameProcessingTime)) {
                this.bestFrameProcessingTime = ::jint(this.frameProcessingTimeElapsed);
            }
        } else {
            this.firstTime = false;
        }
        ::AndroidGameStatistics.nextFrame_0.call(this);
    }
    

    function toString_0() {
        return ::jcall(::StringMaker().jinit_StringMaker_0().append_1(::AndroidGameStatistics.toString_0.call(this)).append_1(" Worst: ").appendint_1(this.worstFrameProcessingTime).append_1(" Best: ").appendint_1(this.bestFrameProcessingTime), "toString_0");
    }
}


