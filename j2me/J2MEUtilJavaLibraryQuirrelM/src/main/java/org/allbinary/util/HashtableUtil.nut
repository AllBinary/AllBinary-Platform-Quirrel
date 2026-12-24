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

::HashtableUtil <- class(::JObject) {
    static jclassname = "HashtableUtil";
    static jpackage = "org.allbinary.util";
    static jinterfaces = " ";
    static jclinitstate = [0, "HashtableUtil"];
    enumerationUtil = null;

    function initFields_HashtableUtil() {
        this.enumerationUtil = ::EnumerationUtil.getInstance_0();
    }

    function jinit_HashtableUtil_0() {
        if (::HashtableUtil.jclinitstate[0] != 3) ::jclinit(::HashtableUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_HashtableUtil();
        return this;
    }
    function staticGet_instance() {
        if (::HashtableUtil.jclinitstate[0] != 3) {
            ::jclinit(::HashtableUtil);
            if (!("HashtableUtil.instance" in ::jstatic)) {
                ::jstatic["HashtableUtil.instance"] <- null;
                ::jstatic["HashtableUtil.instance"] <- ::HashtableUtil().jinit_HashtableUtil_0();
            }
        }
        return ::jstatic["HashtableUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::HashtableUtil.jclinitstate[0] != 3) ::jclinit(::HashtableUtil);
        ::jstatic["HashtableUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::HashtableUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::HashtableUtil.staticGet_instance();
    }
    

    function putAll_2(fromHashtable, hashtable) {
        local enumeration = fromHashtable.keys_0();
        local keyCanBeNull = null;
        local valueCanBeNull = null;
        while (this.enumerationUtil.hasMoreElements_1(enumeration)) {
            keyCanBeNull = this.enumerationUtil.nextElement_1(enumeration);
            valueCanBeNull = hashtable.get_1(keyCanBeNull);
            if ((valueCanBeNull == null)) {
            } else {
                hashtable.put_2(keyCanBeNull, valueCanBeNull);
            }
        }
    }
    

    function getKeysAsArray_1(hashtable) {
        local objectArray = ::jnewarray(hashtable.size_0(), null);
        local index = 0;
        local enumeration = hashtable.keys_0();
        while (this.enumerationUtil.hasMoreElements_1(enumeration)) {
            { let jix1 = index++; objectArray[jix1] = this.enumerationUtil.nextElement_1(enumeration) };
        }
        return objectArray;
    }
    

    function getKeysAsList_1(hashtable) {
        local list = ::BasicArrayListS().jinit_BasicArrayListS_1(hashtable.size_0());
        local enumeration = hashtable.keys_0();
        while (this.enumerationUtil.hasMoreElements_1(enumeration)) {
            list.add_1(this.enumerationUtil.nextElement_1(enumeration));
        }
        return list;
    }
}


