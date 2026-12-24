// Generated Code Do Not Modify
// package org.allbinary.logic.visual.media

//import com.sun.imageio.plugins.common.ImageUtil;
::MediaUtil <- class(::JObject) {
    static jclassname = "MediaUtil";
    static jpackage = "org.allbinary.logic.visual.media";
    static jinterfaces = " ";
    static jclinitstate = [0, "MediaUtil"];
    logUtil = null;

    function initFields_MediaUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    function staticGet_instance() {
        if (::MediaUtil.jclinitstate[0] != 3) {
            ::jclinit(::MediaUtil);
            if (!("MediaUtil.instance" in ::jstatic)) {
                ::jstatic["MediaUtil.instance"] <- null;
                ::jstatic["MediaUtil.instance"] <- ::MediaUtil().jinit_MediaUtil_0();
            }
        }
        return ::jstatic["MediaUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::MediaUtil.jclinitstate[0] != 3) ::jclinit(::MediaUtil);
        ::jstatic["MediaUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::MediaUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::MediaUtil.staticGet_instance();
    }
    

    function jinit_MediaUtil_0() {
        if (::MediaUtil.jclinitstate[0] != 3) ::jclinit(::MediaUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_MediaUtil();
        return this;
    }
    

    function saveImageFile_6(originalImageFile, newImageFileName, category, mediaData, newWidth, newHeight) {
        if (((originalImageFile == null) || !originalImageFile.isFile_0())) {
            throw ::Exception().jinit_Exception_1("Original Image File Does Not Exist.");
        }
        local bufferedImage = ::ImageIOUtil.read_1(originalImageFile);
        if ((bufferedImage == null)) {
            throw ::Exception().jinit_Exception_1("Unable to find ImageReader for this file.");
        }
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            local hashMap = this.getImageBufferPropertyHashMap_1(bufferedImage);
            this.logUtil.putF_3(("Image Properties: " + ::jcall(hashMap, "toString_0")), this, "saveImageFile()");
        }
        local imageFile = ::AbFile.createAbFile_1((category + newImageFileName));
        imageFile.createNewFile_0();
        local imageUtil = ::ImageUtil.getInstance_0();
        local newBufferedImage = imageUtil.createBufferedImageForSave_3(bufferedImage, newWidth, newHeight);
        local isWritten = ::ImageIOUtil.write_3(newBufferedImage, ::jcall(mediaData, "getName_0"), imageFile);
        if (!isWritten) {
            throw ::Exception().jinit_Exception_1("Unable to write.");
        }
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            local commonLabels = ::CommonLabels.getInstance_0();
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1("Get Path: ");
            stringBuffer.append_1(originalImageFile.getPath_0());
            stringBuffer.append_1("\nNewImageFileName: ");
            stringBuffer.append_1(newImageFileName);
            stringBuffer.append_1("\nCategory: ");
            stringBuffer.append_1(category);
            stringBuffer.append_1("\nSave File Type: ");
            stringBuffer.append_1(::jcall(mediaData, "getName_0"));
            stringBuffer.append_1("\nNew").append_1(commonLabels.WIDTH_LABEL);
            stringBuffer.appendint_1(newWidth);
            stringBuffer.append_1("\nNew").append_1(commonLabels.HEIGHT_LABEL);
            stringBuffer.appendint_1(newHeight);
            stringBuffer.append_1("\nFile Length: ");
            stringBuffer.appendlong_1(::jcall(originalImageFile, "length_0"));
            stringBuffer.append_1("\nNew File Length: ");
            stringBuffer.appendlong_1(::jcall(imageFile, "length_0"));
            this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "saveImageFile()");
        }
    }
    

    function getImageBufferPropertyHashMap_1(bufferedImage) {
        if (::MediaUtil.jclinitstate[0] != 3) ::jclinit(::MediaUtil);
        local hashMap = ::StdUtil.getInstance_0().createHashMap_0();
        local propertyStringArray = bufferedImage.getPropertyNames_0();
        if ((propertyStringArray != null)) {
            for (local index = 0; (index < propertyStringArray.len()); index++) {
                local propertyObject = bufferedImage.getProperty_1(propertyStringArray[index]);
                hashMap.put_2(propertyStringArray[index], ::jcall(propertyObject, "toString_0"));
            }
        }
        return hashMap;
    }
}


