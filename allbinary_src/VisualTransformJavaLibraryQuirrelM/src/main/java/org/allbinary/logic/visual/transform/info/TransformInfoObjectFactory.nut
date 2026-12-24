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
// package org.allbinary.logic.visual.transform.info

::TransformInfoObjectFactory <- class(::JObject) {
    static jclassname = "TransformInfoObjectFactory";
    static jpackage = "org.allbinary.logic.visual.transform.info";
    static jinterfaces = " ";
    static jclinitstate = [0, "TransformInfoObjectFactory"];
    logUtil = null;

    function initFields_TransformInfoObjectFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    function staticGet_instance() {
        if (::TransformInfoObjectFactory.jclinitstate[0] != 3) {
            ::jclinit(::TransformInfoObjectFactory);
            if (!("TransformInfoObjectFactory.instance" in ::jstatic)) {
                ::jstatic["TransformInfoObjectFactory.instance"] <- null;
                ::jstatic["TransformInfoObjectFactory.instance"] <- ::TransformInfoObjectFactory().jinit_TransformInfoObjectFactory_0();
            }
        }
        return ::jstatic["TransformInfoObjectFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::TransformInfoObjectFactory.jclinitstate[0] != 3) ::jclinit(::TransformInfoObjectFactory);
        ::jstatic["TransformInfoObjectFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::TransformInfoObjectFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::TransformInfoObjectFactory.staticGet_instance();
    }
    

    function jinit_TransformInfoObjectFactory_0() {
        if (::TransformInfoObjectFactory.jclinitstate[0] != 3) ::jclinit(::TransformInfoObjectFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TransformInfoObjectFactory();
        return this;
    }
    

    function getInstance_2(abeClientInformation, transformInfoInterface) {
        try {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORY)) {
                local commonStrings = ::CommonStrings.getInstance_0();
                this.logUtil.putF_3(("Creating View: " + ::jcall(transformInfoInterface, "getName_0")), this, commonStrings.GET_INSTANCE);
            }
            local params = ::jnewarray(1, null);
            local classes = ::jnewarray(1, null);
            classes[0] = "TransformInfoInterface";
            params[0] = transformInfoInterface;
            local anyType = ::AbeFactory.getInstance_0().getInstance_4(abeClientInformation, transformInfoInterface.getObjectFile_0(), classes, params);
            if ((anyType == null)) {
                if ((transformInfoInterface != null)) {
                    local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                    stringBuffer.append_1("\nNo Such View Name: ");
                    stringBuffer.append_1(::jcall(transformInfoInterface, "getName_0"));
                    stringBuffer.append_1("\nNo Such View Object: ");
                    stringBuffer.append_1(transformInfoInterface.getObjectFile_0());
                    throw ::Exception().jinit_Exception_1(::jcall(stringBuffer, "toString_0"));
                } else {
                    throw ::Exception().jinit_Exception_1("No Such View Object since transformInfo is null");
                }
            }
            return anyType;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "LicensingException")) {
                local e = jcaught0;
            local error_ = "Failed To Get Instance: ";
            if ((transformInfoInterface != null)) {
                error_ = (error_ + ::jcall(transformInfoInterface, "getName_0"));
            }
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORYERROR)) {
                local commonStrings = ::CommonStrings.getInstance_0();
                this.logUtil.put_4(error_, this, commonStrings.GET_INSTANCE, e);
            }
            throw e;
            } else if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local error_ = "Failed To Get Instance: ";
            if ((transformInfoInterface != null)) {
                error_ = (error_ + ::jcall(transformInfoInterface, "getName_0"));
            }
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORYERROR)) {
                local commonStrings = ::CommonStrings.getInstance_0();
                this.logUtil.put_4(error_, this, commonStrings.GET_INSTANCE, e);
            }
            throw e;
            } else {
                throw jcaught0;
            }
        }
    }
}


