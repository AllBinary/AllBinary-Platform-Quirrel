/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
// package org.allbinary.game.layer.geological.resources

::GeologicalResource <- class(::JObject) {
    static jclassname = "GeologicalResource";
    static jpackage = "org.allbinary.game.layer.geological.resources";
    static jinterfaces = " ";
    total = 0;
    initTotal = 0;

    function initFields_GeologicalResource() {
        this.total = 0;
        ;
    }
    

    function jinit_GeologicalResource_1(initTotal) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GeologicalResource();
        this.initTotal = initTotal;
        this.init_0();
        return this;
    }
    

    function init_0() {
        this.setTotal_1(this.initTotal);
    }
    

    function add_1(value) {
        local max = ::Integer.staticGet_MAX_VALUE();
        if ((::jint(this.getTotal_0() + value) > max)) {
            this.setTotal_1(max);
        } else {
            this.setTotal_1(::jint(this.getTotal_0() + value));
        }
    }
    

    function remove_1(value) {
        if ((::jint(this.getTotal_0() - value) < 0)) {
            this.setTotal_1(0);
        } else {
            this.setTotal_1(::jint(this.getTotal_0() - value));
        }
    }
    

    function getTotal_0() {
        return this.total;
    }
    

    function setTotal_1(total) {
        this.total = total;
    }
}


