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
// package org.allbinary.input.automation.module.actions.script.condition.processors.output

::ImageActionScriptOutputJPanel <- class(::JPanel) {
    static jclassname = "ImageActionScriptOutputJPanel";
    static jpackage = "org.allbinary.input.automation.module.actions.script.condition.processors.output";
    static jinterfaces = " ";
    logUtil = null;
    commonStrings = null;
    capturedImageActionScriptOutputInterface = null;
    capturedImageActionJButton = null;
    capturedImageActionJDialog = null;
    displayJCheckBox = null;
    itemTypesJList = null;
    jLabel1 = null;
    jScrollPane1 = null;
    okJButton = null;
    saveJCheckBox = null;
    titleJLabel = null;

    function initFields_ImageActionScriptOutputJPanel() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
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
    

    function jinit_ImageActionScriptOutputJPanel_1(capturedImageActionScriptOutputInterface) {
        ::JPanel.jinit_JPanel_0.call(this);
        this.initFields_ImageActionScriptOutputJPanel();
        this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.initComponents_0();
        this.capturedImageActionScriptOutputInterface = capturedImageActionScriptOutputInterface;
        this.set_0();
        return this;
    }
    

    function set_0() {
        this.setImageTypeJlistModel_0();
        local imageTypes = this.capturedImageActionScriptOutputInterface.getImageTypes_0();
        local vector = imageTypes.getVector_0();
        local selectedArray = ::jnewarray(vector.size_0(), 0);
        local size = vector.size_0();
        for (local index = 0; (index < size); index++) {
            local imageType = vector.get_1(index);
            { let jix1 = index++; selectedArray[jix1] = imageType.getIndex_0() };
        }
        this.itemTypesJList.setSelectedIndices_1(selectedArray);
        if (this.capturedImageActionScriptOutputInterface.isSaved_0()) {
            this.saveJCheckBox.setSelected_1(true);
        }
        if (this.capturedImageActionScriptOutputInterface.isSaved_0()) {
            this.displayJCheckBox.setSelected_1(true);
        }
        this.capturedImageActionScriptOutputInterface.log_0();
    }
    

    function update_0() {
        local anyType = this.itemTypesJList.getSelectedValues_0();
        local imageTypes = ::ImageTypes.valueOf_1(anyType);
        this.capturedImageActionScriptOutputInterface.setImageTypes_1(imageTypes);
        if (this.saveJCheckBox.isSelected_0()) {
            this.capturedImageActionScriptOutputInterface.setSaved_1(true);
        } else {
            this.capturedImageActionScriptOutputInterface.setSaved_1(false);
        }
        if (this.displayJCheckBox.isSelected_0()) {
            this.capturedImageActionScriptOutputInterface.setDisplay_1(true);
        } else {
            this.capturedImageActionScriptOutputInterface.setDisplay_1(false);
        }
        this.capturedImageActionScriptOutputInterface.log_0();
    }
    

    function setImageTypeJlistModel_0() {
        local defaultListModel = ::DefaultListModel().jinit_DefaultListModel_0();
        local vector = ::InputImageType.getAllAsVector_0();
        local size = vector.size_0();
        for (local index = 0; (index < size); index++) {
            local imageType = vector.get_1(index);
            defaultListModel.addElement_1(::jcall(imageType, "getName_0"));
        }
        this.itemTypesJList.setModel_1(defaultListModel);
    }
    

    function getCapturedImageActionJDialog_0() {
        return this.capturedImageActionJDialog;
    }
    

    function setCapturedImageActionJDialog_1(capturedImageActionJDialog) {
        this.capturedImageActionJDialog = capturedImageActionJDialog;
    }
    

    function initComponents_0() {
        this.capturedImageActionJDialog = ::JDialog().jinit_JDialog_0();
        this.titleJLabel = ::JLabel().jinit_JLabel_0();
        this.okJButton = ::JButton().jinit_JButton_0();
        this.saveJCheckBox = ::JCheckBox().jinit_JCheckBox_0();
        this.displayJCheckBox = ::JCheckBox().jinit_JCheckBox_0();
        this.jScrollPane1 = ::JScrollPane().jinit_JScrollPane_0();
        this.itemTypesJList = ::JList().jinit_JList_0();
        this.capturedImageActionJButton = ::JButton().jinit_JButton_0();
        this.jLabel1 = ::JLabel().jinit_JLabel_0();
        this.capturedImageActionJDialog.setMinimumSize_1(::Dimension().jinit_Dimension_2(250, 250));
        this.titleJLabel.setText_1("Image Output Options");
        this.okJButton.setText_1("OK");
        this.okJButton.addActionListener_1(::ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_1().jinit_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_1_1(this));
        this.saveJCheckBox.setText_1("Save To File");
        this.saveJCheckBox.setBorder_1(::BorderFactory.createEmptyBorder_4(0, 0, 0, 0));
        this.saveJCheckBox.setMargin_1(::Insets().jinit_Insets_4(0, 0, 0, 0));
        this.displayJCheckBox.setText_1("Display");
        this.displayJCheckBox.setBorder_1(::BorderFactory.createEmptyBorder_4(0, 0, 0, 0));
        this.displayJCheckBox.setMargin_1(::Insets().jinit_Insets_4(0, 0, 0, 0));
        this.displayJCheckBox.addActionListener_1(::ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_2().jinit_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_2_1(this));
        this.itemTypesJList.setModel_1(::ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_3().jinit_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_3_0());
        this.jScrollPane1.setViewportView_1(this.itemTypesJList);
        local capturedImageActionJDialogLayout = ::GroupLayout().jinit_GroupLayout_1(this.capturedImageActionJDialog.getContentPane_0());
        this.capturedImageActionJDialog.getContentPane_0().setLayout_1(capturedImageActionJDialogLayout);
        capturedImageActionJDialogLayout.setHorizontalGroup_1(capturedImageActionJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(capturedImageActionJDialogLayout.createSequentialGroup_0().addGroup_1(capturedImageActionJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(capturedImageActionJDialogLayout.createSequentialGroup_0().addGap_3(61, 61, 61).addComponent_1(this.titleJLabel)).addGroup_1(capturedImageActionJDialogLayout.createSequentialGroup_0().addContainerGap_0().addGroup_1(capturedImageActionJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(capturedImageActionJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addComponent_1(this.displayJCheckBox).addComponent_2(this.saveJCheckBox, ::GroupLayout.staticGet_Alignment().TRAILING)).addGroup_1(capturedImageActionJDialogLayout.createSequentialGroup_0().addGap_3(84, 84, 84).addComponent_1(this.okJButton)))).addGroup_1(capturedImageActionJDialogLayout.createSequentialGroup_0().addContainerGap_0().addComponent_4(this.jScrollPane1, ::GroupLayout.staticGet_DEFAULT_SIZE(), 216, ::Short.staticGet_MAX_VALUE()))).addContainerGap_0()));
        capturedImageActionJDialogLayout.setVerticalGroup_1(capturedImageActionJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(capturedImageActionJDialogLayout.createSequentialGroup_0().addComponent_1(this.titleJLabel).addGap_3(5, 5, 5).addComponent_4(this.jScrollPane1, ::GroupLayout.staticGet_DEFAULT_SIZE(), 105, ::Short.staticGet_MAX_VALUE()).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_1(this.saveJCheckBox).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_1(this.displayJCheckBox).addGap_3(9, 9, 9).addComponent_1(this.okJButton).addContainerGap_0()));
        this.setMinimumSize_1(::Dimension().jinit_Dimension_2(100, 0));
        this.capturedImageActionJButton.setText_1("Edit");
        this.capturedImageActionJButton.addActionListener_1(::ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_4().jinit_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_4_1(this));
        this.jLabel1.setText_1("Capture Image:");
        local layout = ::GroupLayout().jinit_GroupLayout_1(this);
        this.setLayout_1(layout);
        layout.setHorizontalGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(layout.createSequentialGroup_0().addComponent_1(this.jLabel1).addPreferredGap_3(::LayoutStyle.staticGet_ComponentPlacement().RELATED, ::GroupLayout.staticGet_DEFAULT_SIZE(), ::Short.staticGet_MAX_VALUE()).addComponent_1(this.capturedImageActionJButton)));
        layout.setVerticalGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().BASELINE).addComponent_1(this.jLabel1).addComponent_1(this.capturedImageActionJButton)));
    }
    

    function displayJCheckBoxActionPerformed_1(evt) {
    }
    

    function okJButtonActionPerformed_1(evt) {
        this.update_0();
        this.getCapturedImageActionJDialog_0().setVisible_1(false);
    }
    

    function capturedImageActionJButtonActionPerformed_1(evt) {
        this.getCapturedImageActionJDialog_0().setVisible_1(true);
    }
}

::ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_1 <- class(::JObject) {
    static jclassname = "ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_1";
    static jpackage = "org.allbinary.input.automation.module.actions.script.condition.processors.output";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_1() {
            ;
    }
        

        function jinit_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_1_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_1();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.okJButtonActionPerformed_1(evt);
        }
}

::ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_2 <- class(::JObject) {
    static jclassname = "ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_2";
    static jpackage = "org.allbinary.input.automation.module.actions.script.condition.processors.output";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_2() {
            ;
    }
        

        function jinit_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_2_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_2();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.displayJCheckBoxActionPerformed_1(evt);
        }
}

::ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_3 <- class(::AbstractListModel) {
    static jclassname = "ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_3";
    static jpackage = "org.allbinary.input.automation.module.actions.script.condition.processors.output";
    static jinterfaces = " ";
    strings = null;

    function initFields_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_3() {
            ;
    }
        

        function jinit_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_3_0() {
            ::AbstractListModel.jinit_AbstractListModel_0.call(this);
            this.initFields_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_3();
            this.strings = ["Item 1", "Item 2", "Item 3", "Item 4", "Item 5"];
            return this;
        }
        

        function getSize_0() {
            return this.strings.len();
        }
        

        function getElementAt_1(i) {
            return this.strings[i];
        }
}

::ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_4 <- class(::JObject) {
    static jclassname = "ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_4";
    static jpackage = "org.allbinary.input.automation.module.actions.script.condition.processors.output";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_4() {
            ;
    }
        

        function jinit_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_4_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_ImageActionScriptOutputJPanel_ImageActionScriptOutputJPanel_Anon_initComponents_4();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.capturedImageActionJButtonActionPerformed_1(evt);
        }
}


