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
// package org.allbinary.thread

//This is mainly for network communications.
::ImageThreadPool <- class(::ThreadPool) {
    static jclassname = "ImageThreadPool";
    static jpackage = "org.allbinary.thread";
    static jinterfaces = " ";
    static jclinitstate = [0, "ImageThreadPool"];
    logUtil = null;

    function initFields_ImageThreadPool() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    function staticGet_instance() {
        if (::ImageThreadPool.jclinitstate[0] != 3) {
            ::jclinit(::ImageThreadPool);
            if (!("ImageThreadPool.instance" in ::jstatic)) {
                ::jstatic["ImageThreadPool.instance"] <- null;
                ::jstatic["ImageThreadPool.instance"] <- ::ImageThreadPool().jinit_ImageThreadPool_3("ImageLoader", 1, ::ThreadPool.staticGet_NORMAL_PRIORITY());
            }
        }
        return ::jstatic["ImageThreadPool.instance"];
    }
    function staticSet_instance(value) {
        if (::ImageThreadPool.jclinitstate[0] != 3) ::jclinit(::ImageThreadPool);
        ::jstatic["ImageThreadPool.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ImageThreadPool, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ImageThreadPool.staticGet_instance();
    }
    

    function jinit_ImageThreadPool_3(poolName, numThreads, priority) {
        if (::ImageThreadPool.jclinitstate[0] != 3) ::jclinit(::ImageThreadPool);
        ::ThreadPool.jinit_ThreadPool_3.call(this, poolName, numThreads, priority);
        this.initFields_ImageThreadPool();
        return this;
    }
    

    function runTask_1(task) {
        ::ThreadPool.runTask_1.call(this, task);
    }
    

    function startTask_1(task) {
    }
    

    function completedTask_1(task) {
    }
}


