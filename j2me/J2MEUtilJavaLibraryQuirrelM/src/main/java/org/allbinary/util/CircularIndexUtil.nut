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
// package org.allbinary.util

::CircularIndexUtil <- class(::JObject) {
    static jclassname = "CircularIndexUtil";
    static jpackage = "org.allbinary.util";
    static jinterfaces = " ";
    static jclinitstate = [0, "CircularIndexUtil"];
    index = 0;
    lastIndex = 0;
    size = 0;

    function initFields_CircularIndexUtil() {
        this.index = 0;
        this.lastIndex = 0;
        this.size = 0;
    }
    function staticGet_NULL_CIRCULAR_INDEX_UTIL() {
        if (::CircularIndexUtil.jclinitstate[0] != 3) {
            ::jclinit(::CircularIndexUtil);
            if (!("CircularIndexUtil.NULL_CIRCULAR_INDEX_UTIL" in ::jstatic)) {
                ::jstatic["CircularIndexUtil.NULL_CIRCULAR_INDEX_UTIL"] <- null;
                ::jstatic["CircularIndexUtil.NULL_CIRCULAR_INDEX_UTIL"] <- ::CircularIndexUtil().jinit_CircularIndexUtil_2(0, 0);
            }
        }
        return ::jstatic["CircularIndexUtil.NULL_CIRCULAR_INDEX_UTIL"];
    }
    function staticSet_NULL_CIRCULAR_INDEX_UTIL(value) {
        if (::CircularIndexUtil.jclinitstate[0] != 3) ::jclinit(::CircularIndexUtil);
        ::jstatic["CircularIndexUtil.NULL_CIRCULAR_INDEX_UTIL"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::CircularIndexUtil, ["NULL_CIRCULAR_INDEX_UTIL"]);
    }
    

    function jinit_CircularIndexUtil_2(index, size) {
        if (::CircularIndexUtil.jclinitstate[0] != 3) ::jclinit(::CircularIndexUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CircularIndexUtil();
        this.setSize_1(size);
        this.setIndex_1(index);
        return this;
    }
    

    function next_0() {
        if ((this.index >= this.lastIndex)) {
            this.index = 0;
        } else {
            this.index += (this.index != 2147483647 ? 1 : -4294967295);
        }
        return this.index;
    }
    

    function previous_0() {
        if ((this.index < 1)) {
            this.index = this.lastIndex;
        } else {
            this.index -= (this.index != -2147483648 ? 1 : -4294967295);
        }
        return this.index;
    }
    

    function setIndex_1(index) {
        if ((index > this.lastIndex)) {
            return;
        }
        this.index = index;
    }
    

    function getIndex_0() {
        return this.index;
    }
    

    function createInstance_1(max) {
        if (::CircularIndexUtil.jclinitstate[0] != 3) ::jclinit(::CircularIndexUtil);
        return ::CircularIndexUtil().jinit_CircularIndexUtil_2(0, max);
    }
    

    function createInstanceAt_2(index, max) {
        if (::CircularIndexUtil.jclinitstate[0] != 3) ::jclinit(::CircularIndexUtil);
        return ::CircularIndexUtil().jinit_CircularIndexUtil_2(index, max);
    }
    

    function setSize_1(size) {
        this.size = size;
        this.lastIndex = ::jint(size - 1);
        this.index = 0;
    }
    

    function getSize_0() {
        return this.size;
    }
    

    function toString_0() {
        return ::jcall(::StringMaker().jinit_StringMaker_0().append_1(::CommonLabels.getInstance_0().INDEX_LABEL).appendint_1(this.index).append_1("lastIndex: ").appendint_1(this.lastIndex).append_1("size: ").appendint_1(this.size), "toString_0");
    }
}


