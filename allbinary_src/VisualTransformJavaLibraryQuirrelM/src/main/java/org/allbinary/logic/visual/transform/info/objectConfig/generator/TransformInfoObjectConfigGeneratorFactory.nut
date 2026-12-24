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
// package org.allbinary.logic.visual.transform.info.objectConfig.generator

::TransformInfoObjectConfigGeneratorFactory <- class(::JObject) {
    static jclassname = "TransformInfoObjectConfigGeneratorFactory";
    static jpackage = "org.allbinary.logic.visual.transform.info.objectConfig.generator";
    static jinterfaces = " TransformInfoObjectConfigGeneratorFactoryInterface ";
    static jclinitstate = [0, "TransformInfoObjectConfigGeneratorFactory"];
    logUtil = null;

    function initFields_TransformInfoObjectConfigGeneratorFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    function staticGet_instance() {
        if (::TransformInfoObjectConfigGeneratorFactory.jclinitstate[0] != 3) {
            ::jclinit(::TransformInfoObjectConfigGeneratorFactory);
            if (!("TransformInfoObjectConfigGeneratorFactory.instance" in ::jstatic)) {
                ::jstatic["TransformInfoObjectConfigGeneratorFactory.instance"] <- null;
                ::jstatic["TransformInfoObjectConfigGeneratorFactory.instance"] <- ::TransformInfoObjectConfigGeneratorFactory().jinit_TransformInfoObjectConfigGeneratorFactory_0();
            }
        }
        return ::jstatic["TransformInfoObjectConfigGeneratorFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::TransformInfoObjectConfigGeneratorFactory.jclinitstate[0] != 3) ::jclinit(::TransformInfoObjectConfigGeneratorFactory);
        ::jstatic["TransformInfoObjectConfigGeneratorFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::TransformInfoObjectConfigGeneratorFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::TransformInfoObjectConfigGeneratorFactory.staticGet_instance();
    }
    

    function jinit_TransformInfoObjectConfigGeneratorFactory_0() {
        if (::TransformInfoObjectConfigGeneratorFactory.jclinitstate[0] != 3) ::jclinit(::TransformInfoObjectConfigGeneratorFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TransformInfoObjectConfigGeneratorFactory();
        return this;
    }
    

    function getInstance_1(transformInfoInterface) {
        local type_ = transformInfoInterface.getObjectConfigInterface_0().getOutputTypeName_0();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.putF_3(("Generating Instance for type: " + type_), this, commonStrings.GET_INSTANCE);
        }
        if ((((type_ == null) || (::jcall(type_, "compareTo_1", ::InputOutputTypeData.getInstance_0().RESPONSE) == 0)) || transformInfoInterface.isChild_0())) {
            return ::BasicGenerator().jinit_BasicGenerator_0();
        } else if ((::jcall(type_, "compareTo_1", ::InputOutputTypeData.getInstance_0().FILE) == 0)) {
            return ::StoreFileGenerator().jinit_StoreFileGenerator_1(transformInfoInterface);
        } else {
            throw ::Exception().jinit_Exception_1("No Such TransformInfoObjectConfigGenerator Type");
        }
    }
}


