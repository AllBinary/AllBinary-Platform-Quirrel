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

::WeblisketFinder <- class(::JObject) {
    static jclassname = "WeblisketFinder";
    static jpackage = "org.allbinary.business.init";
    static jinterfaces = " ";
    static jclinitstate = [0, "WeblisketFinder"];
    logUtil = null;
    commonStrings = null;
    subDirectory = null;

    function initFields_WeblisketFinder() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.subDirectory = ::SubDirectory.getInstance_0();
    }
    function staticGet_instance() {
        if (::WeblisketFinder.jclinitstate[0] != 3) {
            ::jclinit(::WeblisketFinder);
            if (!("WeblisketFinder.instance" in ::jstatic)) {
                ::jstatic["WeblisketFinder.instance"] <- null;
                ::jstatic["WeblisketFinder.instance"] <- ::WeblisketFinder().jinit_WeblisketFinder_0();
            }
        }
        return ::jstatic["WeblisketFinder.instance"];
    }
    function staticSet_instance(value) {
        if (::WeblisketFinder.jclinitstate[0] != 3) ::jclinit(::WeblisketFinder);
        ::jstatic["WeblisketFinder.instance"] <- value;
        return value;
    };
    function staticGet_KEY() {
        if (!("WeblisketFinder.KEY" in ::jstatic)) ::jstatic["WeblisketFinder.KEY"] <- "installerdata.dat";
        return ::jstatic["WeblisketFinder.KEY"];
    }
    function staticSet_KEY(value) {
        if (::WeblisketFinder.jclinitstate[0] != 3) ::jclinit(::WeblisketFinder);
        ::jstatic["WeblisketFinder.KEY"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::WeblisketFinder, ["instance", "KEY"]);
    }
    

    function getInstance_0() {
        return ::WeblisketFinder.staticGet_instance();
    }
    

    function jinit_WeblisketFinder_0() {
        if (::WeblisketFinder.jclinitstate[0] != 3) ::jclinit(::WeblisketFinder);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_WeblisketFinder();
        return this;
    }
    

    function findAll_1(path) {
        try {
            this.logUtil.putF_3(this.commonStrings.START, this, "findAll");
            return this.subDirectory.search_2(::WeblisketFinder.staticGet_KEY(), ::AbFile.createAbFile_1(path));
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "findAll", e);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().PRELOADERERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "findAll", e);
            }
            return null;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function getInstallationPath_1(file) {
        try {
            local filePath = file.getPath_0();
            local end = ::jcall(filePath, "indexOf_1", ::WeblisketFinder.staticGet_KEY());
            if ((end < 0)) {
                return null;
            }
            return ::jcall(filePath, "substring_2", 0, end);
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().PRELOADERERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "getInstallationPath", e);
            }
            return null;
            } else {
                throw jcaught1;
            }
        }
    }
    

    function main_1(args) {
        if (::WeblisketFinder.jclinitstate[0] != 3) ::jclinit(::WeblisketFinder);
        local stringUtil = ::StringUtil.getInstance_0();
        local vector = ::WeblisketFinder.getInstance_0().findAll_1(stringUtil.EMPTY_STRING);
        ::System.staticGet_out().println_1(vector.size_0());
    }
}


