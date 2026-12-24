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
// package org.allbinary.logic.visual.transform

::TransformFactory <- class(::JObject) {
    static jclassname = "TransformFactory";
    static jpackage = "org.allbinary.logic.visual.transform";
    static jinterfaces = " ";
    static jclinitstate = [0, "TransformFactory"];
    logUtil = null;
    commonStrings = null;

    function initFields_TransformFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
    }
    function staticGet_instance() {
        if (::TransformFactory.jclinitstate[0] != 3) {
            ::jclinit(::TransformFactory);
            if (!("TransformFactory.instance" in ::jstatic)) {
                ::jstatic["TransformFactory.instance"] <- null;
                ::jstatic["TransformFactory.instance"] <- ::TransformFactory().jinit_TransformFactory_0();
            }
        }
        return ::jstatic["TransformFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::TransformFactory.jclinitstate[0] != 3) ::jclinit(::TransformFactory);
        ::jstatic["TransformFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::TransformFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::TransformFactory.staticGet_instance();
    }
    

    function jinit_TransformFactory_0() {
        if (::TransformFactory.jclinitstate[0] != 3) ::jclinit(::TransformFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TransformFactory();
        return this;
    }
    

    // jquirrel overload: AbeClientInformationInterface String TransformInfoInterface
    function getInstance_3_jo1(abeClientInformation, viewName, ownerTransformInfoInterface) {
        try {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORY)) {
                this.logUtil.putF_3(("Creating Transform: " + viewName), this, this.commonStrings.GET_INSTANCE);
            }
            local ownerTransformInfoHttpInterface = ownerTransformInfoInterface;
            local transformInfoEntity = ::TransformInfoEntityBuilder.getInstance_0();
            local transformInfoInterface = transformInfoEntity.get_3(viewName, ownerTransformInfoHttpInterface.getPropertiesHashMap_0(), ownerTransformInfoHttpInterface.getPageContext_0());
            if ((transformInfoInterface == null)) {
                throw ::Exception().jinit_Exception_1(("No Such View In DB: " + viewName));
            }
            transformInfoInterface.setChild_0();
            local anyType = ::TransformInfoObjectFactory.getInstance_0().getInstance_2(abeClientInformation, transformInfoInterface);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORY)) {
                this.logUtil.putF_3(("Created Transform: " + viewName), this, this.commonStrings.GET_INSTANCE);
            }
            return anyType;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORYERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.GET_INSTANCE, e);
            }
            throw e;
            } else {
                throw jcaught0;
            }
        }
    }
    

    // jquirrel overload: AbeClientInformationInterface HashMap PageContext
    function getInstance_3_jo2(abeClientInformation, propertiesHashMap, pageContext) {
        try {
            local transformInfoData = ::TransformInfoData.getInstance_0();
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORY)) {
                this.logUtil.putF_3(("Creating Transform: " + ::jstr(propertiesHashMap.get_1(transformInfoData.NAME))), this, this.commonStrings.GET_INSTANCE);
            }
            local transformInfoEntity = ::TransformInfoEntityBuilder.getInstance_0();
            local transformInfoInterface = transformInfoEntity.get_3(propertiesHashMap.get_1(transformInfoData.NAME), propertiesHashMap, pageContext);
            if ((transformInfoInterface != null)) {
                transformInfoInterface.override_1(propertiesHashMap);
            } else {
                transformInfoInterface = ::TransformInfoHttpFactory.getInstance_2(propertiesHashMap, pageContext);
            }
            local anyType = ::TransformInfoObjectFactory.getInstance_0().getInstance_2(abeClientInformation, transformInfoInterface);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORY)) {
                this.logUtil.putF_3(("Created Transform: " + ::jstr(propertiesHashMap.get_1(transformInfoData.NAME))), this, this.commonStrings.GET_INSTANCE);
            }
            return anyType;
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORYERROR)) {
                local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                stringBuffer.append_1("Failed To Get Instance: ");
                stringBuffer.append_1(propertiesHashMap.get_1(::TransformInfoData.getInstance_0().NAME));
                stringBuffer.append_1("->TransformFactory");
                this.logUtil.put_4(::jcall(stringBuffer, "toString_0"), this, this.commonStrings.GET_INSTANCE, e);
            }
            throw e;
            } else {
                throw jcaught1;
            }
        }
    }

    // Quirrel: Java overloads of getInstance_3 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function getInstance_3(jarg0, jarg1, jarg2) {
        if (::jquirreloverload([jarg0, jarg1, jarg2], "AbeClientInformationInterface String TransformInfoInterface")) return this.getInstance_3_jo1(jarg0, jarg1, jarg2);
        return this.getInstance_3_jo2(jarg0, jarg1, jarg2);
    }
    

    function getInstance_2(abeClientInformation, transformInfoInterface) {
        try {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORY)) {
                this.logUtil.putF_3(("Creating Transform: " + ::jcall(transformInfoInterface, "getName_0")), this, "getInstance(TransformInfoInterface)");
            }
            local anyType = ::TransformInfoObjectFactory.getInstance_0().getInstance_2(abeClientInformation, transformInfoInterface);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORY)) {
                this.logUtil.putF_3(("Created Transform: " + ::jcall(transformInfoInterface, "getName_0")), this, "getInstance(TransformInfoInterface)");
            }
            return anyType;
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORYERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "getInstance(TransformInfoInterface)", e);
            }
            throw e;
            } else {
                throw jcaught2;
            }
        }
    }
}


