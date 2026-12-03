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
// package org.allbinary.business.time.created

::TimeCreated <- class(::Time) {
    static jclassname = "TimeCreated";
    static jpackage = "org.allbinary.business.time.created";
    static jinterfaces = " ";

    function initFields_TimeCreated() {
    }
    

    // jquirrel overload: String
    function jinit_TimeCreated_1_jo1(time) {
        ::Time.jinit_Time_1.call(this, ::Long.parseLong_1(time));
        this.initFields_TimeCreated();
        return this;
    }
    

    // jquirrel overload: long
    function jinit_TimeCreated_1_jo2(time) {
        ::Time.jinit_Time_1.call(this, time);
        this.initFields_TimeCreated();
        return this;
    }

    // Quirrel: Java overloads of jinit_TimeCreated_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function jinit_TimeCreated_1(jarg0) {
        if (::jquirreloverload([jarg0], "String")) return this.jinit_TimeCreated_1_jo1(jarg0);
        return this.jinit_TimeCreated_1_jo2(jarg0);
    }
}


