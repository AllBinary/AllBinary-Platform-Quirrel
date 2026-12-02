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
// package org.allbinary.bounds

::LayerBounds <- class(::JObject) {
    static jclassname = "LayerBounds";
    static jpackage = "org.allbinary.bounds";
    static jinterfaces = " BoundsChangeEventListener ";
    logUtil = null;
    rectangle = null;

    function initFields_LayerBounds() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
    }
    

    function jinit_LayerBounds_1(rectangle) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LayerBounds();
        this.rectangle = rectangle;
        return this;
    }
    

    function getRectangleP_0() {
        return this.rectangle;
    }
    

    function visit_1(boundsVisitorInterface) {
    }
    

    function onEvent_1(eventObject) {
        ::ForcedLogUtil.log_2(::EventStrings.getInstance_0().PERFORMANCE_MESSAGE, this);
    }
    

    function onBoundsChangeEvent_1(boundsChangeEvent) {
        this.rectangle = boundsChangeEvent.getRectangle_0();
    }
}


