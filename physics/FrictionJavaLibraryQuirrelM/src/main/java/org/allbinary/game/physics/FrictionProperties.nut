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
// package org.allbinary.game.physics

::FrictionProperties <- class(::JObject) {
    static jclassname = "FrictionProperties";
    static jpackage = "org.allbinary.game.physics";
    static jinterfaces = " ";

    function initFields_FrictionProperties() {
    }
    

    function jinit_FrictionProperties_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_FrictionProperties();
        return this;
    }
    

    function friction_2(velocityProperties, nominator) {
        ::DragVelocityBehavior.staticGet_instance().reduce_3(velocityProperties, nominator, ::FrictionData.getFrictionDenominator_0());
    }
}


