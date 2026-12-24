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
// package org.allbinary.business.init

::InitInfo <- class(::JObject) {
    static jclassname = "InitInfo";
    static jpackage = "org.allbinary.business.init";
    static jinterfaces = " ";
    static jclinitstate = [0, "InitInfo"];
    TESTING = null;
    MAINPATH = null;
    TESTHTMLPATH = null;
    testing = null;
    mainPath = null;
    testHtmlPath = null;
    hasRead = false;

    function initFields_InitInfo() {
        this.TESTING = "TESTING";
        this.MAINPATH = "MAINPATH";
        this.TESTHTMLPATH = "TESTHTMLPATH";
        this.testing = null;
        this.mainPath = null;
        this.testHtmlPath = null;
        this.hasRead = false;
    }
    function staticGet_instance() {
        if (::InitInfo.jclinitstate[0] != 3) {
            ::jclinit(::InitInfo);
            if (!("InitInfo.instance" in ::jstatic)) {
                ::jstatic["InitInfo.instance"] <- null;
                ::jstatic["InitInfo.instance"] <- ::InitInfo().jinit_InitInfo_0();
            }
        }
        return ::jstatic["InitInfo.instance"];
    }
    function staticSet_instance(value) {
        if (::InitInfo.jclinitstate[0] != 3) ::jclinit(::InitInfo);
        ::jstatic["InitInfo.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::InitInfo, ["instance"]);
    }
    

    function getInstance_0() {
        return ::InitInfo.staticGet_instance();
    }
    

    function jinit_InitInfo_0() {
        if (::InitInfo.jclinitstate[0] != 3) ::jclinit(::InitInfo);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InitInfo();
        return this;
    }
    

    function set_0() {
        try {
            local initInfoEntity = ::InitInfoEntity().jinit_InitInfoEntity_0();
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().PRELOADER)) {
                ::PreLogUtil.put_3("created entity", "InitInfo", "set()");
            }
            if (!initInfoEntity.is_0()) {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().PRELOADER)) {
                    ::PreLogUtil.put_3("adding", "InitInfo", "set()");
                }
                initInfoEntity.add_0();
            } else {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().PRELOADER)) {
                    ::PreLogUtil.put_3("update", "InitInfo", "set()");
                }
                initInfoEntity.update_0();
            }
            this.hasRead = false;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().PRELOADERERROR)) {
                ::PreLogUtil.putOE_4("error", "InitInfo", "set()", e);
            }
            } else {
                throw jcaught0;
            }
        }
    }
    

    function set_1(hashMap) {
        try {
            this.testing = hashMap.get_1(this.TESTING);
            this.mainPath = ::AbPath().jinit_AbPath_2(hashMap.get_1(this.MAINPATH), ::StringUtil.getInstance_0().EMPTY_STRING);
            this.testHtmlPath = ::AbPath().jinit_AbPath_2(hashMap.get_1(this.TESTHTMLPATH), ::StringUtil.getInstance_0().EMPTY_STRING);
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().PRELOADERERROR)) {
                ::PreLogUtil.putOE_4("error", "InitInfo", "set()", e);
            }
            } else {
                throw jcaught1;
            }
        }
    }
    

    function get_0() {
        try {
            this.testing = null;
            this.mainPath = null;
            this.testHtmlPath = null;
            local initInfoEntity = ::InitInfoEntity().jinit_InitInfoEntity_0();
            initInfoEntity.get_0();
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().PRELOADERERROR)) {
                ::PreLogUtil.putOE_4("error", "InitInfo", "set()", e);
            }
            return;
            } else {
                throw jcaught2;
            }
        }
    }
    

    function setHasRead_1(value) {
        this.hasRead = value;
    }
    

    function updateIfNeeded_0() {
        try {
            if (!this.hasRead) {
                this.hasRead = true;
                this.get_0();
            }
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "Exception")) {
                local e = jcaught3;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().PRELOADERERROR)) {
                ::PreLogUtil.putOE_4("error", "InitInfo", "updateIfNeeded()", e);
            }
            return;
            } else {
                throw jcaught3;
            }
        }
    }
    

    function isTesting_0() {
        try {
            this.updateIfNeeded_0();
            return ::BooleanUtil.getInstance_0().getFromString_1(this.testing);
        } catch (jcaught4v) {
            local jcaught4 = ::jcatch(jcaught4v);
            if (::jinstanceof(jcaught4, "Exception")) {
                local e = jcaught4;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().PRELOADERERROR)) {
                ::PreLogUtil.putOE_4("error", "InitInfo", "updateIfNeeded()", e);
            }
            return false;
            } else {
                throw jcaught4;
            }
        }
    }
    

    function getTesting_0() {
        this.updateIfNeeded_0();
        return this.testing;
    }
    

    function getTestHtmlPath_0() {
        this.updateIfNeeded_0();
        if ((this.testHtmlPath != null)) {
            return ::jcall(this.testHtmlPath, "toString_0");
        } else {
            return null;
        }
    }
    

    function getMainPath_0() {
        this.updateIfNeeded_0();
        if ((this.mainPath != null)) {
            return ::jcall(this.mainPath, "toString_0");
        } else {
            return null;
        }
    }
    

    function setTesting_1(value) {
        this.testing = value;
    }
    

    function setTestHtmlPath_1(value) {
        this.testHtmlPath = value;
    }
    

    function setMainPath_1(value) {
        this.mainPath = value;
    }
    

    function isMainPathValid_1(abPath) {
        return true;
    }
    

    function isTestHtmlPathValid_1(abPath) {
        return true;
    }
    

    function isTestingValid_1(testing) {
        return ::BooleanUtil.getInstance_0().isStringBoolean_1(testing);
    }
    

    function toHashMap_0() {
        local hashMap = ::StdUtil.getInstance_0().createHashMap_0();
        hashMap.put_2(this.TESTING, this.getTesting_0());
        hashMap.put_2(this.MAINPATH, this.getMainPath_0());
        hashMap.put_2(this.TESTHTMLPATH, this.getTestHtmlPath_0());
        return hashMap;
    }
}


