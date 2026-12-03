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
// package org.allbinary.business.time.modified

::TimeLastModified <- class(::Time) {
    static jclassname = "TimeLastModified";
    static jpackage = "org.allbinary.business.time.modified";
    static jinterfaces = " ";

    function initFields_TimeLastModified() {
    }
    

    // jquirrel overload: String
    function jinit_TimeLastModified_1_jo1(time) {
        ::Time.jinit_Time_1.call(this, ::Long.parseLong_1(time));
        this.initFields_TimeLastModified();
        return this;
    }
    

    // jquirrel overload: long
    function jinit_TimeLastModified_1_jo2(time) {
        ::Time.jinit_Time_1.call(this, time);
        this.initFields_TimeLastModified();
        return this;
    }

    // Quirrel: Java overloads of jinit_TimeLastModified_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function jinit_TimeLastModified_1(jarg0) {
        if (::jquirreloverload([jarg0], "String")) return this.jinit_TimeLastModified_1_jo1(jarg0);
        return this.jinit_TimeLastModified_1_jo2(jarg0);
    }
}


