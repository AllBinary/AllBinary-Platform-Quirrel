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
// package org.allbinary.layer

::BasicLayerProcessor <- class(::JObject) {
    static jclassname = "BasicLayerProcessor";
    static jpackage = "org.allbinary.layer";
    static jinterfaces = " ";
    logUtil = null;
    list = null;

    function initFields_BasicLayerProcessor() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.list = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }
    function staticGet_NULL_LAYER_PROCESSOR() {
        if (!("BasicLayerProcessor.NULL_LAYER_PROCESSOR" in ::jstatic)) {
            ::jstatic["BasicLayerProcessor.NULL_LAYER_PROCESSOR"] <- null;
            ::jstatic["BasicLayerProcessor.NULL_LAYER_PROCESSOR"] <- ::BasicLayerProcessor().jinit_BasicLayerProcessor_0();
        }
        return ::jstatic["BasicLayerProcessor.NULL_LAYER_PROCESSOR"];
    }
    function staticSet_NULL_LAYER_PROCESSOR(value) {
        ::jstatic["BasicLayerProcessor.NULL_LAYER_PROCESSOR"] <- value;
        return value;
    };
    

    function jinit_BasicLayerProcessor_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicLayerProcessor();
        return this;
    }
    

    function add_1(layerInterface) {
        if (!::jcall(this.list, "contains_1", layerInterface)) {
            this.list.add_1(layerInterface);
        }
    }
    

    function process_1(allBinaryLayerManager) {
        throw ::Exception().jinit_Exception_1(::CommonStrings.getInstance_0().NOT_IMPLEMENTED);
    }
    

    function getList_0() {
        return this.list;
    }
}


