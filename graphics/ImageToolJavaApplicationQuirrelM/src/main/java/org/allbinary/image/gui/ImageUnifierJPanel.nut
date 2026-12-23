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

::ImageUnifierJPanel <- class(::JPanel) {
    static jclassname = "ImageUnifierJPanel";
    static jpackage = "org.allbinary.image.gui";
    static jinterfaces = " ImageProcessorInputCompositeInterface ";
    logUtil = null;
    commonStrings = null;
    imageStrings = null;
    imagesRatioUtil = null;
    imageProcessorInput = null;
    icon = null;
    imageUnifierProperties = null;
    result = null;
    isImageFillIn = false;
    avgRatioJTextField = null;
    cellHeightJTextField = null;
    cellRatioJTextField = null;
    cellWidthJTextField = null;
    columnsJTextField = null;
    downJButton = null;
    fudgeItJButton = null;
    imageJList = null;
    jButton1 = null;
    jButton2 = null;
    jButtonOrder = null;
    jLabel1 = null;
    jLabel2 = null;
    jLabel3 = null;
    jLabel4 = null;
    jLabel5 = null;
    jLabel6 = null;
    jPanel1 = null;
    jScrollPane1 = null;
    jScrollPane2 = null;
    rowsJTextField = null;
    upJButton = null;

    function initFields_ImageUnifierJPanel() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.imageStrings = ::ImageStrings.getInstance_0();
        this.imagesRatioUtil = ::ImagesRatioUtil.getInstance_0();
        ;
        ;
        ;
        ;
        this.isImageFillIn = true;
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
    

    function jinit_ImageUnifierJPanel_1(imageProcessorInput) {
        ::JPanel.jinit_JPanel_0.call(this);
        this.initFields_ImageUnifierJPanel();
        this.initComponents_0();
        this.setImageProcessorInput_1(imageProcessorInput);
        return this;
    }
    

    function init_0() {
        try {
            local imageProcessorInput = this.getImageProcessorInput_0();
            local bufferedImageArray = imageProcessorInput.getBufferedImageArray_0();
            this.icon = ::jnewarray(bufferedImageArray.len(), null);
            local defaultListModel = ::DefaultListModel().jinit_DefaultListModel_0();
            for (local index = 0; (index < bufferedImageArray.len()); index++) {
                local width = bufferedImageArray[index].getWidth_0();
                local height = bufferedImageArray[index].getHeight_0();
                local newWidth = 52;
                local oldRatio = (height != 0 ? width / height : ::jfdiv(width, height));
                local newHeight = ::jd2i(((oldRatio != 0 ? ((newWidth).tofloat()).tofloat() / oldRatio : ::jfdiv(((newWidth).tofloat()).tofloat(), oldRatio))));
                local iconBufferedImage = ::ImageUtil.getInstance_0().createBufferedImage_4(bufferedImageArray[index], newWidth, newHeight, true);
                this.icon[index] = ::ImageIconUnique().jinit_ImageIconUnique_2(iconBufferedImage, index);
                defaultListModel.addElement_1(this.icon[index]);
            }
            this.imageJList.setModel_1(defaultListModel);
            this.updateOnPropertiesChange_0();
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.INIT, e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function updateImage_0() {
        try {
            local bufferedImageArray = this.getImageProcessorInput_0().getBufferedImageArray_0();
            local tempBufferedImageArray = ::jnewarray(bufferedImageArray.len(), null);
            for (local index = 0; (index < bufferedImageArray.len()); index++) {
                local indexedImageIcon = this.imageJList.getModel_0().getElementAt_1(index);
                local bufferedImage = ::ImageUtil.getInstance_0().createBufferedImage_4(bufferedImageArray[indexedImageIcon.getId_0()], this.imageUnifierProperties.getImageUnifierCell_0().getWidth_0(), this.imageUnifierProperties.getImageUnifierCell_0().getHeight_0(), false);
                tempBufferedImageArray[index] = bufferedImage;
            }
            local totalImages = (this.imageUnifierProperties.getRows_0() * this.imageUnifierProperties.getColumns_0());
            local averageRatio = this.imagesRatioUtil.getAverage_2(tempBufferedImageArray, totalImages);
            local averageRatioString = ::jcall(averageRatio, "toString_0");
            if ((::jcall(averageRatioString, "length_0") > 4)) {
                averageRatioString = ::jcall(averageRatioString, "substring_2", 0, 4);
            }
            this.avgRatioJTextField.setText_1(averageRatioString);
            this.fudgeItJButton.setEnabled_1(false);
            if (!this.imagesRatioUtil.isEqual_2(tempBufferedImageArray, totalImages)) {
                if (this.isImageFillIn) {
                    this.fudgeItJButton.setEnabled_1(true);
                }
            }
            this.updateImage_1(tempBufferedImageArray);
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "updateImage", e);
            } else {
                throw jcaught1;
            }
        }
    }
    

    function updateImageWithFudgedImages_0() {
        try {
            local bufferedImageArray = this.getImageProcessorInput_0().getBufferedImageArray_0();
            local tempBufferedImageArray = ::jnewarray(bufferedImageArray.len(), null);
            for (local index = 0; (index < bufferedImageArray.len()); index++) {
                local indexedImageIcon = this.imageJList.getModel_0().getElementAt_1(index);
                local bufferedImage = ::ImageUtil.getInstance_0().createBufferedImage_4(bufferedImageArray[indexedImageIcon.getId_0()], this.imageUnifierProperties.getImageUnifierCell_0().getWidth_0(), this.imageUnifierProperties.getImageUnifierCell_0().getHeight_0(), false);
                tempBufferedImageArray[index] = bufferedImage;
            }
            local totalImages = (this.imageUnifierProperties.getRows_0() * this.imageUnifierProperties.getColumns_0());
            local averageRatio = this.imagesRatioUtil.getAverage_2(tempBufferedImageArray, totalImages);
            local fudgedBufferedImageArray = this.imagesRatioUtil.fudge_3(tempBufferedImageArray, totalImages, averageRatio);
            this.updateImage_1(fudgedBufferedImageArray);
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "updateImageWithFudgedImages", e);
            } else {
                throw jcaught2;
            }
        }
    }
    

    function updateImage_1(tempBufferedImageArray) {
        this.result = ::ImageUnifierUtil.getInstance_0().getImage_2(tempBufferedImageArray, this.imageUnifierProperties);
        local image = ::ImageIcon().jinit_ImageIcon_1(this.result);
        local label = ::JLabel().jinit_JLabel_1(image);
        this.jScrollPane2.getViewport_0().add_1(label);
        this.updateUI_0();
    }
    

    function updateOnPropertiesChange_0() {
        if (((((::jcall(this.rowsJTextField.getText_0(), "length_0") > 0) && (::jcall(this.columnsJTextField.getText_0(), "length_0") > 0)) && (::jcall(this.cellWidthJTextField.getText_0(), "length_0") > 0)) && (::jcall(this.cellHeightJTextField.getText_0(), "length_0") > 0))) {
            this.imageUnifierProperties = ::ImageUnifierProperties().jinit_ImageUnifierProperties_0();
            this.imageUnifierProperties.setRows_1(this.rowsJTextField.getText_0());
            this.imageUnifierProperties.setColumns_1(this.columnsJTextField.getText_0());
            local imageUnifierCell = ::ImageUnifierCell().jinit_ImageUnifierCell_2(this.cellWidthJTextField.getText_0(), this.cellHeightJTextField.getText_0());
            this.imageUnifierProperties.setImageUnifierCell_1(imageUnifierCell);
            local cellRatio = (::jfdiv((imageUnifierCell.getWidth_0()).tofloat(), imageUnifierCell.getHeight_0()));
            local cellRatioString = ::jcall(cellRatio, "toString_0");
            if ((::jcall(cellRatioString, "length_0") > 4)) {
                cellRatioString = ::jcall(cellRatioString, "substring_2", 0, 4);
            }
            this.cellRatioJTextField.setText_1(cellRatioString);
            this.updateImage_0();
        }
    }
    

    function initComponents_0() {
        local commonPhoneStrings = ::CommonPhoneStrings.getInstance_0();
        this.jScrollPane1 = ::JScrollPane().jinit_JScrollPane_0();
        this.imageJList = ::JList().jinit_JList_0();
        this.jScrollPane2 = ::JScrollPane().jinit_JScrollPane_0();
        this.jPanel1 = ::JPanel().jinit_JPanel_0();
        this.jButton1 = ::JButton().jinit_JButton_0();
        this.upJButton = ::JButton().jinit_JButton_0();
        this.downJButton = ::JButton().jinit_JButton_0();
        this.fudgeItJButton = ::JButton().jinit_JButton_0();
        this.jLabel2 = ::JLabel().jinit_JLabel_0();
        this.columnsJTextField = ::JTextField().jinit_JTextField_0();
        this.jLabel1 = ::JLabel().jinit_JLabel_0();
        this.rowsJTextField = ::JTextField().jinit_JTextField_0();
        this.jLabel3 = ::JLabel().jinit_JLabel_0();
        this.cellWidthJTextField = ::JTextField().jinit_JTextField_0();
        this.jLabel4 = ::JLabel().jinit_JLabel_0();
        this.cellHeightJTextField = ::JTextField().jinit_JTextField_0();
        this.jLabel5 = ::JLabel().jinit_JLabel_0();
        this.cellRatioJTextField = ::JTextField().jinit_JTextField_0();
        this.jLabel6 = ::JLabel().jinit_JLabel_0();
        this.avgRatioJTextField = ::JTextField().jinit_JTextField_0();
        this.jButton2 = ::JButton().jinit_JButton_0();
        this.jButtonOrder = ::JButton().jinit_JButton_0();
        this.setMinimumSize_1(::Dimension().jinit_Dimension_2(500, 375));
        this.setPreferredSize_1(::Dimension().jinit_Dimension_2(0, 0));
        this.imageJList.setMinimumSize_1(::Dimension().jinit_Dimension_2(50, 0));
        this.jScrollPane1.setViewportView_1(this.imageJList);
        this.jButton1.setText_1("Save");
        this.jButton1.addActionListener_1(::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_1().jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_1_1(this));
        this.upJButton.setText_1("Up");
        this.upJButton.addActionListener_1(::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_2().jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_2_1(this));
        this.downJButton.setText_1("Down");
        this.downJButton.addActionListener_1(::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_3().jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_3_1(this));
        this.fudgeItJButton.setText_1("Fudge It!");
        this.fudgeItJButton.addActionListener_1(::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_4().jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_4_1(this));
        this.jLabel2.setText_1("Columns:");
        this.columnsJTextField.setText_1(commonPhoneStrings.TWO);
        this.columnsJTextField.addActionListener_1(::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_5().jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_5_1(this));
        this.columnsJTextField.addPropertyChangeListener_1(::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_6().jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_6_1(this));
        this.columnsJTextField.addKeyListener_1(::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_7().jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_7_1(this));
        this.jLabel1.setText_1("Rows:");
        this.rowsJTextField.setText_1(commonPhoneStrings.TWO);
        this.rowsJTextField.addActionListener_1(::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_8().jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_8_1(this));
        this.jLabel3.setText_1("Cell Width:");
        this.cellWidthJTextField.setText_1("200");
        this.cellWidthJTextField.addActionListener_1(::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_9().jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_9_1(this));
        this.jLabel4.setText_1("Cell Height:");
        this.cellHeightJTextField.setText_1("150");
        this.cellHeightJTextField.addActionListener_1(::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_10().jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_10_1(this));
        this.jLabel5.setText_1("Cell Ratio:");
        this.cellRatioJTextField.setEditable_1(false);
        this.jLabel6.setText_1("Avg Image Ratio:");
        this.avgRatioJTextField.setEditable_1(false);
        this.jButton2.setText_1(this.commonStrings.UPDATE);
        this.jButton2.addActionListener_1(::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_11().jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_11_1(this));
        this.jButtonOrder.setText_1("Order");
        this.jButtonOrder.addActionListener_1(::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_12().jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_12_1(this));
        local jPanel1Layout = ::GroupLayout().jinit_GroupLayout_1(this.jPanel1);
        this.jPanel1.setLayout_1(jPanel1Layout);
        jPanel1Layout.setHorizontalGroup_1(jPanel1Layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_2(::GroupLayout.staticGet_Alignment().TRAILING, jPanel1Layout.createSequentialGroup_0().addContainerGap_0().addGroup_1(jPanel1Layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().TRAILING).addComponent_4(this.jButton1, ::GroupLayout.staticGet_DEFAULT_SIZE(), 151, ::Short.staticGet_MAX_VALUE()).addGroup_1(jPanel1Layout.createSequentialGroup_0().addComponent_4(this.upJButton, ::GroupLayout.staticGet_PREFERRED_SIZE(), 71, ::GroupLayout.staticGet_PREFERRED_SIZE()).addPreferredGap_3(::LayoutStyle.staticGet_ComponentPlacement().RELATED, 10, ::Short.staticGet_MAX_VALUE()).addComponent_4(this.downJButton, ::GroupLayout.staticGet_PREFERRED_SIZE(), 70, ::GroupLayout.staticGet_PREFERRED_SIZE())).addComponent_5(this.fudgeItJButton, ::GroupLayout.staticGet_Alignment().LEADING, ::GroupLayout.staticGet_DEFAULT_SIZE(), 151, ::Short.staticGet_MAX_VALUE()).addGroup_2(::GroupLayout.staticGet_Alignment().LEADING, jPanel1Layout.createSequentialGroup_0().addComponent_1(this.jLabel3).addPreferredGap_3(::LayoutStyle.staticGet_ComponentPlacement().RELATED, 99, ::GroupLayout.staticGet_PREFERRED_SIZE())).addGroup_2(::GroupLayout.staticGet_Alignment().LEADING, jPanel1Layout.createSequentialGroup_0().addComponent_1(this.jLabel4).addPreferredGap_3(::LayoutStyle.staticGet_ComponentPlacement().RELATED, 96, ::GroupLayout.staticGet_PREFERRED_SIZE())).addComponent_5(this.avgRatioJTextField, ::GroupLayout.staticGet_Alignment().LEADING, ::GroupLayout.staticGet_DEFAULT_SIZE(), 151, ::Short.staticGet_MAX_VALUE()).addComponent_5(this.jLabel6, ::GroupLayout.staticGet_Alignment().LEADING, ::GroupLayout.staticGet_DEFAULT_SIZE(), 151, ::Short.staticGet_MAX_VALUE()).addComponent_5(this.cellRatioJTextField, ::GroupLayout.staticGet_Alignment().LEADING, ::GroupLayout.staticGet_DEFAULT_SIZE(), 151, ::Short.staticGet_MAX_VALUE()).addComponent_5(this.jLabel5, ::GroupLayout.staticGet_Alignment().LEADING, ::GroupLayout.staticGet_DEFAULT_SIZE(), 151, ::Short.staticGet_MAX_VALUE()).addComponent_5(this.cellHeightJTextField, ::GroupLayout.staticGet_Alignment().LEADING, ::GroupLayout.staticGet_DEFAULT_SIZE(), 151, ::Short.staticGet_MAX_VALUE()).addComponent_5(this.cellWidthJTextField, ::GroupLayout.staticGet_Alignment().LEADING, ::GroupLayout.staticGet_DEFAULT_SIZE(), 151, ::Short.staticGet_MAX_VALUE()).addComponent_5(this.jButton2, ::GroupLayout.staticGet_Alignment().LEADING, ::GroupLayout.staticGet_DEFAULT_SIZE(), 151, ::Short.staticGet_MAX_VALUE()).addGroup_2(::GroupLayout.staticGet_Alignment().LEADING, jPanel1Layout.createSequentialGroup_0().addGroup_1(jPanel1Layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addComponent_1(this.jLabel2).addComponent_1(this.jLabel1)).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addGroup_1(jPanel1Layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addComponent_4(this.rowsJTextField, ::GroupLayout.staticGet_DEFAULT_SIZE(), 103, ::Short.staticGet_MAX_VALUE()).addGroup_1(jPanel1Layout.createSequentialGroup_0().addComponent_4(this.columnsJTextField, ::GroupLayout.staticGet_DEFAULT_SIZE(), 102, ::Short.staticGet_MAX_VALUE()).addGap_3(1, 1, 1)))).addComponent_4(this.jButtonOrder, ::GroupLayout.staticGet_DEFAULT_SIZE(), 151, ::Short.staticGet_MAX_VALUE())).addContainerGap_0()));
        jPanel1Layout.setVerticalGroup_1(jPanel1Layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(jPanel1Layout.createSequentialGroup_0().addContainerGap_0().addComponent_1(this.jButton1).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addGroup_1(jPanel1Layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().BASELINE).addComponent_1(this.upJButton).addComponent_1(this.downJButton)).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_1(this.jButtonOrder).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_1(this.fudgeItJButton).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addGroup_1(jPanel1Layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().BASELINE).addComponent_1(this.jLabel2).addComponent_4(this.columnsJTextField, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE())).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addGroup_1(jPanel1Layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().BASELINE).addComponent_1(this.jLabel1).addComponent_4(this.rowsJTextField, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE())).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_1(this.jLabel3).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_4(this.cellWidthJTextField, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE()).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_1(this.jLabel4).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_4(this.cellHeightJTextField, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE()).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_1(this.jButton2).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_1(this.jLabel5).addPreferredGap_3(::LayoutStyle.staticGet_ComponentPlacement().RELATED, ::GroupLayout.staticGet_DEFAULT_SIZE(), ::Short.staticGet_MAX_VALUE()).addComponent_4(this.cellRatioJTextField, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE()).addGap_3(7, 7, 7).addComponent_1(this.jLabel6).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_4(this.avgRatioJTextField, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE()).addGap_3(66, 66, 66)));
        local layout = ::GroupLayout().jinit_GroupLayout_1(this);
        this.setLayout_1(layout);
        layout.setHorizontalGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(layout.createSequentialGroup_0().addComponent_4(this.jScrollPane1, ::GroupLayout.staticGet_PREFERRED_SIZE(), 84, ::GroupLayout.staticGet_PREFERRED_SIZE()).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_4(this.jPanel1, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE()).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_4(this.jScrollPane2, ::GroupLayout.staticGet_DEFAULT_SIZE(), 527, ::Short.staticGet_MAX_VALUE())));
        layout.setVerticalGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_2(::GroupLayout.staticGet_Alignment().TRAILING, layout.createSequentialGroup_0().addGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().TRAILING).addComponent_5(this.jPanel1, ::GroupLayout.staticGet_Alignment().LEADING, 0, 445, ::Short.staticGet_MAX_VALUE()).addComponent_5(this.jScrollPane2, ::GroupLayout.staticGet_Alignment().LEADING, ::GroupLayout.staticGet_DEFAULT_SIZE(), 445, ::Short.staticGet_MAX_VALUE()).addComponent_5(this.jScrollPane1, ::GroupLayout.staticGet_Alignment().LEADING, ::GroupLayout.staticGet_DEFAULT_SIZE(), 445, ::Short.staticGet_MAX_VALUE())).addContainerGap_0()));
    }
    

    function jButton2ActionPerformed_1(evt) {
        this.updateOnPropertiesChange_0();
    }
    

    function columnsJTextFieldKeyPressed_1(evt) {
    }
    

    function columnsJTextFieldKeyTyped_1(evt) {
    }
    

    function columnsJTextFieldPropertyChange_1(evt) {
    }
    

    function fudgeItJButtonActionPerformed_1(evt) {
        this.updateImageWithFudgedImages_0();
    }
    

    function cellHeightJTextFieldActionPerformed_1(evt) {
        this.updateOnPropertiesChange_0();
    }
    

    function cellWidthJTextFieldActionPerformed_1(evt) {
        this.updateOnPropertiesChange_0();
    }
    

    function columnsJTextFieldActionPerformed_1(evt) {
        this.updateOnPropertiesChange_0();
    }
    

    function rowsJTextFieldActionPerformed_1(evt) {
        this.updateOnPropertiesChange_0();
    }
    

    function jButton1ActionPerformed_1(evt) {
        try {
            local fileArray = this.imageProcessorInput.getFiles_0();
            local file = fileArray[0];
            local filePath = file.getAbsolutePath_0();
            local extensionIndex = ::jcall(filePath, "indexOf_1", this.imageStrings.PNG_EXTENSION);
            filePath = ::jcall(::StringMaker().jinit_StringMaker_0().append_1(::jcall(filePath, "substring_2", 0, extensionIndex)).append_1(::CommonSeps.getInstance_0().UNDERSCORE).appendint_1(::jint(this.imageUnifierProperties.getColumns_0())).append_1("_By_").appendint_1(::jint(this.imageUnifierProperties.getRows_0())).append_1("_Unified").append_1(this.imageStrings.PNG_EXTENSION), "toString_0");
            this.logUtil.putF_3(("New File Path: " + filePath), this, ::StringUtil.getInstance_0().EMPTY_STRING);
            local outputFile = ::File().jinit_File_1(filePath);
            ::ImagePersistanceUtil.getInstance_0().saveWithBatik_2(::FileWrapperUtil.wrapFile_1(outputFile), this.result);
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "Exception")) {
                local e = jcaught3;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "jButton1ActionPerformed", e);
            } else {
                throw jcaught3;
            }
        }
    }
    

    function downJButtonActionPerformed_1(evt) {
        local index = this.imageJList.getSelectedIndex_0();
        local defaultListModel = this.imageJList.getModel_0();
        if (((index >= 0) && (::jint(index + 1) < defaultListModel.size_0()))) {
            local indexedImageIcon = defaultListModel.remove_1(index);
            defaultListModel.insertElementAt_2(indexedImageIcon, ::jint(index + 1));
            this.imageJList.setSelectedIndex_1(::jint(index + 1));
            this.updateImage_0();
        }
    }
    

    function upJButtonActionPerformed_1(evt) {
        local index = this.imageJList.getSelectedIndex_0();
        if ((index > 0)) {
            local defaultListModel = this.imageJList.getModel_0();
            local indexedImageIcon = defaultListModel.remove_1(index);
            defaultListModel.insertElementAt_2(indexedImageIcon, ::jint(index - 1));
            this.imageJList.setSelectedIndex_1(::jint(index - 1));
            this.updateImage_0();
        }
    }
    

    function jButtonOrderActionPerformed_1(evt) {
        local defaultListModel = this.imageJList.getModel_0();
        local size = defaultListModel.size_0();
        local last = ::jint(size - 1);
        for (local index = last; (index >= 0); index--) {
            local indexedImageIcon = defaultListModel.remove_1(last);
            defaultListModel.insertElementAt_2(indexedImageIcon, ::jint(last - index));
        }
        if ((size > 0)) {
            this.imageJList.setSelectedIndex_1(0);
            this.updateImage_0();
        }
    }
    

    function getImageProcessorInput_0() {
        return this.imageProcessorInput;
    }
    

    function setImageProcessorInput_1(imageProcessorInput) {
        this.imageProcessorInput = imageProcessorInput;
        this.init_0();
    }
}

