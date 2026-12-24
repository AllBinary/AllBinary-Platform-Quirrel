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
// package org.allbinary.emulator.device

//TTF
::TrueTypeFontUtil <- class(::TrueTypeFontUtilBase) {
    static jclassname = "TrueTypeFontUtil";
    static jpackage = "org.allbinary.emulator.device";
    static jinterfaces = " ";
    static jclinitstate = [0, "TrueTypeFontUtil"];
    preResourceImageUtil = null;
    widthFloatArray = null;
    fontImage = null;
    widthScale = 0.0;

    function initFields_TrueTypeFontUtil() {
        this.preResourceImageUtil = ::PreResourceImageUtil.getInstance_0();
        ;
        this.fontImage = ::OpenGLESImage.staticGet_NULL_OPENGL_IMAGE();
        ;
    }
    function staticGet_instance() {
        if (::TrueTypeFontUtil.jclinitstate[0] != 3) {
            ::jclinit(::TrueTypeFontUtil);
            if (!("TrueTypeFontUtil.instance" in ::jstatic)) {
                ::jstatic["TrueTypeFontUtil.instance"] <- null;
                ::jstatic["TrueTypeFontUtil.instance"] <- ::TrueTypeFontUtil().jinit_TrueTypeFontUtil_0();
            }
        }
        return ::jstatic["TrueTypeFontUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::TrueTypeFontUtil.jclinitstate[0] != 3) ::jclinit(::TrueTypeFontUtil);
        ::jstatic["TrueTypeFontUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::TrueTypeFontUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::TrueTypeFontUtil.staticGet_instance();
    }
    

    function jinit_TrueTypeFontUtil_0() {
        if (::TrueTypeFontUtil.jclinitstate[0] != 3) ::jclinit(::TrueTypeFontUtil);
        ::TrueTypeFontUtilBase.jinit_TrueTypeFontUtilBase_1.call(this, 2);
        this.initFields_TrueTypeFontUtil();
        if (::AvianUtil.isAvian_0()) {
            this.widthFloatArray = [::jtofloat(1504.0), ::jtofloat(967.0), ::jtofloat(527.0), ::jtofloat(961.0), ::jtofloat(957.0), ::jtofloat(1087.0), ::jtofloat(920.0), ::jtofloat(954.0), ::jtofloat(973.0), ::jtofloat(961.0), ::jtofloat(955.0), ::jtofloat(1296.0), ::jtofloat(1013.0), ::jtofloat(1106.0), ::jtofloat(1167.0), ::jtofloat(815.0), ::jtofloat(815.0), ::jtofloat(1216.0), ::jtofloat(1110.0), ::jtofloat(170.0), ::jtofloat(520.0), ::jtofloat(1056.0), ::jtofloat(815.0), ::jtofloat(1448.0), ::jtofloat(1142.0), ::jtofloat(1345.0), ::jtofloat(927.0), ::jtofloat(1345.0), ::jtofloat(1030.0), ::jtofloat(920.0), ::jtofloat(1096.0), ::jtofloat(1119.0), ::jtofloat(1219.0), ::jtofloat(1841.0), ::jtofloat(1166.0), ::jtofloat(1147.0), ::jtofloat(1005.0), ::jtofloat(879.0), ::jtofloat(965.0), ::jtofloat(792.0), ::jtofloat(964.0), ::jtofloat(927.0), ::jtofloat(753.0), ::jtofloat(1034.0), ::jtofloat(916.0), ::jtofloat(196.0), ::jtofloat(469.0), ::jtofloat(877.0), ::jtofloat(166.0), ::jtofloat(1563.0), ::jtofloat(916.0), ::jtofloat(1007.0), ::jtofloat(965.0), ::jtofloat(964.0), ::jtofloat(631.0), ::jtofloat(777.0), ::jtofloat(649.0), ::jtofloat(917.0), ::jtofloat(1026.0), ::jtofloat(1548.0), ::jtofloat(993.0), ::jtofloat(1028.0), ::jtofloat(795.0), ::jtofloat(241.0), ::jtofloat(798.0), ::jtofloat(241.0), ::jtofloat(905.0), ::jtofloat(1477.0), ::jtofloat(393.0), ::jtofloat(961.0), ::jtofloat(961.0), ::jtofloat(961.0), ::jtofloat(961.0), ::jtofloat(555.0), ::jtofloat(1029.0), ::jtofloat(1010.0), ::jtofloat(1378.0), ::jtofloat(952.0), ::jtofloat(952.0), ::jtofloat(952.0), ::jtofloat(952.0), ::jtofloat(463.0), ::jtofloat(463.0), ::jtofloat(926.0), ::jtofloat(961.0), ::jtofloat(491.0), ::jtofloat(930.0), ::jtofloat(457.0), ::jtofloat(457.0), ::jtofloat(644.0), ::jtofloat(643.0), ::jtofloat(326.0), ::jtofloat(186.0), ::jtofloat(1219.0), ::jtofloat(241.0), ::jtofloat(1599.0), ::jtofloat(961.0), ::jtofloat(302.0), ::jtofloat(711.0), ::jtofloat(961.0), ::jtofloat(961.0), ::jtofloat(710.0), ::jtofloat(141.0), ::jtofloat(1504.0), ::jtofloat(1504.0), ::jtofloat(1504.0), ::jtofloat(1504.0), ::jtofloat(1504.0), ::jtofloat(1504.0), ::jtofloat(1504.0), ::jtofloat(1504.0)];
        } else {
            this.widthFloatArray = [::jtofloat(1504.0), ::jtofloat(967.0), ::jtofloat(527.0), ::jtofloat(961.0), ::jtofloat(957.0), ::jtofloat(1087.0), ::jtofloat(920.0), ::jtofloat(954.0), ::jtofloat(973.0), ::jtofloat(961.0), ::jtofloat(955.0), ::jtofloat(1296.0), ::jtofloat(1013.0), ::jtofloat(1106.0), ::jtofloat(1167.0), ::jtofloat(815.0), ::jtofloat(815.0), ::jtofloat(1216.0), ::jtofloat(1110.0), ::jtofloat(170.0), ::jtofloat(520.0), ::jtofloat(1056.0), ::jtofloat(815.0), ::jtofloat(1448.0), ::jtofloat(1142.0), ::jtofloat(1345.0), ::jtofloat(927.0), ::jtofloat(1345.0), ::jtofloat(1030.0), ::jtofloat(920.0), ::jtofloat(1096.0), ::jtofloat(1119.0), ::jtofloat(1219.0), ::jtofloat(1841.0), ::jtofloat(1166.0), ::jtofloat(1147.0), ::jtofloat(1005.0), ::jtofloat(879.0), ::jtofloat(965.0), ::jtofloat(792.0), ::jtofloat(964.0), ::jtofloat(927.0), ::jtofloat(753.0), ::jtofloat(1034.0), ::jtofloat(916.0), ::jtofloat(196.0), ::jtofloat(469.0), ::jtofloat(877.0), ::jtofloat(166.0), ::jtofloat(1563.0), ::jtofloat(916.0), ::jtofloat(1007.0), ::jtofloat(965.0), ::jtofloat(964.0), ::jtofloat(631.0), ::jtofloat(777.0), ::jtofloat(649.0), ::jtofloat(917.0), ::jtofloat(1026.0), ::jtofloat(1548.0), ::jtofloat(993.0), ::jtofloat(1028.0), ::jtofloat(795.0), ::jtofloat(241.0), ::jtofloat(798.0), ::jtofloat(241.0), ::jtofloat(905.0), ::jtofloat(1477.0), ::jtofloat(393.0), ::jtofloat(961.0), ::jtofloat(555.0), ::jtofloat(1029.0), ::jtofloat(1010.0), ::jtofloat(1378.0), ::jtofloat(952.0), ::jtofloat(463.0), ::jtofloat(463.0), ::jtofloat(926.0), ::jtofloat(961.0), ::jtofloat(491.0), ::jtofloat(930.0), ::jtofloat(457.0), ::jtofloat(457.0), ::jtofloat(644.0), ::jtofloat(643.0), ::jtofloat(326.0), ::jtofloat(186.0), ::jtofloat(1219.0), ::jtofloat(241.0), ::jtofloat(1599.0), ::jtofloat(961.0), ::jtofloat(302.0), ::jtofloat(711.0), ::jtofloat(961.0), ::jtofloat(961.0), ::jtofloat(710.0), ::jtofloat(141.0), ::jtofloat(1504.0), ::jtofloat(1504.0)];
        }
        this.widthScale = (((this.scale == 2)) ? ::jtofloat(1.2) : ::jtofloat(1.0));
        return this;
    }
    

    function getFontBitmapGL_4(gl, filename, cellSize, basicColor) {
        try {
            if ((this.fontImage == ::OpenGLESImage.staticGet_NULL_OPENGL_IMAGE())) {
                local canvasStrings = ::CanvasStrings.getInstance_0();
                local openGLCapabilities = ::OpenGLCapabilities.getInstance_0();
                if ((openGLCapabilities.isTextureSizeValid_1(1024) && (this.scale == 2))) {
                    local FONT_ATLAS_1024 = "/font_1024.png";
                    local image = ::Image.createImageFromInputStream_1(::jcall(::ResourceUtil.getInstance_0(), "getResourceAsStream_1", FONT_ATLAS_1024));
                    image.setName_1(canvasStrings.FONT_ATLAS);
                    this.fontImage = this.preResourceImageUtil.encapsulate_1(image);
                } else if (openGLCapabilities.isTextureSizeValid_1(512)) {
                    local FONT_ATLAS_512 = "/font_512.png";
                    local image = ::Image.createImageFromInputStream_1(::jcall(::ResourceUtil.getInstance_0(), "getResourceAsStream_1", FONT_ATLAS_512));
                    image.setName_1(canvasStrings.FONT_ATLAS);
                    this.fontImage = this.preResourceImageUtil.encapsulate_1(image);
                } else {
                    local FONT_ATLAS_512 = "/font_512.png";
                    local image = ::Image.createImageFromInputStream_1(::jcall(::ResourceUtil.getInstance_0(), "getResourceAsStream_1", FONT_ATLAS_512));
                    image.setName_1(canvasStrings.FONT_ATLAS);
                    this.fontImage = this.preResourceImageUtil.encapsulate_1(image);
                }
                return this.fontImage;
            } else {
                return this.fontImage;
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            ::PreLogUtil.putOE_4(commonStrings.EXCEPTION, this, commonStrings.EXCEPTION, e);
            throw ::RuntimeException().jinit_RuntimeException_0();
            } else {
                throw jcaught0;
            }
        }
    }
    

    function saveFontAtlasAsFile_0() {
        local image = this.getFontBitmap_3(null, this.cellSize, ::BasicColorFactory.getInstance_0().WHITE);
        local imageLoader = ::ImageLoader().jinit_ImageLoader_0();
        local width = image.getWidth_0();
        local height = image.getHeight_0();
        local pixels = ::jnewarray(::jint(width * height), 0);
        image.getRGB_7(pixels, 0, width, 0, 0, width, height);
        local imageData = ::ImageData().jinit_ImageData_4(width, height, 32, ::PaletteData().jinit_PaletteData_3(0xFF0000, 0xFF00, 0xFF));
        for (local index = 0; (index < pixels.len()); index++) {
            pixels[index] = (pixels[index] & 0xFFFFFF);
        }
        for (local row = 0; (row < height); row++) {
            imageData.setPixels_5(0, row, width, pixels, ::jint(row * width));
        }
        imageData.transparentPixel = imageData.getPixel_2(0, 0);
        imageLoader.data = [imageData];
        imageLoader.save_2((::CommonSeps.getInstance_0().PERIOD + ::CanvasStrings.getInstance_0().FONT_ATLAS), ::SWT.staticGet_IMAGE_PNG());
    }
    

    function getFontBitmap_3(filename, cellSize, basicColor) {
        local cellsPerRow2 = (this.CELLS_PER_ROW * 2);
        local cellsPerRow3 = (this.CELLS_PER_ROW * 3);
        local cellsPerRow4 = (this.CELLS_PER_ROW * 4);
        local cellsPerRow5 = (this.CELLS_PER_ROW * 5);
        local cellsPerRow6 = (this.CELLS_PER_ROW * 6);
        local cellsPerRow7 = (this.CELLS_PER_ROW * 7);
        local image = ::Image.createImage_2(this.textureSize, this.textureSize);
        local graphics = image.getGraphics_0();
        graphics.setColor_1(::jcall(basicColor, "intValue_0"));
        local biggestHeight = 0;
        local bounds = ::Rectangle().jinit_Rectangle_3(::PointFactory.getInstance_0().createXY_2(0, 0), cellSize, cellSize);
        local x = 0;
        local y = 0;
        for (local index = 0; (index < this.size); index++) {
            this.characterArray[0] = ::jcall(this.pattern, "charAt_1", index);
            this._characterWidth[index] = bounds.getMaxX_0();
            if ((::jint(bounds.getMaxY_0() - bounds.getPoint_0().getX_0()) > biggestHeight)) {
                biggestHeight = ::jint(bounds.getMaxY_0() - bounds.getPoint_0().getX_0());
            }
            x = (((index % this.CELLS_PER_ROW)) * cellSize);
            x = ::jint(x + ((cellSize >> (1 & 31))));
            x = ::jint(x - ((this._characterWidth[index] >> 1)));
            y = ::jint(-((cellSize >> (1 & 31))));
            if ((index >= this.CELLS_PER_ROW)) {
                y = ::jint(y + cellSize);
            }
            if ((index >= cellsPerRow2)) {
                y = ::jint(y + cellSize);
            }
            if ((index >= cellsPerRow3)) {
                y = ::jint(y + cellSize);
            }
            if ((index >= cellsPerRow4)) {
                y = ::jint(y + cellSize);
            }
            if ((index >= cellsPerRow5)) {
                y = ::jint(y + cellSize);
            }
            if ((index >= cellsPerRow6)) {
                y = ::jint(y + cellSize);
            }
            if ((index >= cellsPerRow7)) {
                y = ::jint(y + cellSize);
            }
            y = ::jint(y + cellSize);
            y = ::jint(y - ((cellSize >> (2 & 31))));
            graphics.drawChar_4(this.characterArray[0], x, y, 0);
        }
        return image;
    }
    

    function getFontWidths_2(filename, fontSize) {
        local commonStrings = ::CommonStrings.getInstance_0();
        for (local index = 0; (index < this.size); index++) {
            this.characterArray[0] = ::jcall(this.pattern, "charAt_1", index);
            if ((this.characterArray[0] == ' ')) {
                this._characterWidth[index] = ((fontSize / 4));
            } else {
                local shortPatternIndex = ::jcall(this.shortPattern, "indexOf_1", this.characterArray[0]);
                local w = ::jint(::jd2i((::jtofloat((this.widthFloatArray[shortPatternIndex] / (75.0).tofloat())))) + 19);
                this._characterWidth[index] = w;
                if (((this.characterArray[0] == '.') || (this.characterArray[0] == '1'))) {
                    this._characterWidth[index] = (this._characterWidth[index] + 4);
                }
                if (((this.characterArray[0] >= 'a') && (this.characterArray[0] < 'k'))) {
                    this._characterWidth[index] = (this._characterWidth[index] - 2);
                }
                if (((this.characterArray[0] >= 'k') && (this.characterArray[0] < 'v'))) {
                    this._characterWidth[index] = (this._characterWidth[index] - 4);
                }
                if (((this.characterArray[0] >= 'v') && (this.characterArray[0] < 'z'))) {
                    this._characterWidth[index] = (this._characterWidth[index] - 8);
                }
                if ((this.characterArray[0] == 'D')) {
                    this._characterWidth[index] = (this._characterWidth[index] - 4);
                }
                if (((this.characterArray[0] >= 'A') && (this.characterArray[0] <= 'Z'))) {
                    this._characterWidth[index] = (this._characterWidth[index] - 2);
                }
            }
            this._characterWidth[index] = ::jint(((this._characterWidth[index] * this.widthScale)));
        }
        return this._characterWidth;
    }
}


