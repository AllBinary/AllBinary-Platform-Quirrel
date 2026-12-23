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
// package org.allbinary.media.audio

::PlayerQueue <- class(::JObject) {
    static jclassname = "PlayerQueue";
    static jpackage = "org.allbinary.media.audio";
    static jinterfaces = " ";
    commonStrings = null;
    list = null;
    max = 0;

    function initFields_PlayerQueue() {
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.list = ::BasicArrayListD().jinit_BasicArrayListD_0();
        ;
    }
    function staticGet_TOTAL() {
        if (!("PlayerQueue.TOTAL" in ::jstatic)) {
            ::jstatic["PlayerQueue.TOTAL"] <- null;
            ::jstatic["PlayerQueue.TOTAL"] <- "Sounds In Queue: ";
        }
        return ::jstatic["PlayerQueue.TOTAL"];
    }
    function staticSet_TOTAL(value) {
        ::jstatic["PlayerQueue.TOTAL"] <- value;
        return value;
    };
    

    function jinit_PlayerQueue_1(max) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PlayerQueue();
        this.max = max;
        return this;
    }
    

    function add_1(sound) {
        try {
            if (!::jcall(this.list, "contains_1", sound)) {
                this.list.add_1(sound);
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            ::PreLogUtil.put_3(this.commonStrings.EXCEPTION, this, this.commonStrings.ADD);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function process_0() {
        local sound = ::NoSound.getInstance_0();
        try {
            local played = false;
            if ((this.list.size_0() > 0)) {
                sound = this.list.removeAt_1(0);
                if ((sound != null)) {
                    sound.getPlayerP_0().start_0();
                }
                while ((this.list.size_0() > this.max)) {
                    this.list.removeAt_1(0);
                }
                played = true;
            }
            return played;
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            local resource = ::StringUtil.getInstance_0().EMPTY_STRING;
            if ((sound != null)) {
                resource = ::jcall(sound, "getResource_0");
            }
            ::PreLogUtil.put_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.commonStrings.EXCEPTION_LABEL).append_1(resource), "toString_0"), this, this.commonStrings.PROCESS);
            return false;
            } else {
                throw jcaught1;
            }
        }
    }
    

    function clear_0() {
        this.list.clear_0();
    }
    

    function toString_0() {
        return ::jcall(::StringMaker().jinit_StringMaker_0().append_1(::PlayerQueue.staticGet_TOTAL()).appendint_1(this.list.size_0()), "toString_0");
    }
}


