<%@ include file="CommonInclude.jsp" %>

<iPhone_DematISINEnquiry>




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
       <mba:mbparam/>   
    
       
   <DashBoard_MainHeader>
        <Type>Image</Type>
        <ImgSrc>tobbar_bg.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_LoginPage_Welcomeheader</Style>
    </DashBoard_MainHeader>
    
    <DashBoard_MainHeaderDisplay>
        <Type>Display</Type>
        <Content>ISIN Enquiry</Content>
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
    
                    
                                    
                     
                <SearchTransactionsFormGenericView border="1">
                    <Type>Table</Type>
                    <Style></Style>
                    <Mode View="GenericView" X="9" Y="50" Width="300" Height="275"/>
            <Rec1>
            <Frame X="9" Y="50" Width="300" Height="275" Style=""/>
            <Column1>
            
            
            <FirstHeaderImage>
                    <Type>Image</Type>
                    <ImgSrc>bg1.png</ImgSrc>
                    <AltText></AltText>
                    <Style>FMB_10.2.1_SearchTransaction_GenericBGImage</Style>
                    <Frame X="0" Y="0" Width="300" Height="145" />
                </FirstHeaderImage>
                
                
                
                              
                
                <CurrecnyDisplay>
                    <Type>Display</Type>
                    <Content>Company Name:</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="10" Y="10" Width="100" Height="30" />
                </CurrecnyDisplay>
                
                
                <Company>
                    <Type>Text</Type>
                    <Title></Title>
                    <Value></Value>
                    <Placeholder></Placeholder>
                    <Size></Size>
                    <Rqd>False</Rqd>
                    <Style>FMB_10.2.1_LocationSearchtextField</Style>
                    <Frame X="110" Y="10" Width="175" Height="30" />
                </Company>

                
                
                
                
                <DateDisplay>
                    <Type>Display</Type>
                    <Content>Scrip Name:</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="10" Y="50" Width="100" Height="30" />

                </DateDisplay>
                
                <Scrip>
                    <Type>Text</Type>
                    <Title></Title>
                    <Value></Value>
                    <Placeholder></Placeholder>
                    <Size></Size>
                    <Rqd>False</Rqd>
                    <Style>FMB_10.2.1_LocationSearchtextField</Style>
                    <Frame X="110" Y="50" Width="175" Height="30" />
                </Scrip>
               
                
                 
                
                 <GetStatus>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Get status</Value>                      
                    <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                    <ImgSrc>blueButtonRechargeMobile.png</ImgSrc>
                    <Target Action="Submit"></Target>
                    <Frame X="150" Y="95" Width="70" Height="30" />
                </GetStatus>

                
                
                <CancelButton>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Cancel</Value>                      
                    <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                    <ImgSrc>cancel_normal.png</ImgSrc>
                    <Target Action="Submit">iPhone_AccountHome</Target>
                    <Frame X="75" Y="95" Width="70" Height="30" />
                </CancelButton>

               
            
            </Column1>
            
            
        </Rec1>
    </SearchTransactionsFormGenericView>
    
    <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>                                                                                
            
</iPhone_DematISINEnquiry>