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
// package org.allbinary.logic.visual.transform.info.objectConfig

::TransformInfoObjectConfigAndManipulatorFactory <- class(::TransformInfoObjectConfigAndManipulatorFactoryBase) {
    static jclassname = "TransformInfoObjectConfigAndManipulatorFactory";
    static jpackage = "org.allbinary.logic.visual.transform.info.objectConfig";
    static jinterfaces = " ";
    static jclinitstate = [0, "TransformInfoObjectConfigAndManipulatorFactory"];
    logUtil = null;

    function initFields_TransformInfoObjectConfigAndManipulatorFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    function staticGet_instance() {
        if (::TransformInfoObjectConfigAndManipulatorFactory.jclinitstate[0] != 3) {
            ::jclinit(::TransformInfoObjectConfigAndManipulatorFactory);
            if (!("TransformInfoObjectConfigAndManipulatorFactory.instance" in ::jstatic)) {
                ::jstatic["TransformInfoObjectConfigAndManipulatorFactory.instance"] <- null;
                ::jstatic["TransformInfoObjectConfigAndManipulatorFactory.instance"] <- ::TransformInfoObjectConfigAndManipulatorFactory().jinit_TransformInfoObjectConfigAndManipulatorFactory_0();
            }
        }
        return ::jstatic["TransformInfoObjectConfigAndManipulatorFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::TransformInfoObjectConfigAndManipulatorFactory.jclinitstate[0] != 3) ::jclinit(::TransformInfoObjectConfigAndManipulatorFactory);
        ::jstatic["TransformInfoObjectConfigAndManipulatorFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::TransformInfoObjectConfigAndManipulatorFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::TransformInfoObjectConfigAndManipulatorFactory.staticGet_instance();
    }
    

    function jinit_TransformInfoObjectConfigAndManipulatorFactory_0() {
        if (::TransformInfoObjectConfigAndManipulatorFactory.jclinitstate[0] != 3) ::jclinit(::TransformInfoObjectConfigAndManipulatorFactory);
        ::TransformInfoObjectConfigAndManipulatorFactoryBase.jinit_TransformInfoObjectConfigAndManipulatorFactoryBase_0.call(this);
        this.initFields_TransformInfoObjectConfigAndManipulatorFactory();
        return this;
    }
    

    // jquirrel overload: AbeClientInformationInterface TransformInfoInterface AbPath
    function getInstance_3_jo1(abeClientInformation, transformInfoInterface, objectConfigFileAbPath) {
        try {
            local data = ::CryptFileReader().jinit_CryptFileReader_2(::TransformInfoObjectConfigData.getInstance_0().UNCRYPTED_EXTENSION, ::TransformInfoObjectConfigData.getInstance_0().ENCRYPTED_EXTENSION).get_1(objectConfigFileAbPath);
            return this.getInstance_3(abeClientInformation, transformInfoInterface, ::DomDocumentHelper.create_1(data));
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEWERROR)) {
                this.logUtil.put_4("Could Not Load Object Config", ::TransformInfoObjectConfigAndManipulatorFactory.getInstance_0(), this.commonStrings.GET_INSTANCE, e);
            }
            throw e;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function getInstance_2(abeClientInformation, transformInfoInterface) {
        try {
            local stringValidationUtil = ::StringValidationUtil.getInstance_0();
            if (((transformInfoInterface != null) && !::jcall(stringValidationUtil, "isEmpty_1", transformInfoInterface.getStoreName_0()))) {
                return ::GenericStoreTransformInfoObjectConfig().jinit_GenericStoreTransformInfoObjectConfig_2(abeClientInformation, transformInfoInterface);
            } else {
                return ::TransformInfoObjectConfig().jinit_TransformInfoObjectConfig_1(transformInfoInterface);
            }
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            local error_ = "Failed To Get Instance: ";
            if ((transformInfoInterface != null)) {
                error_ = (error_ + ::jcall(transformInfoInterface, "getName_0"));
            }
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORYERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, ::TransformInfoObjectConfigAndManipulatorFactory.getInstance_0(), this.commonStrings.GET_INSTANCE, e);
            }
            throw e;
            } else {
                throw jcaught1;
            }
        }
    }
    

    // jquirrel overload: AbeClientInformationInterface TransformInfoInterface Document
    function getInstance_3_jo2(abeClientInformation, transformInfoInterface, document) {
        try {
            local stringValidationUtil = ::StringValidationUtil.getInstance_0();
            if (((transformInfoInterface != null) && !::jcall(stringValidationUtil, "isEmpty_1", transformInfoInterface.getStoreName_0()))) {
                return ::GenericStoreTransformInfoObjectConfig().jinit_GenericStoreTransformInfoObjectConfig_3(abeClientInformation, transformInfoInterface, document);
            } else {
                return ::TransformInfoObjectConfig().jinit_TransformInfoObjectConfig_2(transformInfoInterface, document);
            }
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            local error_ = "Failed To Get Instance: ";
            if ((transformInfoInterface != null)) {
                error_ = (error_ + ::jcall(transformInfoInterface, "getName_0"));
            }
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORYERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, ::TransformInfoObjectConfigAndManipulatorFactory.getInstance_0(), "getInstance(document)", e);
            }
            throw e;
            } else {
                throw jcaught2;
            }
        }
    }

    // Quirrel: Java overloads of getInstance_3 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function getInstance_3(jarg0, jarg1, jarg2) {
        if (::jquirreloverload([jarg0, jarg1, jarg2], "AbeClientInformationInterface TransformInfoInterface AbPath")) return this.getInstance_3_jo1(jarg0, jarg1, jarg2);
        return this.getInstance_3_jo2(jarg0, jarg1, jarg2);
    }
}


