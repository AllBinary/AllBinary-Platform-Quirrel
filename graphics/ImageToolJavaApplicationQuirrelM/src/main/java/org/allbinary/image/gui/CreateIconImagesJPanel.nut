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
// package org.allbinary.image.gui

::CreateIconImagesJPanel <- class(::JPanel) {
    static jclassname = "CreateIconImagesJPanel";
    static jpackage = "org.allbinary.image.gui";
    static jinterfaces = " ImageProcessorInputCompositeInterface ";
    logUtil = null;
    commonStrings = null;
    imageProcessorInput = null;
    aboveJButton = null;

    function initFields_CreateIconImagesJPanel() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        ;
        ;
    }
    

    function jinit_CreateIconImagesJPanel_1(imageProcessorInput) {
        ::JPanel.jinit_JPanel_0.call(this);
        this.initFields_CreateIconImagesJPanel();
        this.initComponents_0();
        this.imageProcessorInput = imageProcessorInput;
        local numberStringArray = ::jnewarray(101, null);
        numberStringArray[0] = ::Integer.toString_1(::jint(-1));
        for (local index = 1; (index < 100); index++) {
            numberStringArray[index] = ::Integer.toString_1(index);
        }
        local araster = this.imageProcessorInput.getBufferedImageArray_0()[0].getAlphaRaster_0();
        if ((araster == null)) {
            ::System.staticGet_out().println_1("there is no Alpha channel!!!!!!!!!");
        } else {
            ::System.staticGet_out().println_1("Alpha channel found !");
        }
        return this;
    }
    

    function process_0() {
        ::CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_process_1().jinit_CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_process_1_1(this).start_0();
    }
    

    function getImageProcessorInput_0() {
        return this.imageProcessorInput;
    }
    

    function setImageProcessorInput_1(imageProcessorInput) {
        this.imageProcessorInput = imageProcessorInput;
    }
    

    function initComponents_0() {
        this.aboveJButton = ::JButton().jinit_JButton_0();
        this.aboveJButton.setText_1("Process");
        this.aboveJButton.addActionListener_1(::CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_initComponents_1().jinit_CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_initComponents_1_1(this));
        local layout = ::GroupLayout().jinit_GroupLayout_1(this);
        this.setLayout_1(layout);
        layout.setHorizontalGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(layout.createSequentialGroup_0().addComponent_1(this.aboveJButton).addGap_3(0, 335, ::Short.staticGet_MAX_VALUE())));
        layout.setVerticalGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(layout.createSequentialGroup_0().addContainerGap_0().addComponent_1(this.aboveJButton).addContainerGap_2(286, ::Short.staticGet_MAX_VALUE())));
    }
    

    function aboveJButtonActionPerformed_1(evt) {
        this.process_0();
    }
}

::CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_process_1 <- class(::Thread) {
    static jclassname = "CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_process_1";
    static jpackage = "org.allbinary.image.gui";
    static jinterfaces = " ";
    jouter = null;

    function initFields_CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_process_1() {
            ;
    }
        

        function jinit_CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_process_1_1(jouter) {
            ::Thread.jinit_Thread_0.call(this);
            this.initFields_CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_process_1();
            this.jouter = jouter;
            return this;
        }
        

        function run_0() {
            local logUtil = ::LogUtil.getInstance_0();
            try {
                local imageUtil = ::ImageUtil.getInstance_0();
                local stringMaker = ::StringMaker().jinit_StringMaker_0();
                local imageProcessorInput = this.jouter.getImageProcessorInput_0();
                local files = imageProcessorInput.getFiles_0();
                local iconWidthList = ::BasicArrayListD().jinit_BasicArrayListD_0();
                local iconHeightList = ::BasicArrayListD().jinit_BasicArrayListD_0();
                iconWidthList.add_1(864);
                iconHeightList.add_1(864);
                local ANDROID = "android-icon-";
                local IOS = "ios-icon-";
                local size = iconWidthList.size_0();
                local width = 0;
                local height = 0;
                for (local index2 = 0; (index2 < size); index2++) {
                    width = ::jcall((iconWidthList.get_1(index2)), "intValue_0");
                    height = ::jcall((iconHeightList.get_1(index2)), "intValue_0");
                    local generatedBufferedImageArray = imageUtil.createBufferedImage3_4(imageProcessorInput.getBufferedImageArray_0(), width, height, true);
                    local imagePersistanceUtil = ::ImagePersistanceUtil.getInstance_0();
                    for (local index = 0; (index < generatedBufferedImageArray.len()); index++) {
                        local filePath = files[index].getAbsolutePath_0();
                        local endIndex = ::jcall(filePath, "lastIndexOf_1", '\\');
                        local path = ::jcall(filePath, "substring_2", 0, ::jint(endIndex + 1));
                        stringMaker.delete_2(0, ::jcall(stringMaker, "length_0"));
                        stringMaker.append_1(path).append_1(ANDROID).appendint_1(width).append_1(::CanvasStrings.getInstance_0()._PNG);
                        local newFilePath = ::jcall(stringMaker, "toString_0");
                        imagePersistanceUtil.saveWithBatik_2(::AbFile.createAbFile_1(newFilePath), generatedBufferedImageArray[index]);
                        stringMaker.delete_2(0, ::jcall(stringMaker, "length_0"));
                        stringMaker.append_1(path).append_1(IOS).appendint_1(width).append_1(::CanvasStrings.getInstance_0()._PNG);
                        newFilePath = ::jcall(stringMaker, "toString_0");
                        imagePersistanceUtil.saveWithBatik_2(::AbFile.createAbFile_1(newFilePath), generatedBufferedImageArray[index]);
                    }
                }
                this.jouter.getParent_0().repaint_0();
            } catch (jcaught0v) {
                local jcaught0 = ::jcatch(jcaught0v);
                if (::jinstanceof(jcaught0, "Exception")) {
                    local e = jcaught0;
                logUtil.put_4(this.jouter.commonStrings.EXCEPTION, this, this.jouter.commonStrings.RUN, e);
                } else {
                    throw jcaught0;
                }
            }
        }
}

::CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_initComponents_1 <- class(::JObject) {
    static jclassname = "CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_initComponents_1";
    static jpackage = "org.allbinary.image.gui";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_initComponents_1() {
            ;
    }
        

        function jinit_CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_initComponents_1_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_CreateIconImagesJPanel_CreateIconImagesJPanel_Anon_initComponents_1();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.aboveJButtonActionPerformed_1(evt);
        }
}


