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

::AcceptableResponseUtil <- class(::JObject) {
    static jclassname = "AcceptableResponseUtil";
    static jpackage = "org.allbinary.logic.communication.http";
    static jinterfaces = " ";
    static jclinitstate = [0, "AcceptableResponseUtil"];
    candidateVector = null;
    tagNameVector = null;

    function initFields_AcceptableResponseUtil() {
        this.candidateVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.tagNameVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }

    function jinit_AcceptableResponseUtil_0() {
        if (::AcceptableResponseUtil.jclinitstate[0] != 3) ::jclinit(::AcceptableResponseUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AcceptableResponseUtil();
        return this;
    }
    function staticGet_instance() {
        if (::AcceptableResponseUtil.jclinitstate[0] != 3) {
            ::jclinit(::AcceptableResponseUtil);
            if (!("AcceptableResponseUtil.instance" in ::jstatic)) {
                ::jstatic["AcceptableResponseUtil.instance"] <- null;
                ::jstatic["AcceptableResponseUtil.instance"] <- ::AcceptableResponseUtil().jinit_AcceptableResponseUtil_0();
            }
        }
        return ::jstatic["AcceptableResponseUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::AcceptableResponseUtil.jclinitstate[0] != 3) ::jclinit(::AcceptableResponseUtil);
        ::jstatic["AcceptableResponseUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AcceptableResponseUtil, ["instance"]);
        {
        ::jcall(::TsUtil.getInstance_0(), "hashCode_1", ::AcceptableResponseFactory.getInstance_0().HTML);
        }
    }
    

    function getInstance_0() {
        return ::AcceptableResponseUtil.staticGet_instance();
    }
    
    

    function get_1(index) {
        return this.candidateVector.get_1(index);
    }
    

    function getTagName_1(index) {
        return this.tagNameVector.get_1(index);
    }
    

    function size_0() {
        return this.candidateVector.size_0();
    }
}


