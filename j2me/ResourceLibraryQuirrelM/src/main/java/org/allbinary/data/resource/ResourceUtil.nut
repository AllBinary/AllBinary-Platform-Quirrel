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
// package org.allbinary.data.resource

//J2SE - J2ME
::ResourceUtil <- class(::JObject) {
    static jclassname = "ResourceUtil";
    static jpackage = "org.allbinary.data.resource";
    static jinterfaces = " ";
    static jclinitstate = [0, "ResourceUtil"];
    logUtil = null;

    function initFields_ResourceUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    function staticGet_classLoader() {
        if (::ResourceUtil.jclinitstate[0] != 3) {
            ::jclinit(::ResourceUtil);
            if (!("ResourceUtil.classLoader" in ::jstatic)) {
                ::jstatic["ResourceUtil.classLoader"] <- null;
                ::jstatic["ResourceUtil.classLoader"] <- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["ResourceUtil.classLoader"];
    }
    function staticSet_classLoader(value) {
        if (::ResourceUtil.jclinitstate[0] != 3) ::jclinit(::ResourceUtil);
        ::jstatic["ResourceUtil.classLoader"] <- value;
        return value;
    };
    function staticGet_instance() {
        if (::ResourceUtil.jclinitstate[0] != 3) {
            ::jclinit(::ResourceUtil);
            if (!("ResourceUtil.instance" in ::jstatic)) {
                ::jstatic["ResourceUtil.instance"] <- null;
                ::jstatic["ResourceUtil.instance"] <- ::ResourceUtil().jinit_ResourceUtil_0();
            }
        }
        return ::jstatic["ResourceUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::ResourceUtil.jclinitstate[0] != 3) ::jclinit(::ResourceUtil);
        ::jstatic["ResourceUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ResourceUtil, ["classLoader", "instance"]);
    }
    

    function getInstance_0() {
        return ::ResourceUtil.staticGet_instance();
    }
    

    function jinit_ResourceUtil_0() {
        if (::ResourceUtil.jclinitstate[0] != 3) ::jclinit(::ResourceUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ResourceUtil();
        return this;
    }
    

    function setLoadingPaths_2(path, ext) {
        this.logUtil.putF_3(::CommonStrings.getInstance_0().NOT_IMPLEMENTED, this, "setLoadingPaths");
    }
    

    function setClassLoader_1(classLoader) {
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("Resource Loader: ").append_1(::jcall(::jgetclass(classLoader), "getName_0")), "toString_0"), this, "setClassLoader");
        ::ResourceUtil.staticSet_classLoader(classLoader);
    }
    

    function getResourceAsStream_1(resource) {
        local inputStream = this.getResourceAsStreamAtStart_2(resource, 2);
        if ((inputStream == null)) {
            inputStream = this.getResourceAsStreamAtStart_2(resource, 1);
            if ((inputStream == null)) {
                throw ::Exception().jinit_Exception_1(::jcall(::StringMaker().jinit_StringMaker_0().append_1("Unable to obtain: ").append_1(resource), "toString_0"));
            }
        }
        return inputStream;
    }
    

    function getResourceAsStreamAtStart_2(resource, startIndex) {
        local commonSeps = ::CommonSeps.getInstance_0();
        local index = ::jcall(resource, "indexOf_1", commonSeps.COLON);
        local resourcePath = ::jcall(resource, "substring_1", ::jint(index + startIndex));
        local inputStream = ::ClassLoader.getClassResourceAsStream_2(::jgetclass(resource), resourcePath);
        if ((inputStream != null)) {
            return inputStream;
        }
        local classLoader = ::ResourceUtil.staticGet_classLoader();
        inputStream = ::jcall(classLoader, "getResourceAsStream_1", resourcePath);
        if ((inputStream != null)) {
            return inputStream;
        }
        inputStream = ::jcall(::Thread.currentThread_0().getContextClassLoader_0(), "getResourceAsStream_1", resourcePath);
        if ((inputStream != null)) {
            return inputStream;
        }
        return inputStream;
    }
    

    function addResource_2(resource, value) {
    }
}


