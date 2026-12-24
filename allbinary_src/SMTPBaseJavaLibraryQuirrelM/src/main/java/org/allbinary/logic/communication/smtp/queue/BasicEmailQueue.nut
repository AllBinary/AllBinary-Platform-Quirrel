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

::BasicEmailQueue <- class(::BasicQueue) {
    static jclassname = "BasicEmailQueue";
    static jpackage = "org.allbinary.logic.communication.smtp.queue";
    static jinterfaces = " EmailQueueInterface ";
    static jclinitstate = [0, "BasicEmailQueue"];
    logUtil = null;

    function initFields_BasicEmailQueue() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    function staticGet_instance() {
        if (::BasicEmailQueue.jclinitstate[0] != 3) {
            ::jclinit(::BasicEmailQueue);
            if (!("BasicEmailQueue.instance" in ::jstatic)) {
                ::jstatic["BasicEmailQueue.instance"] <- null;
                ::jstatic["BasicEmailQueue.instance"] <- ::BasicEmailQueue().jinit_BasicEmailQueue_0();
            }
        }
        return ::jstatic["BasicEmailQueue.instance"];
    }
    function staticSet_instance(value) {
        if (::BasicEmailQueue.jclinitstate[0] != 3) ::jclinit(::BasicEmailQueue);
        ::jstatic["BasicEmailQueue.instance"] <- value;
        return value;
    };
    function staticGet_basicEmailQueue() {
        if (::BasicEmailQueue.jclinitstate[0] != 3) {
            ::jclinit(::BasicEmailQueue);
            if (!("BasicEmailQueue.basicEmailQueue" in ::jstatic)) {
                ::jstatic["BasicEmailQueue.basicEmailQueue"] <- null;
                ::jstatic["BasicEmailQueue.basicEmailQueue"] <- null;
            }
        }
        return ::jstatic["BasicEmailQueue.basicEmailQueue"];
    }
    function staticSet_basicEmailQueue(value) {
        if (::BasicEmailQueue.jclinitstate[0] != 3) ::jclinit(::BasicEmailQueue);
        ::jstatic["BasicEmailQueue.basicEmailQueue"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::BasicEmailQueue, ["instance", "basicEmailQueue"]);
    }
    

    function jinit_BasicEmailQueue_0() {
        if (::BasicEmailQueue.jclinitstate[0] != 3) ::jclinit(::BasicEmailQueue);
        ::BasicQueue.jinit_BasicQueue_0.call(this);
        this.initFields_BasicEmailQueue();
        return this;
    }
    

    function getInstance_0() {
        if (::BasicEmailQueue.jclinitstate[0] != 3) ::jclinit(::BasicEmailQueue);
        if ((::BasicEmailQueue.staticGet_basicEmailQueue() == null)) {
            ::BasicEmailQueue.staticSet_basicEmailQueue(::BasicEmailQueue().jinit_BasicEmailQueue_0());
        }
        return ::BasicEmailQueue.staticGet_basicEmailQueue();
    }
    

    function offer_1(emailInterface) {
        if (emailInterface != null && !::jinstanceof(emailInterface, "EmailInterface")) return ::BasicQueue.offer_1.call(this, emailInterface);
        this.offer_1(emailInterface);
        this.post_1(emailInterface);
        return true;
    }
    

    function remove_1_jEmailInterface_(emailInterface) {
        this.remove_1(emailInterface);
    }
    

    function remove_0() {
        return null;
    }
    

    function post_1(emailInterface) {
        if (this.send_1(emailInterface)) {
            this.remove_1_jEmailInterface_(emailInterface);
            this.processAllUnsent_0();
        }
    }
    

    function processAllUnsent_0() {
        local size = this.queueVector.size_0();
        for (local index = 0; (index < size); index++) {
            local emailInterface = this.queueVector.get_1(index);
            if (this.send_1(emailInterface)) {
                this.remove_1_jEmailInterface_(emailInterface);
                this.processAllUnsent_0();
            }
        }
    }
    

    function send_1(emailInterface) {
        try {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().EMAILLOGGING)) {
                this.logUtil.putF_3(("Sending: " + emailInterface.log_0()), this, "send");
            }
            ::Transport.send_1(emailInterface.getMimeMessage_0());
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().EMAILLOGGING)) {
                this.logUtil.putF_3(("Email Send Debug: " + emailInterface.getDebugInfo_0()), this, "send");
            }
            return true;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().EMAILLOGGING)) {
                this.logUtil.put_4(("Failed Email Send Debug: " + emailInterface.getDebugInfo_0()), this, "send", e);
            }
            return false;
            } else {
                throw jcaught0;
            }
        }
    }
}


