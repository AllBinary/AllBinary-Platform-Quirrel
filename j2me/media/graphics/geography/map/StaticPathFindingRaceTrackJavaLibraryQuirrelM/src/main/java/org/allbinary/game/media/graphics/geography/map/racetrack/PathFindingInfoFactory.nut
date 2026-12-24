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
// package org.allbinary.game.media.graphics.geography.map.racetrack

::PathFindingInfoFactory <- class(::BasePathFindingInfoFactory) {
    static jclassname = "PathFindingInfoFactory";
    static jpackage = "org.allbinary.game.media.graphics.geography.map.racetrack";
    static jinterfaces = " ";
    static jclinitstate = [0, "PathFindingInfoFactory"];

    function initFields_PathFindingInfoFactory() {
    }
    function staticGet_instance() {
        if (::PathFindingInfoFactory.jclinitstate[0] != 3) {
            ::jclinit(::PathFindingInfoFactory);
            if (!("PathFindingInfoFactory.instance" in ::jstatic)) {
                ::jstatic["PathFindingInfoFactory.instance"] <- null;
                ::jstatic["PathFindingInfoFactory.instance"] <- ::PathFindingInfoFactory().jinit_PathFindingInfoFactory_0();
            }
        }
        return ::jstatic["PathFindingInfoFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::PathFindingInfoFactory.jclinitstate[0] != 3) ::jclinit(::PathFindingInfoFactory);
        ::jstatic["PathFindingInfoFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::PathFindingInfoFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::PathFindingInfoFactory.staticGet_instance();
    }
    

    function jinit_PathFindingInfoFactory_0() {
        if (::PathFindingInfoFactory.jclinitstate[0] != 3) ::jclinit(::PathFindingInfoFactory);
        ::BasePathFindingInfoFactory.jinit_BasePathFindingInfoFactory_0.call(this);
        this.initFields_PathFindingInfoFactory();
        return this;
    }
    

    function getInstancePathFindingInfo_2(geographicMapInterface, graphArray) {
        local commonStrings = ::CommonStrings.getInstance_0();
        ::PreLogUtil.put_3(commonStrings.START, this, commonStrings.GET_INSTANCE);
        local pathFindingInfo = ::PathFindingInfo().jinit_PathFindingInfo_3(::PathFindingNodeCostInfoFactoryBase().jinit_PathFindingNodeCostInfoFactoryBase_0(), ::BasicArrayListS().jinit_BasicArrayListS_1(1), ::BasicArrayListS().jinit_BasicArrayListS_1(1));
        ::RaceTrackRoadsGeographicMapCellHistoryFactory.getInstance_0().init_0();
        this.init_3(geographicMapInterface, pathFindingInfo, graphArray);
        return pathFindingInfo;
    }
}


