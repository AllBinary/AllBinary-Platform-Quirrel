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
// package org.allbinary.logic.io

::CloudStreamUtil <- class(::JObject) {
    static jclassname = "CloudStreamUtil";
    static jpackage = "org.allbinary.logic.io";
    static jinterfaces = " ";
    static jclinitstate = [0, "CloudStreamUtil"];
    logUtil = null;

    function initFields_CloudStreamUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
    }

    function jinit_CloudStreamUtil_0() {
        if (::CloudStreamUtil.jclinitstate[0] != 3) ::jclinit(::CloudStreamUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CloudStreamUtil();
        return this;
    }
    function staticGet_instance() {
        if (::CloudStreamUtil.jclinitstate[0] != 3) {
            ::jclinit(::CloudStreamUtil);
            if (!("CloudStreamUtil.instance" in ::jstatic)) {
                ::jstatic["CloudStreamUtil.instance"] <- null;
                ::jstatic["CloudStreamUtil.instance"] <- ::CloudStreamUtil().jinit_CloudStreamUtil_0();
            }
        }
        return ::jstatic["CloudStreamUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::CloudStreamUtil.jclinitstate[0] != 3) ::jclinit(::CloudStreamUtil);
        ::jstatic["CloudStreamUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::CloudStreamUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::CloudStreamUtil.staticGet_instance();
    }
    

    function getFile_1(file) {
        local inputStream = ::AbFileInputStream.createFromAbFile_1(file);
        local available = inputStream.available_0();
        if ((available > 0)) {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                this.logUtil.putF_3(("Cloud File Bytes: " + ::jstr(available)), this, "processRequest()");
            }
        }
        return inputStream;
    }
    

    function getFileAnyWhere_1(file) {
        local inputStream = ::AbFileLocalInputStream().jinit_AbFileLocalInputStream_1(file);
        local available = inputStream.available_0();
        if ((available > 0)) {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                this.logUtil.putF_3(("Local File Bytes: " + ::jstr(available)), this, "processRequest()");
            }
        } else {
            inputStream = ::AbFileInputStream.createFromAbFile_1(file);
            available = inputStream.available_0();
            if ((available > 0)) {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEWERROR)) {
                    this.logUtil.putF_3(("Cloud File Bytes: " + ::jstr(available)), this, "processRequest()");
                }
            }
        }
        return inputStream;
    }
    

    function getFileLocal_1(file) {
        local inputStream = ::AbFileLocalInputStream().jinit_AbFileLocalInputStream_1(file);
        local available = inputStream.available_0();
        if ((available > 0)) {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                this.logUtil.putF_3(("Local File Bytes: " + ::jstr(available)), this, "processRequest()");
            }
        }
        return inputStream;
    }
}


