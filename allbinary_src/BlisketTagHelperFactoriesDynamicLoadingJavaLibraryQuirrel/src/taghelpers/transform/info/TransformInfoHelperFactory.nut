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

::TransformInfoHelperFactory <- class(::JObject) {
    static jclassname = "TransformInfoHelperFactory";
    static jpackage = "taghelpers.transform.info";
    static jinterfaces = " TagHelperFactoryInterface ";

    function initFields_TransformInfoHelperFactory() {
    }
    function staticGet_CLASSNAME() {
        if (!("TransformInfoHelperFactory.CLASSNAME" in ::jstatic)) {
            ::jstatic["TransformInfoHelperFactory.CLASSNAME"] <- null;
            ::jstatic["TransformInfoHelperFactory.CLASSNAME"] <- "taghelpers.transform.info.TransformInfoHelper";
        }
        return ::jstatic["TransformInfoHelperFactory.CLASSNAME"];
    }
    function staticSet_CLASSNAME(value) {
        ::jstatic["TransformInfoHelperFactory.CLASSNAME"] <- value;
        return value;
    };
    function staticGet_FACTORYNAME() {
        if (!("TransformInfoHelperFactory.FACTORYNAME" in ::jstatic)) {
            ::jstatic["TransformInfoHelperFactory.FACTORYNAME"] <- null;
            ::jstatic["TransformInfoHelperFactory.FACTORYNAME"] <- "TransformInfoHelperFactory";
        }
        return ::jstatic["TransformInfoHelperFactory.FACTORYNAME"];
    }
    function staticSet_FACTORYNAME(value) {
        ::jstatic["TransformInfoHelperFactory.FACTORYNAME"] <- value;
        return value;
    };
    

    function jinit_TransformInfoHelperFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TransformInfoHelperFactory();
        return this;
    }
    

    function getInstance_2(hashMap, pageContext) {
        return ::HelperFactory.getInstance_4(::TransformInfoHelperFactory.staticGet_FACTORYNAME(), ::TransformInfoHelperFactory.staticGet_CLASSNAME(), hashMap, pageContext);
    }
}


