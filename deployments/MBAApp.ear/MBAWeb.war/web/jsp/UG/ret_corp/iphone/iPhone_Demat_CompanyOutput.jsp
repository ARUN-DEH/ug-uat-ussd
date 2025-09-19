<%@ include file="CommonInclude.jsp" %>
<iPhone_Demat_CompanyOutputRq>
    
    <NavigationHeader>
        <Type>Navigation</Type>
        <Title></Title>
        <ImgSrc>Finacle_Logo.png</ImgSrc>
        <Style></Style>
    </NavigationHeader>
    
    
    
    <BackButton>
        <Type>Button</Type>
        <DisplayType>NavigationButton</DisplayType>
        <Alignment>Left</Alignment>
        <Title>Back</Title>
        <ImgSrc>back.png</ImgSrc>
        <Target Action="Cancel"></Target>
        <Style>10.2.1_LogoutButtonStyle_Back</Style>
    </BackButton>
    
    <mba:mbparam />
    
    <DashBoard_MainHeader>
        <Type>Image</Type>
        <ImgSrc>tobbar_bg.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_LoginPage_Welcomeheader</Style>
    </DashBoard_MainHeader>
    
    <DashBoard_MainHeaderDisplay>
        <Type>Display</Type>
        <Content>ISIN Lookup</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
    
    
    
    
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
        <Style>FMB_10.2.1_Accounts_SeachTransaction_HeaderFive</Style>
    </TransactionList_Description>
    
    <TransactionList_Date>
        <Type>Display</Type>
        <Content>ISIN</Content>
        <Style>FMB_10.2.1_Accounts_TransactionList_RecentDisplay_BlackTwo</Style>
    </TransactionList_Date>
    
    <TransactionList_Description>
        <Type>Display</Type>
        <Content>Company Name</Content>
        <Style>FMB_10.2.1_Accounts_TransactionList_DescriptionDisplayFour</Style>
    </TransactionList_Description>
    
    <TransactionList_CrDr>
        <Type>Display</Type>
        <Content>Scrip Name</Content>
        <Style>FMB_10.2.1_Accounts_TransactionList_CrDrDisplayFour</Style>
    </TransactionList_CrDr>
    
    <TransactionList_CrDr>
        <Type>Display</Type>
        <Content>Face Value</Content>
        <Style>FMB_10.2.1_Accounts_TransactionList_CrDrDisplayFive</Style>
    </TransactionList_CrDr>
    
    <TransactionList_AmountDisplay>
        <Type>Display</Type>
        <Content>Status</Content>
        <Style>FMB_10.2.1_Demat_AmountDisplayTwo</Style>
    </TransactionList_AmountDisplay>
    
    
    
   
    
    
    
    <TransactionList_MainTable border="0.1">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericViewInTable" X="4" Y="70" Width="312" Height="260"/>
        <mba:forEach items="${ValueObject7}" var="ISINInquiryVO">
        <Rec1>
            <Frame X="0" Y="0" Width="312" Height="30" Style="FMB_10.2.1_Accounts_TransactionList_TableRowLightGray" TargetURL="iPhone_Demat_CompanyOutputRq&amp;ISININPUTLK=${ISINInquiryVO.isinNo}"/>
            <Column1>
                
                
                 <ISIN>
                    <Type>Display</Type>
                    <Content><mba:out value="${ISINInquiryVO.isinNo}"/></Content>
                    <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray</Style>
                    <Frame X="10" Y="-1" Width="50" Height="30" Style="FMB_10.2.1_Accounts_TransactionList_TableRowLightGray" TargetURL="iPhone_Demat_CompanyOutputRq&amp;ISININPUTLK=${ISINInquiryVO.isinNo}"/>
                </ISIN>
                
                <CompanyName>
                    <Type>Display</Type>
                    <Content><mba:out value="${ISINInquiryVO.compName}"/></Content>
                    <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray</Style>
                    <Frame X="65" Y="-1" Width="60" Height="27" Style="FMB_10.2.1_Accounts_TransactionList_TableRowLightGray" TargetURL="iPhone_Demat_CompanyOutputRq&amp;ISININPUTLK=${ISINInquiryVO.isinNo}"/>
                </CompanyName>
                
                <ScripName>
                    <Type>Display</Type>
                    <Content><mba:out value="${ISINInquiryVO.scripName}"/></Content>
                    <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray</Style>
                    <Frame X="120" Y="-1" Width="50" Height="30" Style="FMB_10.2.1_Accounts_TransactionList_TableRowLightGray" TargetURL="iPhone_Demat_CompanyOutputRq&amp;ISININPUTLK=${ISINInquiryVO.isinNo}"/>
                </ScripName>
                
                <FaceValue>
                    <Type>Display</Type>
                    <Content><mba:out value="${ISINInquiryVO.faceVal}"/></Content>
                    <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray</Style>
                    <Frame X="180" Y="-1" Width="50" Height="30" Style="FMB_10.2.1_Accounts_TransactionList_TableRowLightGray" TargetURL="iPhone_Demat_CompanyOutputRq&amp;ISININPUTLK=${ISINInquiryVO.isinNo}"/>
                </FaceValue>
                
                <Status>
                    <Type>Display</Type>
                    <Content><mba:out value="${ISINInquiryVO.isinStatus}"/></Content>
                    <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray</Style>
                    <Frame X="245" Y="-1" Width="50" Height="30" Style="FMB_10.2.1_Accounts_TransactionList_TableRowLightGray" TargetURL="iPhone_Demat_CompanyOutputRq&amp;ISININPUTLK=${ISINInquiryVO.isinNo}"/>
                </Status>
                
                
                <TransactionList_Amount>
                    <Type>Image</Type>
                    <Content>10</Content>
                    <ImgSrc>arrow.png</ImgSrc>
                    <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray</Style>
                    <Frame X="280" Y="10" Width="7" Height="10" Style="FMB_10.2.1_Accounts_TransactionList_TableRowLightGray" TargetURL="iPhone_Demat_CompanyOutputRq&amp;ISININPUTLK=${ISINInquiryVO.isinNo}"/>
                </TransactionList_Amount>
             </Column1>
        </Rec1>
  </mba:forEach> 
     </TransactionList_MainTable>

    <SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>

</iPhone_Demat_CompanyOutputRq>
