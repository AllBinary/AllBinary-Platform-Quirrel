/*
 * 
 * To change this license header, choose License Headers in Project Properties. 
 * To change this template file, choose Tools | Templates 
 * and open the template in the editor.  
 */
// Generated Code Do Not Modify
// package org.allbinary.media.image

::ImagePersistanceUtil <- class(::JObject) {
    static jclassname = "ImagePersistanceUtil";
    static jpackage = "org.allbinary.media.image";
    static jinterfaces = " ";
    static jclinitstate = [0, "ImagePersistanceUtil"];
    logUtil = null;
    commonStrings = null;

    function initFields_ImagePersistanceUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
    }

    function jinit_ImagePersistanceUtil_0() {
        if (::ImagePersistanceUtil.jclinitstate[0] != 3) ::jclinit(::ImagePersistanceUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ImagePersistanceUtil();
        return this;
    }
    function staticGet_instance() {
        if (::ImagePersistanceUtil.jclinitstate[0] != 3) {
            ::jclinit(::ImagePersistanceUtil);
            if (!("ImagePersistanceUtil.instance" in ::jstatic)) {
                ::jstatic["ImagePersistanceUtil.instance"] <- null;
                ::jstatic["ImagePersistanceUtil.instance"] <- ::ImagePersistanceUtil().jinit_ImagePersistanceUtil_0();
            }
        }
        return ::jstatic["ImagePersistanceUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::ImagePersistanceUtil.jclinitstate[0] != 3) ::jclinit(::ImagePersistanceUtil);
        ::jstatic["ImagePersistanceUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ImagePersistanceUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ImagePersistanceUtil.staticGet_instance();
    }
    

    function saveWithBatik_2(file, bufferedImage) {
        local batikPNGImageWriter = ::PNGImageWriter().jinit_PNGImageWriter_0();
        local fileOutputStream = ::AbFileOutputStream.createFromAbFile_1(file);
        local jthrown0 = null;
        try {
            try {
            batikPNGImageWriter.writeImage_2(bufferedImage, fileOutputStream);
        } catch (jcaught0) {
            throw jcaught0;
        }
        } catch (jfinally0) {
            jthrown0 = jfinally0;
        }
            fileOutputStream.flush_0();
            ::StreamUtil.getInstance_0().close_1(fileOutputStream);
        if (jthrown0 != null) throw jthrown0;
        this.logUtil.putF_3(("Wrote Image: " + file.getAbsolutePath_0()), this, this.commonStrings.SAVE);
    }
    

    // jquirrel overload: String BufferedImage
    function saveWithImageIO_2_jo1(filePath, bufferedImage) {
        this.saveWithImageIO_2(::File().jinit_File_1(filePath), bufferedImage);
    }
    

    // jquirrel overload: File BufferedImage
    function saveWithImageIO_2_jo2(file, bufferedImage) {
        local writer = null;
        local ios = null;
        local jthrown1 = null; local jfin1 = null; local jret1 = null;
        try {
            try {
            local iter = ::ImageIO.getImageWritersByFormatName_1("jpeg");
            if (!iter.hasNext_0()) {
                this.logUtil.putF_3("Unable to save image to jpeg file type.", this, this.commonStrings.SAVE);
                { jret1 = null; jfin1 = "r:"; throw ::jfinallyjump; }
            }
            writer = iter.next_0();
            ios = ::ImageIO.createImageOutputStream_1(file);
            writer.setOutput_1(ios);
            local iwp = writer.getDefaultWriteParam_0();
            iwp.setCompressionMode_1(::ImageWriteParam.staticGet_MODE_EXPLICIT());
            iwp.setCompressionQuality_1(::jtofloat(0.95));
            writer.write_3(null, ::IIOImage().jinit_IIOImage_3(bufferedImage, null, null), iwp);
            this.logUtil.putF_3(("Wrote Image: " + file.getAbsolutePath_0()), this, this.commonStrings.SAVE);
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.SAVE, e);
            } else {
                throw jcaught1;
            }
        }
        } catch (jfinally1) {
            if (jfinally1 != ::jfinallyjump) jthrown1 = jfinally1;
        }
            try {
                if ((ios != null)) {
                    ios.flush_0();
                    try {
                        if ((ios != null)) {
                            this.logUtil.putF_3(::jcall(ios, "toString_0"), ios, this.commonStrings.CLOSE);
                            ios.close_0();
                        }
                    } catch (jcaught3v) {
                        local jcaught3 = ::jcatch(jcaught3v);
                        if (::jinstanceof(jcaught3, "Exception")) {
                            local e = jcaught3;
                        this.logUtil.put_4(this.commonStrings.EXCEPTION, ios, this.commonStrings.CLOSE, e);
                        } else {
                            throw jcaught3;
                        }
                    }
                }
                if ((writer != null)) {
                    writer.dispose_0();
                }
            } catch (jcaught2v) {
                local jcaught2 = ::jcatch(jcaught2v);
                if (::jinstanceof(jcaught2, "IOException")) {
                    local e2 = jcaught2;
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.SAVE, e2);
                } else {
                    throw jcaught2;
                }
            }
        if (jthrown1 != null) throw jthrown1;
        if (jfin1 != null) {
            if (jfin1 == "r:") return jret1;
        }
    }

    // Quirrel: Java overloads of saveWithImageIO_2 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function saveWithImageIO_2(jarg0, jarg1) {
        if (::jquirreloverload([jarg0, jarg1], "String BufferedImage")) return this.saveWithImageIO_2_jo1(jarg0, jarg1);
        return this.saveWithImageIO_2_jo2(jarg0, jarg1);
    }
}


