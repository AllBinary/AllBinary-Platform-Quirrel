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
// package org.allbinary.graphics

::RelativeRelationship <- class(::JObject) {
    static jclassname = "RelativeRelationship";
    static jpackage = "org.allbinary.graphics";
    static jinterfaces = " ";
    static jclinitstate = [0, "RelativeRelationship"];
    typesAllowedList = null;
    x = 0;
    y = 0;
    z = 0;

    function initFields_RelativeRelationship() {
        ;
        ;
        ;
        ;
    }
    function staticGet_NULL_RELATIVE_RELATIONSHIP() {
        if (::RelativeRelationship.jclinitstate[0] != 3) {
            ::jclinit(::RelativeRelationship);
            if (!("RelativeRelationship.NULL_RELATIVE_RELATIONSHIP" in ::jstatic)) {
                ::jstatic["RelativeRelationship.NULL_RELATIVE_RELATIONSHIP"] <- null;
                ::jstatic["RelativeRelationship.NULL_RELATIVE_RELATIONSHIP"] <- ::RelativeRelationship().jinit_RelativeRelationship_2(::PointFactory.getInstance_0().ZERO_ZERO, ::BasicArrayListUtil.getInstance_0().getImmutableInstance_0());
            }
        }
        return ::jstatic["RelativeRelationship.NULL_RELATIVE_RELATIONSHIP"];
    }
    function staticSet_NULL_RELATIVE_RELATIONSHIP(value) {
        if (::RelativeRelationship.jclinitstate[0] != 3) ::jclinit(::RelativeRelationship);
        ::jstatic["RelativeRelationship.NULL_RELATIVE_RELATIONSHIP"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::RelativeRelationship, ["NULL_RELATIVE_RELATIONSHIP"]);
    }
    

    function jinit_RelativeRelationship_2(point, typesAllowedList) {
        if (::RelativeRelationship.jclinitstate[0] != 3) ::jclinit(::RelativeRelationship);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_RelativeRelationship();
        this.x = point.getX_0();
        this.y = point.getY_0();
        this.z = point.getZ_0();
        this.typesAllowedList = typesAllowedList;
        return this;
    }
    

    function getX_0() {
        return this.x;
    }
    

    function getY_0() {
        return this.y;
    }
    

    function getZ_0() {
        return this.z;
    }
    

    function getTypesAllowedList_0() {
        return this.typesAllowedList;
    }
    

    function setTypesAllowedList_1(typesAllowedList) {
        this.typesAllowedList = typesAllowedList;
    }
}


