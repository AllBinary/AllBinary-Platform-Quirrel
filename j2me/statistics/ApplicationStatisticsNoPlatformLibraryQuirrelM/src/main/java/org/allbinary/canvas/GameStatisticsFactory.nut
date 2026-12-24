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

//NoPlatform
::GameStatisticsFactory <- class(::BaseGameStatistics) {
    static jclassname = "GameStatisticsFactory";
    static jpackage = "org.allbinary.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GameStatisticsFactory"];

    function initFields_GameStatisticsFactory() {
    }

    function jinit_GameStatisticsFactory_0() {
        if (::GameStatisticsFactory.jclinitstate[0] != 3) ::jclinit(::GameStatisticsFactory);
        ::BaseGameStatistics.jinit_BaseGameStatistics_0.call(this);
        this.initFields_GameStatisticsFactory();
        return this;
    }
    function staticGet_instance() {
        if (::GameStatisticsFactory.jclinitstate[0] != 3) {
            ::jclinit(::GameStatisticsFactory);
            if (!("GameStatisticsFactory.instance" in ::jstatic)) {
                ::jstatic["GameStatisticsFactory.instance"] <- null;
                ::jstatic["GameStatisticsFactory.instance"] <- ::GameStatisticsFactory().jinit_GameStatisticsFactory_0();
            }
        }
        return ::jstatic["GameStatisticsFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::GameStatisticsFactory.jclinitstate[0] != 3) ::jclinit(::GameStatisticsFactory);
        ::jstatic["GameStatisticsFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GameStatisticsFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GameStatisticsFactory.staticGet_instance();
    }
    

    function add_1(string) {
    }
    

    function toString_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
}


