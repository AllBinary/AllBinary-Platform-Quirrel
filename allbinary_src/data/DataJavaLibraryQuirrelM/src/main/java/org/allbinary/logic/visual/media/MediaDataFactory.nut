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
// package org.allbinary.logic.visual.media

::MediaDataFactory <- class(::JObject) {
    static jclassname = "MediaDataFactory";
    static jpackage = "org.allbinary.logic.visual.media";
    static jinterfaces = " ";
    static jclinitstate = [0, "MediaDataFactory"];
    AVI = null;
    BMP = null;
    CEL = null;
    FITS = null;
    FLI = null;
    GBR = null;
    GIF = null;
    GIH = null;
    JPG = null;
    PIX = null;
    PNG = null;
    PNM = null;
    PSD = null;
    PSP = null;
    PS = null;
    SGI = null;
    SWF = null;
    TGA = null;
    TIFF = null;
    WMF = null;

    function initFields_MediaDataFactory() {
        this.AVI = ::MediaData().jinit_MediaData_1("avi");
        this.BMP = ::MediaData().jinit_MediaData_1("bmp");
        this.CEL = ::MediaData().jinit_MediaData_1("cel");
        this.FITS = ::MediaData().jinit_MediaData_1("fits");
        this.FLI = ::MediaData().jinit_MediaData_1("fli");
        this.GBR = ::MediaData().jinit_MediaData_1("gbr");
        this.GIF = ::MediaData().jinit_MediaData_1("gif");
        this.GIH = ::MediaData().jinit_MediaData_1("gih");
        this.JPG = ::MediaData().jinit_MediaData_1("jpg");
        this.PIX = ::MediaData().jinit_MediaData_1("pix");
        this.PNG = ::MediaData().jinit_MediaData_1("png");
        this.PNM = ::MediaData().jinit_MediaData_1("pnm");
        this.PSD = ::MediaData().jinit_MediaData_1("psd");
        this.PSP = ::MediaData().jinit_MediaData_1("psp");
        this.PS = ::MediaData().jinit_MediaData_1("ps");
        this.SGI = ::MediaData().jinit_MediaData_1("SGI");
        this.SWF = ::MediaData().jinit_MediaData_1("swf");
        this.TGA = ::MediaData().jinit_MediaData_1("tga");
        this.TIFF = ::MediaData().jinit_MediaData_1("tiff");
        this.WMF = ::MediaData().jinit_MediaData_1("wmf");
    }

    function jinit_MediaDataFactory_0() {
        if (::MediaDataFactory.jclinitstate[0] != 3) ::jclinit(::MediaDataFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_MediaDataFactory();
        return this;
    }
    function staticGet_instance() {
        if (::MediaDataFactory.jclinitstate[0] != 3) {
            ::jclinit(::MediaDataFactory);
            if (!("MediaDataFactory.instance" in ::jstatic)) {
                ::jstatic["MediaDataFactory.instance"] <- null;
                ::jstatic["MediaDataFactory.instance"] <- ::MediaDataFactory().jinit_MediaDataFactory_0();
            }
        }
        return ::jstatic["MediaDataFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::MediaDataFactory.jclinitstate[0] != 3) ::jclinit(::MediaDataFactory);
        ::jstatic["MediaDataFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::MediaDataFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::MediaDataFactory.staticGet_instance();
    }
}