::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_1 <- class(::JObject) {
    static jclassname = "ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_1";
    static jpackage = "org.allbinary.image.gui";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_1() {
            ;
    }
        

        function jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_1_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_1();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.jButton1ActionPerformed_1(evt);
        }
}

::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_2 <- class(::JObject) {
    static jclassname = "ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_2";
    static jpackage = "org.allbinary.image.gui";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_2() {
            ;
    }
        

        function jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_2_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_2();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.upJButtonActionPerformed_1(evt);
        }
}

::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_3 <- class(::JObject) {
    static jclassname = "ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_3";
    static jpackage = "org.allbinary.image.gui";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_3() {
            ;
    }
        

        function jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_3_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_3();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.downJButtonActionPerformed_1(evt);
        }
}

::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_4 <- class(::JObject) {
    static jclassname = "ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_4";
    static jpackage = "org.allbinary.image.gui";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_4() {
            ;
    }
        

        function jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_4_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_4();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.fudgeItJButtonActionPerformed_1(evt);
        }
}

::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_5 <- class(::JObject) {
    static jclassname = "ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_5";
    static jpackage = "org.allbinary.image.gui";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_5() {
            ;
    }
        

        function jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_5_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_5();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.columnsJTextFieldActionPerformed_1(evt);
        }
}

::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_6 <- class(::JObject) {
    static jclassname = "ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_6";
    static jpackage = "org.allbinary.image.gui";
    static jinterfaces = " PropertyChangeListener ";
    jouter = null;

    function initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_6() {
            ;
    }
        

        function jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_6_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_6();
            this.jouter = jouter;
            return this;
        }
        

        function propertyChange_1(evt) {
            this.jouter.columnsJTextFieldPropertyChange_1(evt);
        }
}

