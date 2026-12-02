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

::TransformInfoHttpComposite <- class(::JObject) {
    static jclassname = "TransformInfoHttpComposite";
    static jpackage = "org.allbinary.logic.visual.transform.info";
    static jinterfaces = " ";
    logUtil = null;
    commonStrings = null;
    transformInfoInterface = null;

    function initFields_TransformInfoHttpComposite() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        ;
    }
    

    function jinit_TransformInfoHttpComposite_1(transformInfoInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TransformInfoHttpComposite();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            this.logUtil.putF_3(("View Name: " + ::jcall(transformInfoInterface, "getName_0")), this, this.commonStrings.CONSTRUCTOR);
        }
        this.transformInfoInterface = transformInfoInterface;
        return this;
    }
    

    function getTransformInfoInterface_0() {
        return this.transformInfoInterface;
    }
    

    function getWeblisketSession_0() {
        return ::WeblisketSession().jinit_WeblisketSession_2(this.getPropertiesHashMap_0(), this.getPageContext_0());
    }
    

    function getPageContext_0() {
        return this.transformInfoInterface.getPageContext_0();
    }
    

    function getPropertiesHashMap_0() {
        return this.transformInfoInterface.getPropertiesHashMap_0();
    }
}


