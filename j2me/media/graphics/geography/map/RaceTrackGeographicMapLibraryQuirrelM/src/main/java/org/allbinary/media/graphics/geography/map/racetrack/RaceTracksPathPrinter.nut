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

::RaceTracksPathPrinter <- class(::JObject) {
    static jclassname = "RaceTracksPathPrinter";
    static jpackage = "org.allbinary.media.graphics.geography.map.racetrack";
    static jinterfaces = " ";

    function initFields_RaceTracksPathPrinter() {
    }

    function jinit_RaceTracksPathPrinter_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_RaceTracksPathPrinter();
        return this;
    }
    

    function printPath_1(list) {
        local size = list.size_0();
        for (local index = 0; (index < size); index++) {
            local anyType = list.get_1(index);
            ::PreLogUtil.put_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("pathList.add(cellPositionFactory.getInstance").append_1(::jcall(anyType, "toString_0")).append_1(");"), "toString_0"), this, "printPath");
        }
    }
    

    function printPaths_1(list) {
        local size = list.size_0();
        for (local index = 0; (index < size); index++) {
            ::System.staticGet_out().println_1(::jcall(::StringMaker().jinit_StringMaker_0().append_1(" Path ").appendint_1(index).append_1(::CommonLabels.getInstance_0().COLON_SEP), "toString_0"));
            this.printPath_1(list.get_1(index));
        }
    }
}


