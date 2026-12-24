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
// package views.business.context.modules.storefront.customizer

::StoreCustomizerComponentUtil <- class(::JObject) {
    static jclassname = "StoreCustomizerComponentUtil";
    static jpackage = "views.business.context.modules.storefront.customizer";
    static jinterfaces = " ";
    static jclinitstate = [0, "StoreCustomizerComponentUtil"];
    logUtil = null;

    function initFields_StoreCustomizerComponentUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    function staticGet_instance() {
        if (::StoreCustomizerComponentUtil.jclinitstate[0] != 3) {
            ::jclinit(::StoreCustomizerComponentUtil);
            if (!("StoreCustomizerComponentUtil.instance" in ::jstatic)) {
                ::jstatic["StoreCustomizerComponentUtil.instance"] <- null;
                ::jstatic["StoreCustomizerComponentUtil.instance"] <- ::StoreCustomizerComponentUtil().jinit_StoreCustomizerComponentUtil_0();
            }
        }
        return ::jstatic["StoreCustomizerComponentUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::StoreCustomizerComponentUtil.jclinitstate[0] != 3) ::jclinit(::StoreCustomizerComponentUtil);
        ::jstatic["StoreCustomizerComponentUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::StoreCustomizerComponentUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::StoreCustomizerComponentUtil.staticGet_instance();
    }
    

    function jinit_StoreCustomizerComponentUtil_0() {
        if (::StoreCustomizerComponentUtil.jclinitstate[0] != 3) ::jclinit(::StoreCustomizerComponentUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_StoreCustomizerComponentUtil();
        return this;
    }
    

    function generate_2(abeClientInformation, transformInfoInterface) {
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            this.logUtil.putF_3(("Generating Modified Views For: " + ::jcall(transformInfoInterface, "getName_0")), this, "generateModifiedViews()");
        }
        local customizerUtil = ::CustomizerUtil.getInstance_0();
        local allCustomizedViews = customizerUtil.getTransformInfoObjectConfigGroupComponentNodes_1(transformInfoInterface);
        local size = allCustomizedViews.size_0();
        for (local index = 0; (index < size); index++) {
            local nextTransformInfoInterface = allCustomizedViews.get_1(index);
            local allViewsToBeModified = customizerUtil.getTransformInfoObjectConfigComponentNodesToCustomize_2(transformInfoInterface, nextTransformInfoInterface);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                this.logUtil.putF_3(("View or component that was modified by a Customizer: " + ::jcall(nextTransformInfoInterface, "getName_0")), this, "generateModifiedViews()");
            }
            this.generate_3(abeClientInformation, transformInfoInterface, allViewsToBeModified);
        }
        return ::StringUtil.getInstance_0().EMPTY_STRING;
    }
    

    function generate_3(abeClientInformation, transformInfoInterface, allViewsToBeModifiedVector) {
        local customizerUtil = ::CustomizerUtil.getInstance_0();
        local size = allViewsToBeModifiedVector.size_0();
        for (local index = 0; (index < size); index++) {
            local nextTransformInfoInterface = allViewsToBeModifiedVector.get_1(index);
            local specifiedTransformInfoInterface = customizerUtil.getTransformInfoInterfaceToCustomize_2(transformInfoInterface, nextTransformInfoInterface);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                this.logUtil.putF_3(("Retrieved: " + ::jcall(specifiedTransformInfoInterface, "getName_0")), this, "generateModifiedViews()");
            }
            ::TransformGeneratorUtil.getInstance_0().generate_3(abeClientInformation, nextTransformInfoInterface, specifiedTransformInfoInterface);
        }
    }
}


