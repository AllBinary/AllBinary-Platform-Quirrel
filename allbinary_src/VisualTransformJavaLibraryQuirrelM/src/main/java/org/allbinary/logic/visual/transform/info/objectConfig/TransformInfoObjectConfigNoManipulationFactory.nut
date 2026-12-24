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

::TransformInfoObjectConfigNoManipulationFactory <- class(::JObject) {
    static jclassname = "TransformInfoObjectConfigNoManipulationFactory";
    static jpackage = "org.allbinary.logic.visual.transform.info.objectConfig";
    static jinterfaces = " ";
    static jclinitstate = [0, "TransformInfoObjectConfigNoManipulationFactory"];
    logUtil = null;

    function initFields_TransformInfoObjectConfigNoManipulationFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    function staticGet_instance() {
        if (::TransformInfoObjectConfigNoManipulationFactory.jclinitstate[0] != 3) {
            ::jclinit(::TransformInfoObjectConfigNoManipulationFactory);
            if (!("TransformInfoObjectConfigNoManipulationFactory.instance" in ::jstatic)) {
                ::jstatic["TransformInfoObjectConfigNoManipulationFactory.instance"] <- null;
                ::jstatic["TransformInfoObjectConfigNoManipulationFactory.instance"] <- ::TransformInfoObjectConfigNoManipulationFactory().jinit_TransformInfoObjectConfigNoManipulationFactory_0();
            }
        }
        return ::jstatic["TransformInfoObjectConfigNoManipulationFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::TransformInfoObjectConfigNoManipulationFactory.jclinitstate[0] != 3) ::jclinit(::TransformInfoObjectConfigNoManipulationFactory);
        ::jstatic["TransformInfoObjectConfigNoManipulationFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::TransformInfoObjectConfigNoManipulationFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::TransformInfoObjectConfigNoManipulationFactory.staticGet_instance();
    }
    

    function jinit_TransformInfoObjectConfigNoManipulationFactory_0() {
        if (::TransformInfoObjectConfigNoManipulationFactory.jclinitstate[0] != 3) ::jclinit(::TransformInfoObjectConfigNoManipulationFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TransformInfoObjectConfigNoManipulationFactory();
        return this;
    }
    

    function getInstance_2(transformInfoInterface, objectConfigFileAbPath) {
        try {
            local transformInfoObjectConfigData = ::TransformInfoObjectConfigData.getInstance_0();
            local data = ::CryptFileReader().jinit_CryptFileReader_2(transformInfoObjectConfigData.UNCRYPTED_EXTENSION, transformInfoObjectConfigData.getInstance_0().ENCRYPTED_EXTENSION).get_1(objectConfigFileAbPath);
            return ::TransformInfoObjectConfig().jinit_TransformInfoObjectConfig_2(transformInfoInterface, ::DomDocumentHelper.create_1(data));
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEWERROR)) {
                this.logUtil.put_4("Could Not Load Object Config", this, commonStrings.GET_INSTANCE, e);
            }
            throw e;
            } else {
                throw jcaught0;
            }
        }
    }
}


