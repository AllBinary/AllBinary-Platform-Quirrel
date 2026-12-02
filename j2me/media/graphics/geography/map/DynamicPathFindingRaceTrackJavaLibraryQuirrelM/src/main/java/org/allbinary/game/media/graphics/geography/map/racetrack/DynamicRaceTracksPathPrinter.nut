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

::DynamicRaceTracksPathPrinter <- class(::RaceTracksPathPrinter) {
    static jclassname = "DynamicRaceTracksPathPrinter";
    static jpackage = "org.allbinary.game.media.graphics.geography.map.racetrack";
    static jinterfaces = " ";
    logUtil = null;

    function initFields_DynamicRaceTracksPathPrinter() {
        this.logUtil = ::LogUtil.getInstance_0();
    }

    function jinit_DynamicRaceTracksPathPrinter_0() {
        ::RaceTracksPathPrinter.jinit_RaceTracksPathPrinter_0.call(this);
        this.initFields_DynamicRaceTracksPathPrinter();
        return this;
    }
    

    function printAllPaths_3(raceTrackGeographicMapInterfaceFactoryInterface, pathFindingInfo, size) {
        try {
            for (local index = 0; (index < size); index++) {
                local geographicMapInterface = raceTrackGeographicMapInterfaceFactoryInterface.getTrackInstance_1(::SmallIntegerSingletonFactory.getInstance_0().getAt_1(index));
                local list = ::PathGenerator.getInstance_0().createList_4(geographicMapInterface, ::RaceTrackRoadsGeographicMapCellHistoryFactory.getInstance_0(), pathFindingInfo, 10);
                ::System.staticGet_out().println_1(("Track " + ::jstr(index)));
                this.printPaths_1(list);
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.put_4(commonStrings.EXCEPTION, this, commonStrings.PROCESS, e);
            } else {
                throw jcaught0;
            }
        }
    }
}


