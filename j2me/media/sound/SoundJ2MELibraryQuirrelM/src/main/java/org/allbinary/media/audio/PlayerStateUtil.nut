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
// package org.allbinary.media.audio

::PlayerStateUtil <- class(::JObject) {
    static jclassname = "PlayerStateUtil";
    static jpackage = "org.allbinary.media.audio";
    static jinterfaces = " ";
    static jclinitstate = [0, "PlayerStateUtil"];
    commonStrings = null;
    UNREALIZED = null;
    REALIZED = null;
    PREFETCHED = null;
    STARTED = null;
    CLOSED = null;

    function initFields_PlayerStateUtil() {
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.UNREALIZED = "UNREALIZED";
        this.REALIZED = "REALIZED";
        this.PREFETCHED = "PREFETCHED";
        this.STARTED = "STARTED";
        this.CLOSED = "CLOSED";
    }

    function jinit_PlayerStateUtil_0() {
        if (::PlayerStateUtil.jclinitstate[0] != 3) ::jclinit(::PlayerStateUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PlayerStateUtil();
        return this;
    }
    function staticGet_instance() {
        if (::PlayerStateUtil.jclinitstate[0] != 3) {
            ::jclinit(::PlayerStateUtil);
            if (!("PlayerStateUtil.instance" in ::jstatic)) {
                ::jstatic["PlayerStateUtil.instance"] <- null;
                ::jstatic["PlayerStateUtil.instance"] <- ::PlayerStateUtil().jinit_PlayerStateUtil_0();
            }
        }
        return ::jstatic["PlayerStateUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::PlayerStateUtil.jclinitstate[0] != 3) ::jclinit(::PlayerStateUtil);
        ::jstatic["PlayerStateUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::PlayerStateUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::PlayerStateUtil.staticGet_instance();
    }
    

    function convert_1(state) {
        if ((state == ::Player.staticGet_UNREALIZED())) {
            return this.UNREALIZED;
        } else if ((state == ::Player.staticGet_REALIZED())) {
            return this.REALIZED;
        } else if ((state == ::Player.staticGet_PREFETCHED())) {
            return this.PREFETCHED;
        } else if ((state == ::Player.staticGet_STARTED())) {
            return this.STARTED;
        } else if ((state == ::Player.staticGet_CLOSED())) {
            return this.CLOSED;
        }
        return this.commonStrings.UNKNOWN;
    }
}


