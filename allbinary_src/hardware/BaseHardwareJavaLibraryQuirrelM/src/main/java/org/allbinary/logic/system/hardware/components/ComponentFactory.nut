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
// package org.allbinary.logic.system.hardware.components

::ComponentFactory <- class(::JObject) {
    static jclassname = "ComponentFactory";
    static jpackage = "org.allbinary.logic.system.hardware.components";
    static jinterfaces = " ";
    static jclinitstate = [0, "ComponentFactory"];
    VGA = null;
    IDE = null;
    SCSI = null;
    BRIDGE = null;
    ETHERNET = null;
    USB = null;
    MULTIMEDIA = null;
    PCI = null;
    RAID = null;
    SMBUS = null;
    PIC = null;
    Class = null;
    UNKNOWN = null;

    function initFields_ComponentFactory() {
        this.VGA = ::Component().jinit_Component_1("VGA");
        this.IDE = ::Component().jinit_Component_1("IDE");
        this.SCSI = ::Component().jinit_Component_1("SCSI");
        this.BRIDGE = ::Component().jinit_Component_1("bridge");
        this.ETHERNET = ::Component().jinit_Component_1("Ethernet");
        this.USB = ::Component().jinit_Component_1("USB");
        this.MULTIMEDIA = ::Component().jinit_Component_1("Multimedia");
        this.PCI = ::Component().jinit_Component_1("PCI");
        this.RAID = ::Component().jinit_Component_1("RAID");
        this.SMBUS = ::Component().jinit_Component_1("SMBus");
        this.PIC = ::Component().jinit_Component_1("PIC");
        this.Class = ::Component().jinit_Component_1("Class");
        this.UNKNOWN = ::Component().jinit_Component_1(::CommonStrings.getInstance_0().UNKNOWN);
    }

    function jinit_ComponentFactory_0() {
        if (::ComponentFactory.jclinitstate[0] != 3) ::jclinit(::ComponentFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ComponentFactory();
        return this;
    }
    function staticGet_instance() {
        if (::ComponentFactory.jclinitstate[0] != 3) {
            ::jclinit(::ComponentFactory);
            if (!("ComponentFactory.instance" in ::jstatic)) {
                ::jstatic["ComponentFactory.instance"] <- null;
                ::jstatic["ComponentFactory.instance"] <- ::ComponentFactory().jinit_ComponentFactory_0();
            }
        }
        return ::jstatic["ComponentFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::ComponentFactory.jclinitstate[0] != 3) ::jclinit(::ComponentFactory);
        ::jstatic["ComponentFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ComponentFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ComponentFactory.staticGet_instance();
    }
}


