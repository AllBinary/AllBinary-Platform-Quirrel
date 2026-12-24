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

//Android
::ResourceUtil <- class(::JObject) {
    static jclassname = "ResourceUtil";
    static jpackage = "org.allbinary.data.resource";
    static jinterfaces = " ";
    static jclinitstate = [0, "ResourceUtil"];
    logUtil = null;
    context = null;
    resources = null;
    hashMap = null;

    function initFields_ResourceUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.context = ::NullUtil.getInstance_0().NULL_OBJECT;
        this.resources = ::NullUtil.getInstance_0().NULL_OBJECT;
        this.hashMap = ::StdUtil.getInstance_0().createHashtable_0();
    }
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
        ::jstaticfields(::ResourceUtil, ["instance"]);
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
    

    function getContext_0() {
        return this.context;
    }
    

    function setContextFromActivity_1(activity) {
        this.context = activity;
    }
    

    function setContext_1(aContext) {
        this.context = aContext;
    }
    

    function getResourceId_1(resource) {
        local value = this.hashMap.get_1(resource);
        if ((::DebugFactory.getInstance_0() != ::NoDebug.getInstance_0())) {
            ::PreLogUtil.put_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(resource).append_1(::CommonSeps.getInstance_0().COLON).append_1(::jcall(value, "toString_0")), "toString_0"), this, "getResourceId");
        }
        return value;
    }
    

    function addResource_2(resource, value) {
        if ((::DebugFactory.getInstance_0() != ::NoDebug.getInstance_0())) {
            ::PreLogUtil.put_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(resource).append_1(::CommonSeps.getInstance_0().COLON).append_1(::jcall(value, "toString_0")), "toString_0"), this, "addResource");
            if (this.containsDuplicate_2(resource, value)) {
                ::ForcedLogUtil.log_2(::jcall(::StringMaker().jinit_StringMaker_0().append_1("Found Duplicate Resource: ").append_1(resource), "toString_0"), this);
            }
        }
        this.hashMap.put_2(resource, value);
    }
    

    function containsDuplicate_2(resource, value) {
        local objectArray = ::HashtableUtil.getInstance_0().getKeysAsArray_1(this.hashMap);
        for (local index = objectArray.len(); ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
            local integer = this.hashMap.get_1(objectArray[index]);
            if ((resource != objectArray[index])) {
                if ((value != integer)) {
                    if ((::jcall(value, "intValue_0") == ::jcall(integer, "intValue_0"))) {
                        return true;
                    }
                }
            }
        }
        return false;
    }
    

    function setResources_1(resources) {
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("Resource Loader: ").append_1(::jcall(::jgetclass(resources), "getName_0")), "toString_0"), this, "setResources");
        this.resources = resources;
    }
    

    function getResourceAsStream_1(resource) {
        local integer = this.hashMap.get_1(resource);
        local id = ::jcall(integer, "intValue_0");
        local resources = (this.resources);
        local inputStream = resources.openRawResource_1(id);
        if ((inputStream != null)) {
            return inputStream;
        }
        return inputStream;
    }
}


