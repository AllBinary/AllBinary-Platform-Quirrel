/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.media.image

::SpriteSplitterUtil <- class(::JObject) {
    static jclassname = "SpriteSplitterUtil";
    static jpackage = "org.allbinary.media.image";
    static jinterfaces = " ";
    static jclinitstate = [0, "SpriteSplitterUtil"];
    logUtil = null;
    commonSeps = null;
    commonStrings = null;
    ANIMATIONS_LABELS = null;
    DIRECTIONAL_ANIMATIONS = null;
    HORIZONTAL_ANIMATIONS = null;
    HORIZONTAL_SPRITE = null;
    ROW_NAME = null;
    _ROW = null;

    function initFields_SpriteSplitterUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonSeps = ::CommonSeps.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.ANIMATIONS_LABELS = ["Row Total:", "Column Total:", "Column Total:", "Row Total:", "Column Total:", "Row Total:"];
        this.DIRECTIONAL_ANIMATIONS = "Directional DLRU";
        this.HORIZONTAL_ANIMATIONS = "Horizontal Animations";
        this.HORIZONTAL_SPRITE = "Horizontal A=R=Y F=C=X";
        this.ROW_NAME = ["idle", "walk", "attack", "defeat"];
        this._ROW = "_row";
    }

    function jinit_SpriteSplitterUtil_0() {
        if (::SpriteSplitterUtil.jclinitstate[0] != 3) ::jclinit(::SpriteSplitterUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_SpriteSplitterUtil();
        return this;
    }
    function staticGet_instance() {
        if (::SpriteSplitterUtil.jclinitstate[0] != 3) {
            ::jclinit(::SpriteSplitterUtil);
            if (!("SpriteSplitterUtil.instance" in ::jstatic)) {
                ::jstatic["SpriteSplitterUtil.instance"] <- null;
                ::jstatic["SpriteSplitterUtil.instance"] <- ::SpriteSplitterUtil().jinit_SpriteSplitterUtil_0();
            }
        }
        return ::jstatic["SpriteSplitterUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::SpriteSplitterUtil.jclinitstate[0] != 3) ::jclinit(::SpriteSplitterUtil);
        ::jstatic["SpriteSplitterUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::SpriteSplitterUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::SpriteSplitterUtil.staticGet_instance();
    }
    

    function process_9(imageProcessorInput, totalFrames, totalAnimations, widthReduction, heightReduction, increaseWidth, increaseHeight, spriteType, visitor) {
        local bufferedImage = null;
        local generatedBufferedImageArray = null;
        local bufferedImageArray = imageProcessorInput.getBufferedImageArray_0();
        for (local index = 0; (index < bufferedImageArray.len()); index++) {
            bufferedImage = bufferedImageArray[index];
            this.logUtil.putF_3(spriteType, this, this.commonStrings.RUN);
            if ((spriteType == this.HORIZONTAL_SPRITE)) {
                local cellHeight = (bufferedImage.getHeight_0() / totalAnimations);
                local cellWidth = (bufferedImage.getWidth_0() / totalFrames);
                local columns = totalFrames;
                local rows = totalAnimations;
                generatedBufferedImageArray = ::jnewarray2(rows, columns, null);
                this.logUtil.putF_3(((("Processing Individual Cells columns: " + ::jstr(columns)) + " rows: ") + ::jstr(rows)), this, this.commonStrings.RUN);
                this.logUtil.putF_3(((("Processing Individual Cells cellHeight: " + ::jstr(cellHeight)) + " cellWidth: ") + ::jstr(cellWidth)), this, this.commonStrings.RUN);
                local imageUtil = ::ImageUtil.getInstance_0();
                local nameEnding = null;
                local x = 0;
                local y = 0;
                for (local index2 = 0; (index2 < rows); index2++) {
                    y = ::jint(cellHeight * index2);
                    for (local index3 = 0; (index3 < columns); index3++) {
                        x = ::jint(cellWidth * index3);
                        generatedBufferedImageArray[index2][index3] = bufferedImage.getSubimage_4(::jint(x + widthReduction), ::jint(y + heightReduction), ::jint(cellWidth - (::jint(widthReduction * 2))), ::jint(cellHeight - (::jint(heightReduction * 2))));
                        if (((increaseWidth != 0) || (increaseHeight != 0))) {
                            generatedBufferedImageArray[index2][index3] = imageUtil.createBufferedImageAllowTranslate_5(generatedBufferedImageArray[index2][index3], ::jint(cellWidth + increaseWidth), ::jint(cellHeight + increaseHeight), false, true);
                        }
                        nameEnding = ::jcall(::StringMaker().jinit_StringMaker_0().appendint_1(index2).append_1(this.commonSeps.UNDERSCORE).appendint_1(index3), "toString_0");
                        visitor.visit_3(generatedBufferedImageArray[index2][index3], nameEnding, index);
                    }
                }
                this.logUtil.putF_3("Processing Rows from Cells", this, this.commonStrings.RUN);
                local imageUnifierProperties = ::ImageUnifierProperties().jinit_ImageUnifierProperties_0();
                imageUnifierProperties.setRows_1(::Integer.valueOf_1(1));
                imageUnifierProperties.setColumns_1(::Integer.valueOf_1(columns));
                local imageUnifierCell = ::ImageUnifierCell().jinit_ImageUnifierCell_2(::Integer.valueOf_1(::jint(cellWidth - (::jint(2 * widthReduction)))), ::Integer.valueOf_1(::jint(cellHeight - (::jint(2 * heightReduction)))));
                imageUnifierProperties.setImageUnifierCell_1(imageUnifierCell);
                for (local index2 = 0; (index2 < rows); index2++) {
                    y = ::jint(cellHeight * index2);
                    local tempBufferedImageArray = ::jnewarray(columns, null);
                    for (local index3 = 0; (index3 < columns); index3++) {
                        tempBufferedImageArray[index3] = generatedBufferedImageArray[index2][index3];
                        nameEnding = ::jcall(::StringMaker().jinit_StringMaker_0().appendint_1(index2).append_1(this.commonSeps.UNDERSCORE).appendint_1(1).append_1(this._ROW), "toString_0");
                    }
                    local generatedBufferedImage = ::ImageUnifierUtil.getInstance_0().getImage_2(tempBufferedImageArray, imageUnifierProperties);
                    visitor.visit_3(generatedBufferedImage, nameEnding, index);
                }
            } else if ((spriteType == this.HORIZONTAL_ANIMATIONS)) {
            } else if ((spriteType == this.DIRECTIONAL_ANIMATIONS)) {
                local totalFrames2 = 4;
                local cellHeight = (bufferedImage.getHeight_0() / totalFrames2);
                local cellWidth = (bufferedImage.getWidth_0() / totalAnimations);
                local columns = totalAnimations;
                local rows = totalFrames2;
                generatedBufferedImageArray = ::jnewarray2(rows, columns, null);
                this.logUtil.putF_3("Processing Individual Cells for each Direction", this, this.commonStrings.RUN);
                local nameEnding = null;
                local x = 0;
                local y = 0;
                for (local index2 = 0; (index2 < rows); index2++) {
                    y = ::jint(cellHeight * index2);
                    for (local index3 = 0; (index3 < columns); index3++) {
                        x = ::jint(cellWidth * index3);
                        generatedBufferedImageArray[index2][index3] = bufferedImage.getSubimage_4(::jint(x + widthReduction), ::jint(y + heightReduction), ::jint(cellWidth - (::jint(widthReduction * 2))), ::jint(cellHeight - (::jint(heightReduction * 2))));
                        if (((increaseWidth != 0) || (increaseHeight != 0))) {
                            generatedBufferedImageArray[index2][index3] = ::ImageUtil.getInstance_0().createBufferedImageAllowTranslate_5(generatedBufferedImageArray[index2][index3], ::jint(cellWidth + increaseWidth), ::jint(cellHeight + increaseHeight), false, true);
                        }
                        nameEnding = ::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.commonStrings.DIRECTION_NAME[index2]).append_1(this.commonSeps.UNDERSCORE).appendint_1(index3), "toString_0");
                        visitor.visit_3(generatedBufferedImageArray[index2][index3], nameEnding, index);
                    }
                }
                local imageUnifierProperties = ::ImageUnifierProperties().jinit_ImageUnifierProperties_0();
                imageUnifierProperties.setRows_1(::Integer.valueOf_1(1));
                imageUnifierProperties.setColumns_1(::Integer.valueOf_1(columns));
                local imageUnifierCell = ::ImageUnifierCell().jinit_ImageUnifierCell_2((::Integer.valueOf_1(::jint(cellWidth - (::jint(2 * widthReduction)))) + increaseWidth), ::Integer.valueOf_1(::jint(::jint(cellHeight - (::jint(2 * heightReduction))) + increaseHeight)));
                imageUnifierProperties.setImageUnifierCell_1(imageUnifierCell);
                this.logUtil.putF_3("Processing Rows from Cells for each Direction", this, this.commonStrings.RUN);
                for (local index2 = 0; (index2 < rows); index2++) {
                    y = ::jint(cellHeight * index2);
                    local tempBufferedImageArray = ::jnewarray(columns, null);
                    for (local index3 = 0; (index3 < columns); index3++) {
                        tempBufferedImageArray[index3] = generatedBufferedImageArray[index2][index3];
                        nameEnding = ::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.commonStrings.DIRECTION_NAME[index2]).append_1(this.commonSeps.UNDERSCORE).appendint_1(1).append_1(this._ROW), "toString_0");
                    }
                    local generatedBufferedImage = ::ImageUnifierUtil.getInstance_0().getImage_2(tempBufferedImageArray, imageUnifierProperties);
                    visitor.visit_3(generatedBufferedImage, nameEnding, index);
                }
            }
        }
    }
}


