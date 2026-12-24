/*
 * 
 * To change this license header, choose License Headers in Project Properties. 
 * To change this template file, choose Tools | Templates 
 * and open the template in the editor.  
 */
// Generated Code Do Not Modify
// package org.allbinary.input.automation.actions.script

::JTreeInterfaceFactory <- class(::JObject) {
    static jclassname = "JTreeInterfaceFactory";
    static jpackage = "org.allbinary.input.automation.actions.script";
    static jinterfaces = " ";
    static jclinitstate = [0, "JTreeInterfaceFactory"];
    jTreeInterface = null;

    function initFields_JTreeInterfaceFactory() {
        ;
    }

    function jinit_JTreeInterfaceFactory_0() {
        if (::JTreeInterfaceFactory.jclinitstate[0] != 3) ::jclinit(::JTreeInterfaceFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_JTreeInterfaceFactory();
        return this;
    }
    function staticGet_instance() {
        if (::JTreeInterfaceFactory.jclinitstate[0] != 3) {
            ::jclinit(::JTreeInterfaceFactory);
            if (!("JTreeInterfaceFactory.instance" in ::jstatic)) {
                ::jstatic["JTreeInterfaceFactory.instance"] <- null;
                ::jstatic["JTreeInterfaceFactory.instance"] <- ::JTreeInterfaceFactory().jinit_JTreeInterfaceFactory_0();
            }
        }
        return ::jstatic["JTreeInterfaceFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::JTreeInterfaceFactory.jclinitstate[0] != 3) ::jclinit(::JTreeInterfaceFactory);
        ::jstatic["JTreeInterfaceFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::JTreeInterfaceFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::JTreeInterfaceFactory.staticGet_instance();
    }
    

    function set_1(jTreeInterface) {
        this.jTreeInterface = jTreeInterface;
    }
    

    function getJTreeInterface_0() {
        return this.jTreeInterface;
    }
}


