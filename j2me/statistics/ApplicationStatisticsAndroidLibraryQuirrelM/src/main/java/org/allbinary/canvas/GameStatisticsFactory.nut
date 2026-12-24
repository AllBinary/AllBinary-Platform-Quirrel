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

//ActualPlatform
::GameStatisticsFactory <- class(::AndroidGameStatistics) {
    static jclassname = "GameStatisticsFactory";
    static jpackage = "org.allbinary.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GameStatisticsFactory"];
    stringBuffer = null;

    function initFields_GameStatisticsFactory() {
        this.stringBuffer = ::StringMaker().jinit_StringMaker_0();
    }

    function jinit_GameStatisticsFactory_0() {
        if (::GameStatisticsFactory.jclinitstate[0] != 3) ::jclinit(::GameStatisticsFactory);
        ::AndroidGameStatistics.jinit_AndroidGameStatistics_0.call(this);
        this.initFields_GameStatisticsFactory();
        return this;
    }
    function staticGet_SINGLETON() {
        if (::GameStatisticsFactory.jclinitstate[0] != 3) {
            ::jclinit(::GameStatisticsFactory);
            if (!("GameStatisticsFactory.SINGLETON" in ::jstatic)) {
                ::jstatic["GameStatisticsFactory.SINGLETON"] <- null;
                ::jstatic["GameStatisticsFactory.SINGLETON"] <- ::GameStatisticsFactory().jinit_GameStatisticsFactory_0();
            }
        }
        return ::jstatic["GameStatisticsFactory.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::GameStatisticsFactory.jclinitstate[0] != 3) ::jclinit(::GameStatisticsFactory);
        ::jstatic["GameStatisticsFactory.SINGLETON"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GameStatisticsFactory, ["SINGLETON"]);
    }
    

    function getInstance_0() {
        return ::GameStatisticsFactory.staticGet_SINGLETON();
    }
    

    function add_1(string) {
        if ((::jcall(this.stringBuffer, "length_0") > 12000)) {
            this.stringBuffer.delete_2(0, ::jcall(this.stringBuffer, "length_0"));
            this.stringBuffer.append_1("Old Stats Cleared");
        }
        this.stringBuffer.append_1(string);
    }
    

    function toString_0() {
        return ::jcall(::StringMaker().jinit_StringMaker_0().append_1(::AndroidGameStatistics.toString_0.call(this)).append_1(::jcall(this.stringBuffer, "toString_0")), "toString_0");
    }
}


