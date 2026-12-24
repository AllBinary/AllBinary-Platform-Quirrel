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
// package org.allbinary.business.context.modules.storefront

::StoreFrontData <- class(::JObject) {
    static jclassname = "StoreFrontData";
    static jpackage = "org.allbinary.business.context.modules.storefront";
    static jinterfaces = " ";
    static jclinitstate = [0, "StoreFrontData"];
    CANCEL = null;
    SELECT = null;
    INSTALL = null;
    INSTALL_COMPLETE = null;
    NAME = null;
    CURRENTHOSTNAME = null;
    CURRENTHOSTNAMEPATH = null;
    CURRENTHOMEHOSTNAME = null;
    CURRENTHOMEHOSTNAMEPATH = null;
    HOMEHOSTNAME = null;
    HOMEHOSTNAMEPATH = null;
    HOSTNAME = null;
    HOSTNAMEPATH = null;
    TESTHOMEHOSTNAME = null;
    TESTHOMEHOSTNAMEPATH = null;
    TESTHOSTNAME = null;
    TESTHOSTNAMEPATH = null;
    IMAGEPATH = null;
    STATICPATH = null;
    CATEGORYPATH = null;
    INVENTORYCONTROL = null;
    CONFIGURATION = null;
    SUBSTORES = null;
    TAGLOCATION = null;
    PACKAGELOCATION = null;
    FTP = null;
    FTPPATH = null;
    FTPUSERNAME = null;
    FTPPASSWORD = null;
    TESTFTP = null;
    TESTFTPPATH = null;
    TESTFTPUSERNAME = null;
    TESTFTPPASSWORD = null;
    SELECTSTORENAME = null;

    function initFields_StoreFrontData() {
        this.CANCEL = "Cancel Store Front";
        this.SELECT = "Select Store Front";
        this.INSTALL = "Install Store Front";
        this.INSTALL_COMPLETE = "Install Store Front Complete";
        this.NAME = "STOREFRONT_NAME";
        this.CURRENTHOSTNAME = "STOREFRONT_CURRENTHOSTNAME";
        this.CURRENTHOSTNAMEPATH = "STOREFRONT_CURRENTHOSTNAMEPATH";
        this.CURRENTHOMEHOSTNAME = "STOREFRONT_CURRENTHOMEHOSTNAME";
        this.CURRENTHOMEHOSTNAMEPATH = "STOREFRONT_CURRENTHOMEHOSTNAMEPATH";
        this.HOMEHOSTNAME = "STOREFRONT_HOMEHOSTNAME";
        this.HOMEHOSTNAMEPATH = "STOREFRONT_HOMEHOSTNAMEPATH";
        this.HOSTNAME = "STOREFRONT_HOSTNAME";
        this.HOSTNAMEPATH = "STOREFRONT_HOSTNAMEPATH";
        this.TESTHOMEHOSTNAME = "STOREFRONT_TESTHOMEHOSTNAME";
        this.TESTHOMEHOSTNAMEPATH = "STOREFRONT_TESTHOMEHOSTNAMEPATH";
        this.TESTHOSTNAME = "STOREFRONT_TESTHOSTNAME";
        this.TESTHOSTNAMEPATH = "STOREFRONT_TESTHOSTNAMEPATH";
        this.IMAGEPATH = "STOREFRONT_IMAGEPATH";
        this.STATICPATH = "STOREFRONT_STATICPATH";
        this.CATEGORYPATH = "STOREFRONT_CATEGORYPATH";
        this.INVENTORYCONTROL = "STOREFRONT_INVENTORYCONTROL";
        this.CONFIGURATION = "STOREFRONT_CONFIGURATION";
        this.SUBSTORES = "STOREFRONT_SUBSTORES";
        this.TAGLOCATION = "STOREFRONT_TAGLOCATION";
        this.PACKAGELOCATION = "STOREFRONT_PACKAGELOCATION";
        this.FTP = "STOREFRONT_FTP";
        this.FTPPATH = "STOREFRONT_FTPPATH";
        this.FTPUSERNAME = "STOREFRONT_FTPUSERNAME";
        this.FTPPASSWORD = "STOREFRONT_FTPPASSWORD";
        this.TESTFTP = "STOREFRONT_TESTFTP";
        this.TESTFTPPATH = "STOREFRONT_TESTFTPPATH";
        this.TESTFTPUSERNAME = "STOREFRONT_TESTFTPUSERNAME";
        this.TESTFTPPASSWORD = "STOREFRONT_TESTFTPPASSWORD";
        this.SELECTSTORENAME = "STOREFRONT_SELECTSTORENAME";
    }

    function jinit_StoreFrontData_0() {
        if (::StoreFrontData.jclinitstate[0] != 3) ::jclinit(::StoreFrontData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_StoreFrontData();
        return this;
    }
    function staticGet_instance() {
        if (::StoreFrontData.jclinitstate[0] != 3) {
            ::jclinit(::StoreFrontData);
            if (!("StoreFrontData.instance" in ::jstatic)) {
                ::jstatic["StoreFrontData.instance"] <- null;
                ::jstatic["StoreFrontData.instance"] <- ::StoreFrontData().jinit_StoreFrontData_0();
            }
        }
        return ::jstatic["StoreFrontData.instance"];
    }
    function staticSet_instance(value) {
        if (::StoreFrontData.jclinitstate[0] != 3) ::jclinit(::StoreFrontData);
        ::jstatic["StoreFrontData.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::StoreFrontData, ["instance"]);
    }
    

    function getInstance_0() {
        return ::StoreFrontData.staticGet_instance();
    }
}


