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
// package org.allbinary.logic.communication.http

::AcceptableResponseGenerator <- class(::JObject) {
    static jclassname = "AcceptableResponseGenerator";
    static jpackage = "org.allbinary.logic.communication.http";
    static jinterfaces = " ";
    static jclinitstate = [0, "AcceptableResponseGenerator"];
    logUtil = null;

    function initFields_AcceptableResponseGenerator() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    function staticGet_instance() {
        if (::AcceptableResponseGenerator.jclinitstate[0] != 3) {
            ::jclinit(::AcceptableResponseGenerator);
            if (!("AcceptableResponseGenerator.instance" in ::jstatic)) {
                ::jstatic["AcceptableResponseGenerator.instance"] <- null;
                ::jstatic["AcceptableResponseGenerator.instance"] <- ::AcceptableResponseGenerator().jinit_AcceptableResponseGenerator_0();
            }
        }
        return ::jstatic["AcceptableResponseGenerator.instance"];
    }
    function staticSet_instance(value) {
        if (::AcceptableResponseGenerator.jclinitstate[0] != 3) ::jclinit(::AcceptableResponseGenerator);
        ::jstatic["AcceptableResponseGenerator.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AcceptableResponseGenerator, ["instance"]);
    }
    

    function getInstance_0() {
        return ::AcceptableResponseGenerator.staticGet_instance();
    }
    

    function jinit_AcceptableResponseGenerator_0() {
        if (::AcceptableResponseGenerator.jclinitstate[0] != 3) ::jclinit(::AcceptableResponseGenerator);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AcceptableResponseGenerator();
        return this;
    }
    

    function get_1(httpServletRequest) {
        local commonStrings = ::CommonStrings.getInstance_0();
        try {
            local acceptableResponseUtil = ::AcceptableResponseUtil.getInstance_0();
            local acceptable = httpServletRequest.getHeader_1("accept");
            local result = acceptableResponseUtil.getTagName_1(0);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().HTTP)) {
                this.logUtil.putF_3(("Request Type: " + acceptable), this, commonStrings.GET);
            }
            if ((acceptable != null)) {
                local size = acceptableResponseUtil.size_0();
                for (local index = 0; (index < size); index++) {
                    if ((::jcall(acceptable, "compareTo_1", acceptableResponseUtil.get_1(index)) == 0)) {
                        result = acceptableResponseUtil.getTagName_1(index);
                    }
                }
            }
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().HTTP)) {
                this.logUtil.putF_3(("Response Type: " + result), this, commonStrings.GET);
            }
            return result;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().HTTPERROR)) {
                this.logUtil.put_4(commonStrings.EXCEPTION, this, commonStrings.GET, e);
            }
            throw e;
            } else {
                throw jcaught0;
            }
        }
    }
}


