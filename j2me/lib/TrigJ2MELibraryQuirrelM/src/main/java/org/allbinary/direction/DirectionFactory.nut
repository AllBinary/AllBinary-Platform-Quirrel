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

::DirectionFactory <- class(::JObject) {
    static jclassname = "DirectionFactory";
    static jpackage = "org.allbinary.direction";
    static jinterfaces = " ";
    static jclinitstate = [0, "DirectionFactory"];
    NAME = null;
    LEFT = null;
    RIGHT = null;
    DOWN = null;
    UP = null;
    UP_LEFT = null;
    UP_RIGHT = null;
    DOWN_LEFT = null;
    DOWN_RIGHT = null;
    NOT_BORDERED_WITH = null;
    NO_DIRECTION = null;
    TOP = null;
    BOTTOM = null;
    ALL_DIRECTION = null;

    function initFields_DirectionFactory() {
        this.NAME = "DIRECTION";
        this.LEFT = ::Direction().jinit_Direction_4(::CommonPhoneStrings.getInstance_0().LEFT, "WEST", 0, 1);
        this.RIGHT = ::Direction().jinit_Direction_4(::CommonPhoneStrings.getInstance_0().RIGHT, "EAST", 1, 0);
        this.DOWN = ::Direction().jinit_Direction_4(::CommonPhoneStrings.getInstance_0().DOWN, "SOUTH", 2, 0);
        this.UP = ::Direction().jinit_Direction_4(::CommonPhoneStrings.getInstance_0().UP, "NORTH", 3, 0);
        ;
        ;
        ;
        ;
        this.NOT_BORDERED_WITH = ::Direction().jinit_Direction_4("NOT_BORDERED_WITH", "NOT_BORDERED_WITH", 8, 0);
        this.NO_DIRECTION = ::Direction().jinit_Direction_4("NO_DIRECTION", "NO_DIRECTION", 9, 0);
        this.TOP = ::Direction().jinit_Direction_4("TOP", "TOP", 10, 0);
        this.BOTTOM = ::Direction().jinit_Direction_4("BOTTOM", "BOTTOM", 11, 0);
        this.ALL_DIRECTION = ::Direction().jinit_Direction_4("ALL_DIRECTION", "ALL_DIRECTION", 12, 0);
    }
    function staticGet_instance() {
        if (::DirectionFactory.jclinitstate[0] != 3) {
            ::jclinit(::DirectionFactory);
            if (!("DirectionFactory.instance" in ::jstatic)) {
                ::jstatic["DirectionFactory.instance"] <- null;
                ::jstatic["DirectionFactory.instance"] <- ::DirectionFactory().jinit_DirectionFactory_0();
            }
        }
        return ::jstatic["DirectionFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::DirectionFactory.jclinitstate[0] != 3) ::jclinit(::DirectionFactory);
        ::jstatic["DirectionFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::DirectionFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::DirectionFactory.staticGet_instance();
    }
    

    function jinit_DirectionFactory_0() {
        if (::DirectionFactory.jclinitstate[0] != 3) ::jclinit(::DirectionFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_DirectionFactory();
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        local commonSeps = ::CommonSeps.getInstance_0();
        this.UP_LEFT = ::Direction().jinit_Direction_4("UP LEFT", ::jcall(stringBuffer.append_1(this.UP.getOtherName_0()).append_1(commonSeps.SPACE).append_1(this.LEFT.getOtherName_0()), "toString_0"), 4, 0);
        stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
        this.UP_RIGHT = ::Direction().jinit_Direction_4("UP RIGHT", ::jcall(stringBuffer.append_1(this.UP.getOtherName_0()).append_1(commonSeps.SPACE).append_1(this.RIGHT.getOtherName_0()), "toString_0"), 5, 0);
        stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
        this.DOWN_LEFT = ::Direction().jinit_Direction_4("DOWN LEFT", ::jcall(stringBuffer.append_1(this.DOWN.getOtherName_0()).append_1(commonSeps.SPACE).append_1(this.LEFT.getOtherName_0()), "toString_0"), 6, 0);
        stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
        this.DOWN_RIGHT = ::Direction().jinit_Direction_4("DOWN RIGHT", ::jcall(stringBuffer.append_1(this.DOWN.getOtherName_0()).append_1(commonSeps.SPACE).append_1(this.RIGHT.getOtherName_0()), "toString_0"), 7, 0);
        return this;
    }
}