::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_7 <- class(::KeyAdapter) {
    static jclassname = "ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_7";
    static jpackage = "org.allbinary.image.gui";
    static jinterfaces = " ";
    jouter = null;

    function initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_7() {
            ;
    }
        

        function jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_7_1(jouter) {
            ::KeyAdapter.jinit_KeyAdapter_0.call(this);
            this.initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_7();
            this.jouter = jouter;
            return this;
        }
        

        function keyPressed_1(evt) {
            this.jouter.columnsJTextFieldKeyPressed_1(evt);
        }
        

        function keyTyped_1(evt) {
            this.jouter.columnsJTextFieldKeyTyped_1(evt);
        }
}

::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_8 <- class(::JObject) {
    static jclassname = "ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_8";
    static jpackage = "org.allbinary.image.gui";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_8() {
            ;
    }
        

        function jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_8_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_8();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.rowsJTextFieldActionPerformed_1(evt);
        }
}

::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_9 <- class(::JObject) {
    static jclassname = "ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_9";
    static jpackage = "org.allbinary.image.gui";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_9() {
            ;
    }
        

        function jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_9_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_9();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.cellWidthJTextFieldActionPerformed_1(evt);
        }
}

::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_10 <- class(::JObject) {
    static jclassname = "ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_10";
    static jpackage = "org.allbinary.image.gui";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_10() {
            ;
    }
        

        function jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_10_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_10();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.cellHeightJTextFieldActionPerformed_1(evt);
        }
}

::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_11 <- class(::JObject) {
    static jclassname = "ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_11";
    static jpackage = "org.allbinary.image.gui";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_11() {
            ;
    }
        

        function jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_11_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_11();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.jButton2ActionPerformed_1(evt);
        }
}

::ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_12 <- class(::JObject) {
    static jclassname = "ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_12";
    static jpackage = "org.allbinary.image.gui";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_12() {
            ;
    }
        

        function jinit_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_12_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_ImageUnifierJPanel_ImageUnifierJPanel_Anon_initComponents_12();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.jButtonOrderActionPerformed_1(evt);
        }
}


