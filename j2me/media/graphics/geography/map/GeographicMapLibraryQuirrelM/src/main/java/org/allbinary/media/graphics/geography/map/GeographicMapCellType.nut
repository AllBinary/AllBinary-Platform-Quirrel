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
// package org.allbinary.media.graphics.geography.map

::GeographicMapCellType <- class(::JObject) {
    static jclassname = "GeographicMapCellType";
    static jpackage = "org.allbinary.media.graphics.geography.map";
    static jinterfaces = " ";
    static jclinitstate = [0, "GeographicMapCellType"];
    logUtil = null;
    type_ = 0;

    function initFields_GeographicMapCellType() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
    }
    function staticGet_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY() {
        if (::GeographicMapCellType.jclinitstate[0] != 3) {
            ::jclinit(::GeographicMapCellType);
            if (!("GeographicMapCellType.NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY" in ::jstatic)) {
                ::jstatic["GeographicMapCellType.NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY"] <- null;
                ::jstatic["GeographicMapCellType.NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY"] <- ::jnewarray(0, null);
            }
        }
        return ::jstatic["GeographicMapCellType.NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY"];
    }
    function staticSet_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY(value) {
        if (::GeographicMapCellType.jclinitstate[0] != 3) ::jclinit(::GeographicMapCellType);
        ::jstatic["GeographicMapCellType.NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY"] <- value;
        return value;
    };
    function staticGet_NULL_GEOGRAPHIC_MAP_CELL_TYPE() {
        if (::GeographicMapCellType.jclinitstate[0] != 3) {
            ::jclinit(::GeographicMapCellType);
            if (!("GeographicMapCellType.NULL_GEOGRAPHIC_MAP_CELL_TYPE" in ::jstatic)) {
                ::jstatic["GeographicMapCellType.NULL_GEOGRAPHIC_MAP_CELL_TYPE"] <- null;
                ::jstatic["GeographicMapCellType.NULL_GEOGRAPHIC_MAP_CELL_TYPE"] <- ::GeographicMapCellType().jinit_GeographicMapCellType_2(::Integer.staticGet_MIN_VALUE(), 0);
            }
        }
        return ::jstatic["GeographicMapCellType.NULL_GEOGRAPHIC_MAP_CELL_TYPE"];
    }
    function staticSet_NULL_GEOGRAPHIC_MAP_CELL_TYPE(value) {
        if (::GeographicMapCellType.jclinitstate[0] != 3) ::jclinit(::GeographicMapCellType);
        ::jstatic["GeographicMapCellType.NULL_GEOGRAPHIC_MAP_CELL_TYPE"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GeographicMapCellType, ["NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY", "NULL_GEOGRAPHIC_MAP_CELL_TYPE"]);
    }
    

    function jinit_GeographicMapCellType_2(type_, reset) {
        if (::GeographicMapCellType.jclinitstate[0] != 3) ::jclinit(::GeographicMapCellType);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GeographicMapCellType();
        this.type_ = type_;
        if ((type_ != ::Integer.staticGet_MIN_VALUE())) {
            local geographicMapCellTypeFactory = ::GeographicMapCellTypeFactory.getInstance_0();
            local geographicMapCellTypeArray = geographicMapCellTypeFactory.getGeographicMapCellTypeArray_0();
            if (((geographicMapCellTypeArray[type_] == null) || (reset == 1))) {
                geographicMapCellTypeArray[type_] = this;
            } else {
                if ((reset != ::jint(-1))) {
                    throw ::RuntimeException().jinit_RuntimeException_0();
                }
            }
        }
        return this;
    }
    

    function getType_0() {
        return this.type_;
    }
    

    function toString_0() {
        return ::jcall(::SmallIntegerSingletonFactory.getInstance_0().getAt_1(this.type_), "toString_0");
    }
}


