<%@ include file="CommonInclude.jsp" %>
<iPhone_ListCheques>
    
    <NavigationHeader>
        <Type>Navigation</Type>
        <Title></Title>
        <ImgSrc>Finacle_Logo.png</ImgSrc>
        <Style></Style>
    </NavigationHeader> 
    
    <LogoutButton>
         <Type>Button</Type>
         <DisplayType>NavigationButton</DisplayType>
         <Alignment>Right</Alignment> 
         <Title>Logout</Title>
         <ImgSrc>logout_plain.png</ImgSrc>
         <Target Action="Logout">FutureBank_LoginTabPage</Target>
         <Style>10.2.1_LogoutButtonStyle</Style>
     </LogoutButton>
     
     
    <BackButton>
        <Type>Button</Type>
        <DisplayType>NavigationButton</DisplayType>
        <Alignment>Left</Alignment> 
        <Title>Back</Title>
        <ImgSrc>back.png</ImgSrc>
        <Target Action="Cancel"></Target>
        <Style>10.2.1_LogoutButtonStyle_Back</Style>
    </BackButton>
     
      
       
    <DashBoard_MainHeader>
        <Type>Image</Type>
        <ImgSrc>tobbar_bg.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_LoginPage_Welcomeheader</Style>
    </DashBoard_MainHeader>
    
    <DashBoard_MainHeaderDisplay>
        <Type>Display</Type>
        <Content>Cheques Inquiry</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
    <mba:Help/>
       
     <!--<DashBoard_HelpButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_two</Style>
        <ImgSrc>faq_btn.png</ImgSrc>
        <Target Action="New">FMB_10.2.1_Accounts_SearchTransactions</Target>
    </DashBoard_HelpButton >-->
    
     <DashBoard_SearchButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
        <ImgSrc>More_icon.png</ImgSrc>
        <Target Action="Submit"></Target>
    </DashBoard_SearchButton>
             
               
    <TransactionList_Description>
        <Type>Image</Type>
        <ImgSrc>recent_trans.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_Accounts_SeachTransaction_HeaderTwo</Style>
    </TransactionList_Description>
    

    
    <TransactionList_Description>
                <Type>Display</Type>
                <Content>Cheque Starting No</Content>
                <Style>FMB_10.2.1_Accounts_TransactionList_RecentDisplay_Black</Style>
    </TransactionList_Description>
    
   
    
    <TransactionList_Amount>
                <Type>Display</Type>
                <Content>Number Of Leaves</Content>
                <Style>FMB_10.2.1_CheckBookInquiryPage</Style>
    </TransactionList_Amount>


    <TransactionList_MainTable border="0.1">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericViewInTable" X="4" Y="56" Width="312" Height="240"/>
        <mba:forEach items="${ValueObject2}" var="cheque" varStatus="loop">
        <Rec1>
            <Frame X="0" Y="0" Width="312" Height="24" Style="${loop.index % 2 == 0 ? 'FMB_10.2.1_Accounts_TransactionList_TableRowLightGray' : 'FMB_10.2.1_Accounts_TransactionList_TableRowDarkGray'}" TargetURL="iPhone_ChequeLeavesStatus&amp;chequeStartingNumber=<mba:out value="${cheque.chequeStartingNumber}"/>&amp;numberOfLeaves=<mba:out value="${cheque.numberOfLeaves}"/>"/>
            <Column1>
                                            

                
                <TransactionList_Description>
                    <Type>Display</Type>
                    <Content><mba:out value="${cheque.chequeStartingNumber}"/></Content>
                    <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray</Style>
                     <Frame X="10" Y="-1" Width="100" Height="27"/>
                </TransactionList_Description>
                
               
                
                <TransactionList_Amount>
                    <Type>Display</Type>
                    <Content><mba:out value="${cheque.numberOfLeaves}"/></Content>
                    <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray</Style>
                    <Frame X="157" Y="-1" Width="100" Height="27"/>
                </TransactionList_Amount>
                
               
                <AccessoryImage>
                                <Type>Image</Type>
                                <ImgSrc>arrow.png</ImgSrc>
                                <AltText>any description of the image</AltText>
                                <Style></Style>
             <Frame X="290" Y="7" Width="7" Height="10" />

                            </AccessoryImage>
                
            </Column1>
        </Rec1>
</mba:forEach>
                     
    </TransactionList_MainTable>
    <mba:fpmtc property="CHQ_STATUS_IMG" fileName="mBanking.properties"/>
  <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
<mba:mbparam/>                        
</iPhone_ListCheques>