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

::GravityUtil <- class(::JObject) {
    static jclassname = "GravityUtil";
    static jpackage = "org.allbinary.game.physics.acceleration";
    static jinterfaces = " ";
    static jclinitstate = [0, "GravityUtil"];
    GAME_GRAVITY_VELOCITY = 0;
    MAX_GAME_VELOCITY = 0;

    function initFields_GravityUtil() {
        this.GAME_GRAVITY_VELOCITY = 1800;
        this.MAX_GAME_VELOCITY = 18000;
    }

    function jinit_GravityUtil_0() {
        if (::GravityUtil.jclinitstate[0] != 3) ::jclinit(::GravityUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GravityUtil();
        return this;
    }
    function staticGet_instance() {
        if (::GravityUtil.jclinitstate[0] != 3) {
            ::jclinit(::GravityUtil);
            if (!("GravityUtil.instance" in ::jstatic)) {
                ::jstatic["GravityUtil.instance"] <- null;
                ::jstatic["GravityUtil.instance"] <- ::GravityUtil().jinit_GravityUtil_0();
            }
        }
        return ::jstatic["GravityUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::GravityUtil.jclinitstate[0] != 3) ::jclinit(::GravityUtil);
        ::jstatic["GravityUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GravityUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GravityUtil.staticGet_instance();
    }
    

    function process_2(velocityProperties, customGravity) {
        velocityProperties.getVelocityYBasicDecimalP_0().addint_1(customGravity);
    }
}


