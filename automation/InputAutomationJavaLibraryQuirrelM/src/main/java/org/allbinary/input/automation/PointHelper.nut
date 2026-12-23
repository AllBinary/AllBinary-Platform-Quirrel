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
// package org.allbinary.input.automation

::PointHelper <- class(::JObject) {
    static jclassname = "PointHelper";
    static jpackage = "org.allbinary.input.automation";
    static jinterfaces = " ";

    function initFields_PointHelper() {
    }
    function staticGet_two() {
        if (!("PointHelper.two" in ::jstatic)) {
            ::jstatic["PointHelper.two"] <- 0.0;
            ::jstatic["PointHelper.two"] <- 2.0;
        }
        return ::jstatic["PointHelper.two"];
    }
    function staticSet_two(value) {
        ::jstatic["PointHelper.two"] <- value;
        return value;
    };
    

    function jinit_PointHelper_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PointHelper();
        return this;
    }
    

    function getCenterPoint_1(rectangle) {
        local x = ((rectangle.getX_0()).tofloat() + ::jfdiv(((rectangle.getWidth_0()).tofloat()).tofloat(), ::PointHelper.staticGet_two()));
        local y = ((rectangle.getY_0()).tofloat() + ::jfdiv(((rectangle.getHeight_0()).tofloat()).tofloat(), ::PointHelper.staticGet_two()));
        return ::PointFactory.getInstance_2(::jd2i(x), ::jd2i(y));
    }
}


