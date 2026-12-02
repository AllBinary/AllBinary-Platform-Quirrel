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
// package org.allbinary.layer.relationship

::MiddleRelativeLayerRelationship <- class(::RelativeLayerRelationship) {
    static jclassname = "MiddleRelativeLayerRelationship";
    static jpackage = "org.allbinary.layer.relationship";
    static jinterfaces = " ";

    function initFields_MiddleRelativeLayerRelationship() {
    }
    

    function jinit_MiddleRelativeLayerRelationship_1(layer) {
        ::RelativeLayerRelationship.jinit_RelativeLayerRelationship_3.call(this, layer, ::PointFactory.getInstance_0().createXY_2(layer.getHalfWidth_0(), layer.getHalfHeight_0()), ::BasicArrayListUtil.getInstance_0().getImmutableInstance_0());
        this.initFields_MiddleRelativeLayerRelationship();
        return this;
    }
}


