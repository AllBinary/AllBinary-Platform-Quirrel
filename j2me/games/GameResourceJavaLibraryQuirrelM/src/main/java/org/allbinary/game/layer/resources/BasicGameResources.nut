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
// package org.allbinary.game.layer.resources

::BasicGameResources <- class(::JObject) {
    static jclassname = "BasicGameResources";
    static jpackage = "org.allbinary.game.layer.resources";
    static jinterfaces = " ";
    static jclinitstate = [0, "BasicGameResources"];
    logUtil = null;
    RESOURCE = null;
    RESOURCE_DESTROY = null;

    function initFields_BasicGameResources() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.RESOURCE = ::StringUtil.getInstance_0().EMPTY_STRING;
        this.RESOURCE_DESTROY = ::StringUtil.getInstance_0().EMPTY_STRING;
    }
    function staticGet_stringBuffer() {
        if (::BasicGameResources.jclinitstate[0] != 3) {
            ::jclinit(::BasicGameResources);
            if (!("BasicGameResources.stringBuffer" in ::jstatic)) {
                ::jstatic["BasicGameResources.stringBuffer"] <- null;
                ::jstatic["BasicGameResources.stringBuffer"] <- ::StringMaker().jinit_StringMaker_0();
            }
        }
        return ::jstatic["BasicGameResources.stringBuffer"];
    }
    function staticSet_stringBuffer(value) {
        if (::BasicGameResources.jclinitstate[0] != 3) ::jclinit(::BasicGameResources);
        ::jstatic["BasicGameResources.stringBuffer"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::BasicGameResources, ["stringBuffer"]);
    }
    

    function jinit_BasicGameResources_0() {
        if (::BasicGameResources.jclinitstate[0] != 3) ::jclinit(::BasicGameResources);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicGameResources();
        return this;
    }
    

    function init_2(ROOT, SIZE) {
        try {
            local scale = ::jcall(::GameConfigurationCentral.getInstance_0().SCALE.getValue_0(), "intValue_0");
            if (((scale > 1) && (::jint(scale - 1) < SIZE.len()))) {
                this.append_2(ROOT, SIZE[::jint(scale - 1)]);
            } else {
                throw ::Exception().jinit_Exception_1(::jcall(::StringMaker().jinit_StringMaker_0().append_1("Invalid Value: ").appendint_1(scale), "toString_0"));
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.put_4(commonStrings.EXCEPTION, this, commonStrings.INIT, e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function append_2(ROOT, sizeString) {
        local DESTROY = "_destroy";
        local string = this.getString_0();
        ::BasicGameResources.staticGet_stringBuffer().delete_2(0, ::jcall(::BasicGameResources.staticGet_stringBuffer(), "length_0"));
        ::BasicGameResources.staticGet_stringBuffer().append_1(ROOT);
        ::BasicGameResources.staticGet_stringBuffer().append_1(string);
        ::BasicGameResources.staticGet_stringBuffer().append_1(sizeString);
        this.RESOURCE = ::jcall(::BasicGameResources.staticGet_stringBuffer(), "toString_0");
        ::BasicGameResources.staticGet_stringBuffer().delete_2(0, ::jcall(::BasicGameResources.staticGet_stringBuffer(), "length_0"));
        ::BasicGameResources.staticGet_stringBuffer().append_1(ROOT);
        ::BasicGameResources.staticGet_stringBuffer().append_1(DESTROY);
        ::BasicGameResources.staticGet_stringBuffer().append_1(string);
        ::BasicGameResources.staticGet_stringBuffer().append_1(sizeString);
        this.RESOURCE_DESTROY = ::jcall(::BasicGameResources.staticGet_stringBuffer(), "toString_0");
    }
    

    function getString_0() {
        return ::jcall(::GameGraphicsResourceUtil.getInstance_0(), "getName_0");
    }
}


