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
// package org.allbinary.logic.communication.smtp.queue

::EmailQueueFactory <- class(::JObject) {
    static jclassname = "EmailQueueFactory";
    static jpackage = "org.allbinary.logic.communication.smtp.queue";
    static jinterfaces = " ";
    static jclinitstate = [0, "EmailQueueFactory"];

    function initFields_EmailQueueFactory() {
    }
    function staticGet_emailQueueInterface() {
        if (::EmailQueueFactory.jclinitstate[0] != 3) {
            ::jclinit(::EmailQueueFactory);
            if (!("EmailQueueFactory.emailQueueInterface" in ::jstatic)) {
                ::jstatic["EmailQueueFactory.emailQueueInterface"] <- null;
                ::jstatic["EmailQueueFactory.emailQueueInterface"] <- ::BasicEmailQueue.getInstance_0();
            }
        }
        return ::jstatic["EmailQueueFactory.emailQueueInterface"];
    }
    function staticSet_emailQueueInterface(value) {
        if (::EmailQueueFactory.jclinitstate[0] != 3) ::jclinit(::EmailQueueFactory);
        ::jstatic["EmailQueueFactory.emailQueueInterface"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::EmailQueueFactory, ["emailQueueInterface"]);
    }
    

    function jinit_EmailQueueFactory_0() {
        if (::EmailQueueFactory.jclinitstate[0] != 3) ::jclinit(::EmailQueueFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_EmailQueueFactory();
        return this;
    }
    

    function getInstance_0() {
        return ::EmailQueueFactory.staticGet_emailQueueInterface();
    }
}


