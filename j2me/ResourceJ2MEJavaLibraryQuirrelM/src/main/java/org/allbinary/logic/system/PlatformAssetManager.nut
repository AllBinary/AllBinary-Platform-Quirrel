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
// package org.allbinary.logic.system

::PlatformAssetManager <- class(::JObject) {
    static jclassname = "PlatformAssetManager";
    static jpackage = "org.allbinary.logic.system";
    static jinterfaces = " ";
    static jclinitstate = [0, "PlatformAssetManager"];

    function initFields_PlatformAssetManager() {
    }

    function jinit_PlatformAssetManager_0() {
        if (::PlatformAssetManager.jclinitstate[0] != 3) ::jclinit(::PlatformAssetManager);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PlatformAssetManager();
        return this;
    }
    function staticGet_instance() {
        if (::PlatformAssetManager.jclinitstate[0] != 3) {
            ::jclinit(::PlatformAssetManager);
            if (!("PlatformAssetManager.instance" in ::jstatic)) {
                ::jstatic["PlatformAssetManager.instance"] <- null;
                ::jstatic["PlatformAssetManager.instance"] <- ::PlatformAssetManager().jinit_PlatformAssetManager_0();
            }
        }
        return ::jstatic["PlatformAssetManager.instance"];
    }
    function staticSet_instance(value) {
        if (::PlatformAssetManager.jclinitstate[0] != 3) ::jclinit(::PlatformAssetManager);
        ::jstatic["PlatformAssetManager.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::PlatformAssetManager, ["instance"]);
    }
    

    function getInstance_0() {
        return ::PlatformAssetManager.staticGet_instance();
    }
    

    function getResourceAsStream_1(resource) {
        local resourceUtil = ::ResourceUtil.getInstance_0();
        local inputStream = ::jcall(resourceUtil, "getResourceAsStream_1", resource);
        return inputStream;
    }
}


