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
// package org.allbinary.logic.system.loader

::AbeFactory <- class(::JObject) {
    static jclassname = "AbeFactory";
    static jpackage = "org.allbinary.logic.system.loader";
    static jinterfaces = " ";
    static jclinitstate = [0, "AbeFactory"];
    logUtil = null;
    useCustomLoader = false;

    function initFields_AbeFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.useCustomLoader = false;
    }
    function staticGet_instance() {
        if (::AbeFactory.jclinitstate[0] != 3) {
            ::jclinit(::AbeFactory);
            if (!("AbeFactory.instance" in ::jstatic)) {
                ::jstatic["AbeFactory.instance"] <- null;
                ::jstatic["AbeFactory.instance"] <- ::AbeFactory().jinit_AbeFactory_0();
            }
        }
        return ::jstatic["AbeFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::AbeFactory.jclinitstate[0] != 3) ::jclinit(::AbeFactory);
        ::jstatic["AbeFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AbeFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::AbeFactory.staticGet_instance();
    }
    

    function jinit_AbeFactory_0() {
        if (::AbeFactory.jclinitstate[0] != 3) ::jclinit(::AbeFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AbeFactory();
        return this;
    }
    

    function getInstance_2(abeClientInformation, className) {
        try {
            return ::jcall(this.getClass_2(abeClientInformation, className), "newInstance_0");
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "LicensingException")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().LOADERERROR)) {
                this.logUtil.put_4(("Failure for: " + className), this, "getInstance(classname)", e);
            }
            throw e;
            } else if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().LOADERERROR)) {
                this.logUtil.put_4(("Failure for: " + className), this, "getInstance(classname)", e);
            }
            return null;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function getInstance_4(abeClientInformation, className, classes, params) {
        local constructor_ = null;
        try {
            local parent = ::WebappClassLoaderInfo.getLoader_0();
            if (this.useCustomLoader) {
                local loader = ::AbeClassLoader().jinit_AbeClassLoader_2(parent, ::AbKeys.getInstance_0().getKey_2(abeClientInformation, className));
                local myClass = loader.loadClass_1(className);
                constructor_ = myClass.getConstructor_1(classes);
                return ::jcall(constructor_, "newInstance_1", params);
            } else {
                local myClass = parent.loadClass_1(className);
                constructor_ = myClass.getConstructor_1(classes);
                return ::jcall(constructor_, "newInstance_1", params);
            }
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "LicensingException")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().LOADERERROR)) {
                local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                stringBuffer.append_1("Failure for: ");
                stringBuffer.append_1(className);
                stringBuffer.append_1(::CommonSeps.getInstance_0().SPACE);
                stringBuffer.append_1(::ConstructorUtil.view_2(constructor_, ::CommonSeps.getInstance_0().NEW_LINE));
                this.logUtil.put_4(::jcall(stringBuffer, "toString_0"), this, "getInstance(className,params)", e);
            }
            throw e;
            } else if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().LOADERERROR)) {
                local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                stringBuffer.append_1("Failure for: ");
                stringBuffer.append_1(className);
                stringBuffer.append_1(::CommonSeps.getInstance_0().SPACE);
                stringBuffer.append_1(::ConstructorUtil.view_2(constructor_, ::CommonSeps.getInstance_0().NEW_LINE));
                this.logUtil.put_4(::jcall(stringBuffer, "toString_0"), this, "getInstance(className,params)", e);
            }
            return null;
            } else {
                throw jcaught1;
            }
        }
    }
    

    function getClass_2(abeClientInformation, className) {
        try {
            local parent = ::WebappClassLoaderInfo.getLoader_0();
            if (this.useCustomLoader) {
                local loader = ::AbeClassLoader().jinit_AbeClassLoader_2(parent, ::AbKeys.getInstance_0().getKey_2(abeClientInformation, className));
                local c = loader.loadClass_1(className);
                return c;
            } else {
                local c = parent.loadClass_1(className);
                return c;
            }
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "LicensingException")) {
                local e = jcaught2;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().LOADERERROR)) {
                this.logUtil.put_4(("Failure for: " + className), this, "getClass(className)", e);
            }
            throw e;
            } else if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().LOADERERROR)) {
                this.logUtil.put_4(("Failure for: " + className), this, "getClass(className)", e);
            }
            return null;
            } else {
                throw jcaught2;
            }
        }
    }
}


