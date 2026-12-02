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
// package org.allbinary.game.physics.acceleration

::BasicAccelerationProperties <- class(::JObject) {
    static jclassname = "BasicAccelerationProperties";
    static jpackage = "org.allbinary.game.physics.acceleration";
    static jinterfaces = " ";
    forward = 0;
    reverse = 0;

    function initFields_BasicAccelerationProperties() {
        this.forward = 0;
        this.reverse = 0;
    }
    

    function jinit_BasicAccelerationProperties_2(forward, reverse) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicAccelerationProperties();
        this.setForward_1(forward);
        this.setReverse_1(reverse);
        return this;
    }
    

    function setReverse_1(reverse) {
        this.reverse = reverse;
    }
    

    function getReverse_0() {
        return this.reverse;
    }
    

    function setForward_1(forward) {
        this.forward = forward;
    }
    

    function getForward_0() {
        return this.forward;
    }
}


