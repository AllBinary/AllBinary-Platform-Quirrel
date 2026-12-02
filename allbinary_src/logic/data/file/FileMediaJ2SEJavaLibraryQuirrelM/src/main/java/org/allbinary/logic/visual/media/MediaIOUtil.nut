// Generated Code Do Not Modify
// package org.allbinary.logic.visual.media

::MediaIOUtil <- class(::JObject) {
    static jclassname = "MediaIOUtil";
    static jpackage = "org.allbinary.logic.visual.media";
    static jinterfaces = " ";

    function initFields_MediaIOUtil() {
    }

    function jinit_MediaIOUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_MediaIOUtil();
        return this;
    }
    function staticGet_instance() {
        if (!("MediaIOUtil.instance" in ::jstatic)) {
            ::jstatic["MediaIOUtil.instance"] <- null;
            ::jstatic["MediaIOUtil.instance"] <- ::MediaIOUtil().jinit_MediaIOUtil_0();
        }
        return ::jstatic["MediaIOUtil.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["MediaIOUtil.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::MediaIOUtil.staticGet_instance();
    }
    

    function getReaderFormatNames_0() {
        return ::ImageIO.getReaderFormatNames_0();
    }
    

    function getWriterFormatNames_0() {
        return ::ImageIO.getWriterFormatNames_0();
    }
}


