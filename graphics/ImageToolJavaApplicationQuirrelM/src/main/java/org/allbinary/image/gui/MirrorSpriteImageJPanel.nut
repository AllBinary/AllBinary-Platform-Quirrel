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

::MirrorSpriteImageJPanel <- class(::JPanel) {
    static jclassname = "MirrorSpriteImageJPanel";
    static jpackage = "org.allbinary.image.gui";
    static jinterfaces = " ImageProcessorInputCompositeInterface ";
    logUtil = null;
    commonStrings = null;
    imageStrings = null;
    imageProcessorInput = null;
    result = null;
    generateJButton = null;
    horizontalJCheckBox = null;
    imageHeightIsFrameSizeJCheckBox = null;
    jLabel2 = null;
    jLayeredPane1 = null;
    jPanel1 = null;
    jPanel2 = null;
    jPanel3 = null;
    verticleJCheckBox = null;
    writeOverOriginalJCheckBox = null;

    function initFields_MirrorSpriteImageJPanel() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.imageStrings = ::ImageStrings.getInstance_0();
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
    }
    

    function jinit_MirrorSpriteImageJPanel_1(imageProcessorInput) {
        ::JPanel.jinit_JPanel_0.call(this);
        this.initFields_MirrorSpriteImageJPanel();
        this.logUtil.putF_3("Starting", this, this.commonStrings.CONSTRUCTOR);
        this.initComponents_0();
        this.imageProcessorInput = imageProcessorInput;
        return this;
    }
    

    function process_0() {
        ::MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_process_1().jinit_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_process_1_1(this).start_0();
    }
    

    function initComponents_0() {
        this.jLayeredPane1 = ::JLayeredPane().jinit_JLayeredPane_0();
        this.jPanel1 = ::MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_1().jinit_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_1_1(this);
        this.jPanel2 = ::JPanel().jinit_JPanel_0();
        this.imageHeightIsFrameSizeJCheckBox = ::JCheckBox().jinit_JCheckBox_0();
        this.horizontalJCheckBox = ::JCheckBox().jinit_JCheckBox_0();
        this.verticleJCheckBox = ::JCheckBox().jinit_JCheckBox_0();
        this.writeOverOriginalJCheckBox = ::JCheckBox().jinit_JCheckBox_0();
        this.generateJButton = ::JButton().jinit_JButton_0();
        this.jPanel3 = ::JPanel().jinit_JPanel_0();
        this.jLabel2 = ::JLabel().jinit_JLabel_0();
        local jPanel1Layout = ::GroupLayout().jinit_GroupLayout_1(this.jPanel1);
        this.jPanel1.setLayout_1(jPanel1Layout);
        jPanel1Layout.setHorizontalGroup_1(jPanel1Layout.createParallelGroup_1(::GroupLayout.staticGet_LEADING()).add_3(0, 507, ::Short.staticGet_MAX_VALUE()));
        jPanel1Layout.setVerticalGroup_1(jPanel1Layout.createParallelGroup_1(::GroupLayout.staticGet_LEADING()).add_3(0, 230, ::Short.staticGet_MAX_VALUE()));
        this.imageHeightIsFrameSizeJCheckBox.setSelected_1(true);
        this.imageHeightIsFrameSizeJCheckBox.setText_1("Image Height Is Frame Size");
        this.imageHeightIsFrameSizeJCheckBox.setEnabled_1(false);
        this.imageHeightIsFrameSizeJCheckBox.addActionListener_1(::MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_2().jinit_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_2_1(this));
        this.horizontalJCheckBox.setSelected_1(true);
        this.horizontalJCheckBox.setText_1("Horizontal");
        this.horizontalJCheckBox.setEnabled_1(false);
        this.verticleJCheckBox.setText_1("Verticle");
        this.verticleJCheckBox.setEnabled_1(false);
        this.writeOverOriginalJCheckBox.setText_1("Write Over Original");
        this.generateJButton.setText_1("Generate");
        this.generateJButton.addActionListener_1(::MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_3().jinit_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_3_1(this));
        local jPanel2Layout = ::GroupLayout().jinit_GroupLayout_1(this.jPanel2);
        this.jPanel2.setLayout_1(jPanel2Layout);
        jPanel2Layout.setHorizontalGroup_1(jPanel2Layout.createParallelGroup_1(::GroupLayout.staticGet_LEADING()).add_1(jPanel2Layout.createSequentialGroup_0().addContainerGap_2(::GroupLayout.staticGet_DEFAULT_SIZE(), ::Short.staticGet_MAX_VALUE()).add_1(this.verticleJCheckBox).addPreferredGap_1(::LayoutStyle.staticGet_UNRELATED()).add_1(this.horizontalJCheckBox).addPreferredGap_1(::LayoutStyle.staticGet_RELATED()).add_1(this.imageHeightIsFrameSizeJCheckBox).addPreferredGap_1(::LayoutStyle.staticGet_RELATED()).add_1(this.writeOverOriginalJCheckBox).addPreferredGap_1(::LayoutStyle.staticGet_RELATED()).add_1(this.generateJButton)));
        jPanel2Layout.setVerticalGroup_1(jPanel2Layout.createParallelGroup_1(::GroupLayout.staticGet_LEADING()).add_1(jPanel2Layout.createSequentialGroup_0().add_1(jPanel2Layout.createParallelGroup_1(::jinheritedstatic(::GroupLayout, "BASELINE")).add_4(this.imageHeightIsFrameSizeJCheckBox, ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::Short.staticGet_MAX_VALUE()).add_1(this.horizontalJCheckBox).add_1(this.verticleJCheckBox).add_1(this.writeOverOriginalJCheckBox).add_4(this.generateJButton, ::GroupLayout.staticGet_PREFERRED_SIZE(), 25, ::GroupLayout.staticGet_PREFERRED_SIZE())).addContainerGap_0()));
        this.jLabel2.setText_1("Results:");
        local jPanel3Layout = ::GroupLayout().jinit_GroupLayout_1(this.jPanel3);
        this.jPanel3.setLayout_1(jPanel3Layout);
        jPanel3Layout.setHorizontalGroup_1(jPanel3Layout.createParallelGroup_1(::GroupLayout.staticGet_LEADING()).add_1(jPanel3Layout.createSequentialGroup_0().add_1(this.jLabel2).addContainerGap_2(448, ::Short.staticGet_MAX_VALUE())));
        jPanel3Layout.setVerticalGroup_1(jPanel3Layout.createParallelGroup_1(::GroupLayout.staticGet_LEADING()).add_1(this.jLabel2));
        local layout = ::GroupLayout().jinit_GroupLayout_1(this);
        this.setLayout_1(layout);
        layout.setHorizontalGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_LEADING()).add_2(::GroupLayout.staticGet_TRAILING(), layout.createSequentialGroup_0().addContainerGap_0().add_4(this.jPanel3, ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::Short.staticGet_MAX_VALUE()).addContainerGap_0()).add_4(this.jPanel1, ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::Short.staticGet_MAX_VALUE()).add_1(layout.createSequentialGroup_0().add_4(this.jPanel2, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE()).addContainerGap_2(::GroupLayout.staticGet_DEFAULT_SIZE(), ::Short.staticGet_MAX_VALUE())));
        layout.setVerticalGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_LEADING()).add_1(layout.createSequentialGroup_0().add_4(this.jPanel2, ::GroupLayout.staticGet_PREFERRED_SIZE(), 25, ::GroupLayout.staticGet_PREFERRED_SIZE()).addPreferredGap_1(::LayoutStyle.staticGet_RELATED()).add_4(this.jPanel3, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE()).addPreferredGap_1(::LayoutStyle.staticGet_RELATED()).add_4(this.jPanel1, ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::Short.staticGet_MAX_VALUE())));
    }
    

    function generateJButtonActionPerformed_1(evt) {
        this.process_0();
    }
    

    function imageHeightIsFrameSizeJCheckBoxActionPerformed_1(evt) {
    }
    

    function getImageProcessorInput_0() {
        return this.imageProcessorInput;
    }
    

    function setImageProcessorInput_1(imageProcessorInput) {
        this.imageProcessorInput = imageProcessorInput;
    }
}

::MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_process_1 <- class(::Thread) {
    static jclassname = "MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_process_1";
    static jpackage = "org.allbinary.image.gui";
    static jinterfaces = " ";
    jouter = null;

    function initFields_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_process_1() {
            ;
    }
        

        function jinit_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_process_1_1(jouter) {
            ::Thread.jinit_Thread_0.call(this);
            this.initFields_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_process_1();
            this.jouter = jouter;
            return this;
        }
        

        function run_0() {
            local logUtil = ::LogUtil.getInstance_0();
            try {
                local generatedBufferedImageArray = null;
                local imageProcessorInput = this.jouter.getImageProcessorInput_0();
                local bufferedImageArray = imageProcessorInput.getBufferedImageArray_0();
                for (local index = 0; (index < bufferedImageArray.len()); index++) {
                    generatedBufferedImageArray = ::MirrorImageUtil.getInstance_0().getImages_3(bufferedImageArray[index], this.jouter.verticleJCheckBox.isSelected_0(), this.jouter.horizontalJCheckBox.isSelected_0());
                    this.jouter.result = ::BufferedImageUtil2.getInstance_0().createSpriteImage_1(generatedBufferedImageArray);
                    this.jouter.getParent_0().repaint_0();
                    local file = imageProcessorInput.getFiles_0()[index];
                    if (!this.jouter.writeOverOriginalJCheckBox.isSelected_0()) {
                        local filePath = file.getAbsolutePath_0();
                        local extensionIndex = ::jcall(filePath, "indexOf_1", this.jouter.imageStrings.PNG_EXTENSION);
                        filePath = ((::jcall(filePath, "substring_2", 0, extensionIndex) + "_mirror") + this.jouter.imageStrings.PNG_EXTENSION);
                        logUtil.putF_3(("Renamed File: " + filePath), this, this.jouter.commonStrings.RUN);
                        file = ::File().jinit_File_1(filePath);
                    }
                    local isWritten = ::ImageIO.write_3(this.jouter.result, this.jouter.imageStrings.PNG, file);
                    logUtil.putF_3(((("File: " + ::jstr(file)) + " Wrote: ") + ::jstr(isWritten)), this, this.jouter.commonStrings.RUN);
                }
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

::MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_1 <- class(::JPanel) {
    static jclassname = "MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_1";
    static jpackage = "org.allbinary.image.gui";
    static jinterfaces = " ";
    jouter = null;

    function initFields_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_1() {
            ;
    }
        

        function jinit_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_1_1(jouter) {
            ::JPanel.jinit_JPanel_0.call(this);
            this.initFields_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_1();
            this.jouter = jouter;
            return this;
        }
        

        function paint_1(graphics) {
            if ((this.jouter.result != null)) {
                graphics.drawImage_6(this.jouter.result, 0, 0, this.jouter.result.getWidth_1(null), this.jouter.result.getHeight_1(null), null);
            }
        }
}

::MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_2 <- class(::JObject) {
    static jclassname = "MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_2";
    static jpackage = "org.allbinary.image.gui";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_2() {
            ;
    }
        

        function jinit_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_2_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_2();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.imageHeightIsFrameSizeJCheckBoxActionPerformed_1(evt);
        }
}

::MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_3 <- class(::JObject) {
    static jclassname = "MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_3";
    static jpackage = "org.allbinary.image.gui";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_3() {
            ;
    }
        

        function jinit_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_3_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_MirrorSpriteImageJPanel_MirrorSpriteImageJPanel_Anon_initComponents_3();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.generateJButtonActionPerformed_1(evt);
        }
}


