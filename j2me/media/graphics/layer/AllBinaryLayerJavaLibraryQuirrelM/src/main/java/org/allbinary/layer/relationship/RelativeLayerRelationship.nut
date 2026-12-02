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

::RelativeLayerRelationship <- class(::RelativeRelationship) {
    static jclassname = "RelativeLayerRelationship";
    static jpackage = "org.allbinary.layer.relationship";
    static jinterfaces = " ";
    layer = null;

    function initFields_RelativeLayerRelationship() {
        this.layer = ::AllBinaryLayer.staticGet_NULL_ALLBINARY_LAYER();
    }
    

    function jinit_RelativeLayerRelationship_3(layer, point, typesAllowedList) {
        ::RelativeRelationship.jinit_RelativeRelationship_2.call(this, point, typesAllowedList);
        this.initFields_RelativeLayerRelationship();
        this.layer = layer;
        return this;
    }
    

    function getX_0() {
        return (this.layer.getXP_0() + ::RelativeRelationship.getX_0.call(this));
    }
    

    function getY_0() {
        return (this.layer.getYP_0() + ::RelativeRelationship.getY_0.call(this));
    }
    

    function getZ_0() {
        return (this.layer.getZP_0() + ::RelativeRelationship.getZ_0.call(this));
    }
}


