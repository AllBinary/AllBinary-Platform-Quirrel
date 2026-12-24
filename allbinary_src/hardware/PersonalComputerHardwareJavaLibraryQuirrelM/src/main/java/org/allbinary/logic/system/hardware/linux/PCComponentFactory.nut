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
// package org.allbinary.logic.system.hardware.linux

::PCComponentFactory <- class(::JObject) {
    static jclassname = "PCComponentFactory";
    static jpackage = "org.allbinary.logic.system.hardware.linux";
    static jinterfaces = " ";
    static jclinitstate = [0, "PCComponentFactory"];
    logUtil = null;
    componentFactory = null;

    function initFields_PCComponentFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.componentFactory = ::ComponentFactory.getInstance_0();
    }
    function staticGet_instance() {
        if (::PCComponentFactory.jclinitstate[0] != 3) {
            ::jclinit(::PCComponentFactory);
            if (!("PCComponentFactory.instance" in ::jstatic)) {
                ::jstatic["PCComponentFactory.instance"] <- null;
                ::jstatic["PCComponentFactory.instance"] <- ::PCComponentFactory().jinit_PCComponentFactory_0();
            }
        }
        return ::jstatic["PCComponentFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::PCComponentFactory.jclinitstate[0] != 3) ::jclinit(::PCComponentFactory);
        ::jstatic["PCComponentFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::PCComponentFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::PCComponentFactory.staticGet_instance();
    }
    

    function jinit_PCComponentFactory_0() {
        if (::PCComponentFactory.jclinitstate[0] != 3) ::jclinit(::PCComponentFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PCComponentFactory();
        return this;
    }
    

    function getInstance_2(component, componentData) {
        try {
            if ((component != null)) {
                if ((::jcall(component, "compareTo_1", ::jcall(this.componentFactory.ETHERNET, "toString_0")) == 0)) {
                    return ::Ethernet().jinit_Ethernet_1(componentData);
                } else if ((::jcall(component, "compareTo_1", ::jcall(this.componentFactory.BRIDGE, "toString_0")) == 0)) {
                    return ::Bridge().jinit_Bridge_1(componentData);
                } else if ((::jcall(component, "compareTo_1", ::jcall(this.componentFactory.IDE, "toString_0")) == 0)) {
                    return ::HardDriveController().jinit_HardDriveController_1(componentData);
                } else if ((::jcall(component, "compareTo_1", ::jcall(this.componentFactory.MULTIMEDIA, "toString_0")) == 0)) {
                    return ::Media().jinit_Media_1(componentData);
                } else if ((::jcall(component, "compareTo_1", ::jcall(this.componentFactory.SCSI, "toString_0")) == 0)) {
                    return ::HardDriveController().jinit_HardDriveController_1(componentData);
                } else if ((::jcall(component, "compareTo_1", ::jcall(this.componentFactory.USB, "toString_0")) == 0)) {
                    return ::Usb().jinit_Usb_1(componentData);
                } else if ((::jcall(component, "compareTo_1", ::jcall(this.componentFactory.VGA, "toString_0")) == 0)) {
                    return ::Video().jinit_Video_1(componentData);
                } else if ((::jcall(component, "compareTo_1", ::jcall(this.componentFactory.PCI, "toString_0")) == 0)) {
                    return ::PCI().jinit_PCI_1(componentData);
                }
            }
            return ::Unknown().jinit_Unknown_1(componentData);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().FACTORYERROR)) {
                this.logUtil.put_4(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e);
            }
            return ::Unknown().jinit_Unknown_1(commonStrings.EXCEPTION);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function getComponentType_1(component) {
        if ((::jcall(component, "indexOf_1", ::jcall(this.componentFactory.ETHERNET, "toString_0")) >= 0)) {
            return ::jcall(this.componentFactory.ETHERNET, "toString_0");
        } else if ((::jcall(component, "indexOf_1", ::jcall(this.componentFactory.BRIDGE, "toString_0")) >= 0)) {
            return ::jcall(this.componentFactory.BRIDGE, "toString_0");
        } else if ((::jcall(component, "indexOf_1", ::jcall(this.componentFactory.IDE, "toString_0")) >= 0)) {
            return ::jcall(this.componentFactory.IDE, "toString_0");
        } else if ((::jcall(component, "indexOf_1", ::jcall(this.componentFactory.MULTIMEDIA, "toString_0")) >= 0)) {
            return ::jcall(this.componentFactory.MULTIMEDIA, "toString_0");
        } else if ((::jcall(component, "indexOf_1", ::jcall(this.componentFactory.SCSI, "toString_0")) >= 0)) {
            return ::jcall(this.componentFactory.SCSI, "toString_0");
        } else if ((::jcall(component, "indexOf_1", ::jcall(this.componentFactory.USB, "toString_0")) >= 0)) {
            return ::jcall(this.componentFactory.USB, "toString_0");
        } else if ((::jcall(component, "indexOf_1", ::jcall(this.componentFactory.VGA, "toString_0")) >= 0)) {
            return ::jcall(this.componentFactory.VGA, "toString_0");
        } else if ((::jcall(component, "compareTo_1", ::jcall(this.componentFactory.PCI, "toString_0")) == 0)) {
            return ::jcall(this.componentFactory.PCI, "toString_0");
        }
        return ::jcall(this.componentFactory.UNKNOWN, "toString_0");
    }
}


