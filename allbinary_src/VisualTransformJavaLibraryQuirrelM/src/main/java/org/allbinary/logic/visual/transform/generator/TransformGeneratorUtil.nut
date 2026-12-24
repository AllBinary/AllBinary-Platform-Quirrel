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
// package org.allbinary.logic.visual.transform.generator

::TransformGeneratorUtil <- class(::JObject) {
    static jclassname = "TransformGeneratorUtil";
    static jpackage = "org.allbinary.logic.visual.transform.generator";
    static jinterfaces = " ";
    static jclinitstate = [0, "TransformGeneratorUtil"];
    logUtil = null;

    function initFields_TransformGeneratorUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    function staticGet_instance() {
        if (::TransformGeneratorUtil.jclinitstate[0] != 3) {
            ::jclinit(::TransformGeneratorUtil);
            if (!("TransformGeneratorUtil.instance" in ::jstatic)) {
                ::jstatic["TransformGeneratorUtil.instance"] <- null;
                ::jstatic["TransformGeneratorUtil.instance"] <- ::TransformGeneratorUtil().jinit_TransformGeneratorUtil_0();
            }
        }
        return ::jstatic["TransformGeneratorUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::TransformGeneratorUtil.jclinitstate[0] != 3) ::jclinit(::TransformGeneratorUtil);
        ::jstatic["TransformGeneratorUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::TransformGeneratorUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::TransformGeneratorUtil.staticGet_instance();
    }
    

    function jinit_TransformGeneratorUtil_0() {
        if (::TransformGeneratorUtil.jclinitstate[0] != 3) ::jclinit(::TransformGeneratorUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TransformGeneratorUtil();
        return this;
    }
    

    // jquirrel overload: AbeClientInformationInterface TransformInfoInterface TransformInfoInterface
    function generate_3_jo1(abeClientInformation, transformInfoInterface, ownerTransformInfoInterface) {
        try {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                this.logUtil.putF_3(("Generating View: " + ::jcall(transformInfoInterface, "getName_0")), this, "generate()");
            }
            local componentInterface = ::TransformFactory.getInstance_0().getInstance_3(abeClientInformation, ::jcall(transformInfoInterface, "getName_0"), ownerTransformInfoInterface);
            local result = componentInterface.view_0();
            local httpTransformInfoInterface = componentInterface.getTransformInfoInterface_0();
            local inputOutputTypeData = ::InputOutputTypeData.getInstance_0();
            if ((::jcall(result, "indexOf_1", "<HTML>") >= 0)) {
                httpTransformInfoInterface.getPropertiesHashMap_0().put_2(inputOutputTypeData.NAME, inputOutputTypeData.DEFAULT);
            } else {
                httpTransformInfoInterface.getPropertiesHashMap_0().put_2(inputOutputTypeData.NAME, inputOutputTypeData.DEFAULT_FRAGMENT);
            }
            ::StoreFileGenerator().jinit_StoreFileGenerator_1(componentInterface.getTransformInfoInterface_0()).process_1(result);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4("Failed to generate a view", this, "generate()", e);
            }
            throw e;
            } else {
                throw jcaught0;
            }
        }
    }
    

    // jquirrel overload: AbeClientInformationInterface TransformInfoDomNode TransformInfoInterface
    function generate_3_jo2(abeClientInformation, transformInfoDomNode, ownerTransformInfoInterface) {
        this.generate_3(abeClientInformation, transformInfoDomNode.getTransformInfoInterface_0(), ownerTransformInfoInterface);
    }

    // Quirrel: Java overloads of generate_3 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function generate_3(jarg0, jarg1, jarg2) {
        if (::jquirreloverload([jarg0, jarg1, jarg2], "AbeClientInformationInterface TransformInfoInterface TransformInfoInterface")) return this.generate_3_jo1(jarg0, jarg1, jarg2);
        return this.generate_3_jo2(jarg0, jarg1, jarg2);
    }
}


