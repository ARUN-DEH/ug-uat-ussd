<%@ include file="CommonInclude.jsp" %>
<DDBranchLookupresult>
    
    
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
        <mba:mbparam/>
    <BackButton>
        <Type>Button</Type>
        <DisplayType>NavigationButton</DisplayType>
        <Alignment>Left</Alignment>
        <Title>Back</Title>
        <ImgSrc>back.png</ImgSrc>
        <Target Action="Back"></Target>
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
        <Content>Branch Look Up</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
    
    
    <mba:Help/> 
    
    <DashBoard_SearchButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
        <ImgSrc>More_icon.png</ImgSrc>
        <Target Action="Submit"></Target>
    </DashBoard_SearchButton>
    
    
    
    <SuccessPageForm_GenericView border="0">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericView" X="5" Y="35" Width="300" height="30"/>
        <Canvas>
            <Frame X="10" Y="35" Width="370" Height="60"
            Style=""/>
            <Column1>

               <GenericViewBackgroundImage>
                    <Type>Image</Type>
                    <ImgSrc>bg1.png</ImgSrc>
                    <AltText>Secure Lock</AltText>
                    <Frame X="0" Y="0" Width="300" Height="40" />
                    <Style>LockImageStyle</Style>
                </GenericViewBackgroundImage> 
                
                

    <Branch_Code1>
        <Type>Display</Type>
        <Content>Branch Code</Content>
        <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGrayOne</Style>
        <Frame X="10" Y="5" Width="100" Height="27"/>
    </Branch_Code1>
    <Branch_Name1>
        <Type>Display</Type>
        <Content>Branch Name</Content>
        <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGrayOne</Style>
        <Frame X="108" Y="5" Width="100" Height="27"/>
    </Branch_Name1>

    <City_Name1>
        <Type>Display</Type>
        <Content>City</Content>
        <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGrayOne</Style>
        <Frame X="205" Y="5" Width="100" Height="27"/>
    </City_Name1>
            </Column1>
        </Canvas>
    </SuccessPageForm_GenericView>

    

    <TransactionList_MainTable border="0.1">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericViewInTable" X="5" Y="75" Width="312" Height="150"/>
        
	<mba:forEach items="${ValueObject7}" var="records">

        <Rec1>
            <Frame X="0" Y="0" Width="312" Height="38" Style="FMB_10.2.1_Accounts_TransactionList_TableRowLightGray" TargetURL="DemandDraft&amp;BRANCH_NAME=${records.branchName}&amp;BRANCH_ID=${records.branchId}&amp;Lookuppage=Update"/>
            <Column1>                
               
                <Branch_Code>
                    <Type>Display</Type>
                    <Content><mba:out value="${records.branchId}"/></Content>
                    <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGrayTwo</Style>
                    <Frame X="15" Y="5" Width="100" Height="27"/>
                </Branch_Code>
                
                <Branch_Name>
                    <Type>Display</Type>
                    <Content><mba:out value="${records.branchName}"/></Content>
                    <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGrayTwo</Style>
			  		<Frame X="115" Y="5" Width="100" Height="27"/>
                </Branch_Name>
                
                <City_Name>
                    <Type>Display</Type>
                    <Content><mba:out value="${records.city}"/></Content>
                    <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGrayTwo</Style>
                    <Frame X="210" Y="5" Width="100" Height="27"/>
                </City_Name>

                
                <ArrowImage>
                    <Type>Image</Type>
                    <ImgSrc>arrow.png</ImgSrc>
                    <AltText></AltText>
                    <Style>10.2.1_Dashboard_WelcomeImageStyle</Style>
                    <Frame X="290" Y="12" Width="7" Height="10"/>
                </ArrowImage>             
                
               
                
                
                
            </Column1>
        </Rec1>
       </mba:forEach>     
       
    </TransactionList_MainTable>
<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	


</DDBranchLookupresult>