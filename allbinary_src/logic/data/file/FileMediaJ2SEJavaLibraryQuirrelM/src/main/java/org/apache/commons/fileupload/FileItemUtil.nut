// Generated Code Do Not Modify
// package org.apache.commons.fileupload

::FileItemUtil <- class(::JObject) {
    static jclassname = "FileItemUtil";
    static jpackage = "org.apache.commons.fileupload";
    static jinterfaces = " ";
    static jclinitstate = [0, "FileItemUtil"];
    logUtil = null;
    DEFAULT_CHARSET = null;

    function initFields_FileItemUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.DEFAULT_CHARSET = "ISO-8859-1";
    }

    function jinit_FileItemUtil_0() {
        if (::FileItemUtil.jclinitstate[0] != 3) ::jclinit(::FileItemUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_FileItemUtil();
        return this;
    }
    function staticGet_instance() {
        if (::FileItemUtil.jclinitstate[0] != 3) {
            ::jclinit(::FileItemUtil);
            if (!("FileItemUtil.instance" in ::jstatic)) {
                ::jstatic["FileItemUtil.instance"] <- null;
                ::jstatic["FileItemUtil.instance"] <- ::FileItemUtil().jinit_FileItemUtil_0();
            }
        }
        return ::jstatic["FileItemUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::FileItemUtil.jclinitstate[0] != 3) ::jclinit(::FileItemUtil);
        ::jstatic["FileItemUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::FileItemUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::FileItemUtil.staticGet_instance();
    }
    

    // jquirrel overload: []
    function getString_1_jo1(byteArray) {
        return ::jnewstring(byteArray, this.DEFAULT_CHARSET);
    }
    

    // jquirrel overload: FileItemStream
    function getString_1_jo2(fileItem) {
        return ::jnewstring(this.getBytes_1(fileItem), this.DEFAULT_CHARSET);
    }

    // Quirrel: Java overloads of getString_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function getString_1(jarg0) {
        if (::jquirreloverload([jarg0], "[]")) return this.getString_1_jo1(jarg0);
        return this.getString_1_jo2(jarg0);
    }
    

    function getBytes_1(fileItem) {
        local streamUtil = ::StreamUtil.getInstance_0();
        local inputStream = null;
        local outputStream = null;
        local jthrown0 = null; local jfin0 = null; local jret0 = null;
        try {
            try {
            inputStream = fileItem.openStream_0();
            outputStream = ::ByteArrayOutputStream().jinit_ByteArrayOutputStream_0();
            if (fileItem.isFormField_0()) {
                this.logUtil.putF_3(("FileItemStream FieldName: " + ::jstr(fileItem.getFieldName_0())), this, "write()");
            } else {
                local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                stringBuffer.append_1("Uploaded File FieldName: ");
                stringBuffer.append_1(fileItem.getFieldName_0());
                stringBuffer.append_1(" name = ");
                stringBuffer.append_1(::jcall(fileItem, "getName_0"));
                this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "write()");
            }
            outputStream = streamUtil.get_3(inputStream, outputStream, ::jnewarray(16384, 0));
            { jret0 = outputStream.toByteArray_0(); jfin0 = "r:"; throw ::jfinallyjump; }
        } catch (jcaught0) {
            throw jcaught0;
        }
        } catch (jfinally0) {
            if (jfinally0 != ::jfinallyjump) jthrown0 = jfinally0;
        }
            streamUtil.close_1(outputStream);
            streamUtil.close_1(inputStream);
        if (jthrown0 != null) throw jthrown0;
        if (jfin0 != null) {
            if (jfin0 == "r:") return jret0;
        }
    }
    

    function write_2(fileItem, file) {
        fileItem.write_1(::AbFileNativeUtil.get_1(file));
    }
}


