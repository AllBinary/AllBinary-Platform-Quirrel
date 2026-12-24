/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.android

::NullParcelable <- class(::JObject) {
    static jclassname = "NullParcelable";
    static jpackage = "org.allbinary.android";
    static jinterfaces = " Parcelable ";
    static jclinitstate = [0, "NullParcelable"];

    function initFields_NullParcelable() {
    }

    function jinit_NullParcelable_0() {
        if (::NullParcelable.jclinitstate[0] != 3) ::jclinit(::NullParcelable);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NullParcelable();
        return this;
    }
    function staticGet_NULL_PARCELABLE() {
        if (::NullParcelable.jclinitstate[0] != 3) {
            ::jclinit(::NullParcelable);
            if (!("NullParcelable.NULL_PARCELABLE" in ::jstatic)) {
                ::jstatic["NullParcelable.NULL_PARCELABLE"] <- null;
                ::jstatic["NullParcelable.NULL_PARCELABLE"] <- ::NullParcelable().jinit_NullParcelable_0();
            }
        }
        return ::jstatic["NullParcelable.NULL_PARCELABLE"];
    }
    function staticSet_NULL_PARCELABLE(value) {
        if (::NullParcelable.jclinitstate[0] != 3) ::jclinit(::NullParcelable);
        ::jstatic["NullParcelable.NULL_PARCELABLE"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::NullParcelable, ["NULL_PARCELABLE"]);
    }
    

    function describeContents_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function writeToParcel_2(dest, flags) {
    }
}


