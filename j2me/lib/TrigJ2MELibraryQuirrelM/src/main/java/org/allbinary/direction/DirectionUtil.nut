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
// package org.allbinary.direction

::DirectionUtil <- class(::JObject) {
    static jclassname = "DirectionUtil";
    static jpackage = "org.allbinary.direction";
    static jinterfaces = " ";
    static jclinitstate = [0, "DirectionUtil"];
    directionArray = null;
    directionArray2 = null;

    function initFields_DirectionUtil() {
        this.directionArray = ::jnewarray(10, null);
        this.directionArray2 = ::jnewarray(10, null);
    }
    function staticGet_instance() {
        if (::DirectionUtil.jclinitstate[0] != 3) {
            ::jclinit(::DirectionUtil);
            if (!("DirectionUtil.instance" in ::jstatic)) {
                ::jstatic["DirectionUtil.instance"] <- null;
                ::jstatic["DirectionUtil.instance"] <- ::DirectionUtil().jinit_DirectionUtil_0();
            }
        }
        return ::jstatic["DirectionUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::DirectionUtil.jclinitstate[0] != 3) ::jclinit(::DirectionUtil);
        ::jstatic["DirectionUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::DirectionUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::DirectionUtil.staticGet_instance();
    }
    

    function jinit_DirectionUtil_0() {
        if (::DirectionUtil.jclinitstate[0] != 3) ::jclinit(::DirectionUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_DirectionUtil();
        local angleFactory = ::AngleFactory.getInstance_0();
        local directionFactory = ::DirectionFactory.getInstance_0();
        this.directionArray[directionFactory.LEFT.getValue_0()] = angleFactory.LEFT;
        this.directionArray[directionFactory.RIGHT.getValue_0()] = angleFactory.RIGHT;
        this.directionArray[directionFactory.UP.getValue_0()] = angleFactory.UP;
        this.directionArray[directionFactory.DOWN.getValue_0()] = angleFactory.DOWN;
        this.directionArray2[directionFactory.LEFT.getValue_0()] = angleFactory.LEFT;
        this.directionArray2[directionFactory.RIGHT.getValue_0()] = angleFactory.RIGHT;
        this.directionArray2[directionFactory.UP.getValue_0()] = angleFactory.UP;
        this.directionArray2[directionFactory.DOWN.getValue_0()] = angleFactory.DOWN;
        return this;
    }
    

    function getAngle_1(direction) {
        return this.directionArray2[direction.getValue_0()];
    }
    

    function getFrameAngle_1(direction) {
        return this.directionArray[direction.getValue_0()];
    }
}


