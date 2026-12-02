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
// package taghelpers.transform.info

::TransformInfoRequestHelperFactory <- class(::JObject) {
    static jclassname = "TransformInfoRequestHelperFactory";
    static jpackage = "taghelpers.transform.info";
    static jinterfaces = " TagHelperFactoryInterface ";

    function initFields_TransformInfoRequestHelperFactory() {
    }
    function staticGet_CLASSNAME() {
        if (!("TransformInfoRequestHelperFactory.CLASSNAME" in ::jstatic)) {
            ::jstatic["TransformInfoRequestHelperFactory.CLASSNAME"] <- null;
            ::jstatic["TransformInfoRequestHelperFactory.CLASSNAME"] <- "taghelpers.transform.info.TransformInfoRequestHelper";
        }
        return ::jstatic["TransformInfoRequestHelperFactory.CLASSNAME"];
    }
    function staticSet_CLASSNAME(value) {
        ::jstatic["TransformInfoRequestHelperFactory.CLASSNAME"] <- value;
        return value;
    };
    function staticGet_FACTORYNAME() {
        if (!("TransformInfoRequestHelperFactory.FACTORYNAME" in ::jstatic)) {
            ::jstatic["TransformInfoRequestHelperFactory.FACTORYNAME"] <- null;
            ::jstatic["TransformInfoRequestHelperFactory.FACTORYNAME"] <- "TransformInfoRequestHelperFactory";
        }
        return ::jstatic["TransformInfoRequestHelperFactory.FACTORYNAME"];
    }
    function staticSet_FACTORYNAME(value) {
        ::jstatic["TransformInfoRequestHelperFactory.FACTORYNAME"] <- value;
        return value;
    };
    

    function jinit_TransformInfoRequestHelperFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TransformInfoRequestHelperFactory();
        return this;
    }
    

    function getInstance_2(hashMap, pageContext) {
        return ::HelperFactory.getInstance_4(::TransformInfoRequestHelperFactory.staticGet_FACTORYNAME(), ::TransformInfoRequestHelperFactory.staticGet_CLASSNAME(), hashMap, pageContext);
    }
}


