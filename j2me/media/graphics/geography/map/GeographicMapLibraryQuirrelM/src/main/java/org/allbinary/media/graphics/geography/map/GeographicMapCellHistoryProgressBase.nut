/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.media.graphics.geography.map

::GeographicMapCellHistoryProgressBase <- class(::JObject) {
    static jclassname = "GeographicMapCellHistoryProgressBase";
    static jpackage = "org.allbinary.media.graphics.geography.map";
    static jinterfaces = " ";
    static jclinitstate = [0, "GeographicMapCellHistoryProgressBase"];

    function initFields_GeographicMapCellHistoryProgressBase() {
    }
    function staticGet_instance() {
        if (::GeographicMapCellHistoryProgressBase.jclinitstate[0] != 3) {
            ::jclinit(::GeographicMapCellHistoryProgressBase);
            if (!("GeographicMapCellHistoryProgressBase.instance" in ::jstatic)) {
                ::jstatic["GeographicMapCellHistoryProgressBase.instance"] <- null;
                ::jstatic["GeographicMapCellHistoryProgressBase.instance"] <- ::GeographicMapCellHistoryProgressBase().jinit_GeographicMapCellHistoryProgressBase_0();
            }
        }
        return ::jstatic["GeographicMapCellHistoryProgressBase.instance"];
    }
    function staticSet_instance(value) {
        if (::GeographicMapCellHistoryProgressBase.jclinitstate[0] != 3) ::jclinit(::GeographicMapCellHistoryProgressBase);
        ::jstatic["GeographicMapCellHistoryProgressBase.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GeographicMapCellHistoryProgressBase, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GeographicMapCellHistoryProgressBase.staticGet_instance();
    }
    

    function jinit_GeographicMapCellHistoryProgressBase_0() {
        if (::GeographicMapCellHistoryProgressBase.jclinitstate[0] != 3) ::jclinit(::GeographicMapCellHistoryProgressBase);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GeographicMapCellHistoryProgressBase();
        return this;
    }
    

    function init_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function isAnyProgress_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
}


