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

//J2SE - PC
::ResourceUtil <- class(::JObject) {
    static jclassname = "ResourceUtil";
    static jpackage = "org.allbinary.data.resource";
    static jinterfaces = " ";
    static jclinitstate = [0, "ResourceUtil"];
    logUtil = null;
    path = null;
    ext = null;

    function initFields_ResourceUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.path = ::StringUtil.getInstance_0().EMPTY_STRING;
        this.ext = ::StringUtil.getInstance_0().EMPTY_STRING;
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
        this.path = path;
        this.ext = ext;
    }
    

    function setClassLoader_1(classLoader) {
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
        local inputStream = ::FileInputStream().jinit_FileInputStream_1(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.path).append_1(resource).append_1(this.ext), "toString_0"));
        if ((inputStream != null)) {
            local byteArray = ::jnewarray(inputStream.available_0(), 0);
            ::StreamUtil.getInstance_0().getByteArray_3(inputStream, ::ByteArrayOutputStream().jinit_ByteArrayOutputStream_0(), byteArray);
            return ::ByteArrayInputStream().jinit_ByteArrayInputStream_1(byteArray);
        }
        return inputStream;
    }
    

    function addResource_2(resource, value) {
    }
}


