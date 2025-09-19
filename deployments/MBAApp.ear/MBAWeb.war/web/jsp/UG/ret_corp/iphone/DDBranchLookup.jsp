<%@ include file="CommonInclude.jsp" %>
<DDBranchLookup>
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
        <Mode View="GenericView" X="5" Y="35" Width="300" height="230"/>
        <Canvas>
            <Frame X="10" Y="35" Width="300" Height="180" 
                  Style=""/>
            <Column1>
                
                <GenericViewBackgroundImage>
                    <Type>Image</Type>
                    <ImgSrc>bg1.png</ImgSrc>
                    <AltText>Secure Lock</AltText>
                    <Frame X="0" Y="0" Width="300" Height="200" />
                    <Style>LockImageStyle</Style>
                </GenericViewBackgroundImage>
                
          
                
                <LookupPage_BranchDisplay>
                    <Type>Display</Type>
                    <Content>Branch Name</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <!--<Frame X="15" Y="-10" Width="200" Height="60"/>-->
                    <Frame X="15" Y="10" Width="200" Height="60"/>
                </LookupPage_BranchDisplay>
                
                <BRANCH>
                    <Type>Text</Type>
                    <Size><mba:out name="BRANCH_SIZE" object="cache" /></Size>
			  <Value><mba:out name="BRANCH" object="cache" /></Value>
                    <Style>FMB_10.2.1_ReportLostCardTxnPwdField2</Style>
                    <!-- <Frame X="170" Y="10" Width="200" Height="60"/>-->
                    <Frame X="135" Y="25" Width="150" Height="30"/>
            
                </BRANCH>

  
                <LookupPage_CityDisplay>
                    <Type>Display</Type>
                    <Content>City Name</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="45" Width="200" Height="60"/>
                </LookupPage_CityDisplay>
                
                <CITY_NAME>
                    <Type>Text</Type>
                    <Size><mba:out name="CITY_SIZE" object="cache" /></Size>
			  <Value></Value>
			  <Style>FMB_10.2.1_ReportLostCardTxnPwdField2</Style>
                    <Frame X="135" Y="60" Width="150" Height="30"/>
                    
                    
                </CITY_NAME>
                

            
            
            <search>
                 <Type>Button</Type>
                 <DisplayType>Image</DisplayType>
       			 <Value>Search</Value>
       			 <Style>FMB_10.2.1_ReportLostCard_SubmitButton</Style>
       			 <ImgSrc>logout_plain.png</ImgSrc>
       			 <Target Action="Submit"></Target>
       			 <Frame X="120" Y="130" Width="60" Height="30"/>
    		</search>
            
          </Column1>
            </Canvas>
        </SuccessPageForm_GenericView>

<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	

</DDBranchLookup>