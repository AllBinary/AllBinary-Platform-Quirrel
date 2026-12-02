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
// package org.allbinary.image.gui

::ImageJPanel <- class(::JPanel) {
    static jclassname = "ImageJPanel";
    static jpackage = "org.allbinary.image.gui";
    static jinterfaces = " ";
    logUtil = null;
    commonStrings = null;
    canvasStrings = null;
    isDrawn = false;
    bufferedImage = null;

    function initFields_ImageJPanel() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.canvasStrings = ::CanvasStrings.getInstance_0();
        this.isDrawn = false;
        ;
    }
    

    function jinit_ImageJPanel_1(bufferedImage) {
        ::JPanel.jinit_JPanel_0.call(this);
        this.initFields_ImageJPanel();
        this.initComponents_0();
        this.bufferedImage = bufferedImage;
        this.setSize_2(this.bufferedImage.getWidth_1(null), this.bufferedImage.getHeight_1(null));
        return this;
    }
    

    function paint_1(graphics) {
        if (!this.isDrawn) {
            this.logUtil.putF_3(this.commonStrings.START, this, this.canvasStrings.PAINT);
            graphics.drawImage_6(this.bufferedImage, 0, 0, this.bufferedImage.getWidth_1(null), this.bufferedImage.getHeight_1(null), null);
            this.isDrawn = true;
        }
    }
    

    function initComponents_0() {
        local layout = ::GroupLayout().jinit_GroupLayout_1(this);
        this.setLayout_1(layout);
        layout.setHorizontalGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGap_3(0, 400, ::Short.staticGet_MAX_VALUE()));
        layout.setVerticalGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGap_3(0, 300, ::Short.staticGet_MAX_VALUE()));
    }
}


