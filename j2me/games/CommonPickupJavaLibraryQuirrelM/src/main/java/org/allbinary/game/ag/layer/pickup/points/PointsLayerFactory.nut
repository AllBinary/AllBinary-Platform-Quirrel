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
// package org.allbinary.game.ag.layer.pickup.points

::PointsLayerFactory <- class(::JObject) {
    static jclassname = "PointsLayerFactory";
    static jpackage = "org.allbinary.game.ag.layer.pickup.points";
    static jinterfaces = " AllBinaryLayerFactoryInterface ";
    points = 0;

    function initFields_PointsLayerFactory() {
        ;
    }
    

    function jinit_PointsLayerFactory_1(points) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PointsLayerFactory();
        this.points = points;
        return this;
    }
    

    function getInstance_0() {
        return ::PointsLayer().jinit_PointsLayer_1(this.points);
    }
}


