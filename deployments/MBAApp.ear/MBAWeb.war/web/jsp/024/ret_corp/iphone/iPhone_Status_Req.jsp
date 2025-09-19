<%@ include file="CommonInclude.jsp" %>

<iPhone_Status_Req>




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
        <Target Action="Cancel">FutureBank_LoginTabPage</Target>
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
        <Content>Status of Requests</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
    
       
     <DashBoard_HelpButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_two</Style>
        <ImgSrc>faq_btn.png</ImgSrc>
        <Target Action="New">FMB_Accounts_SearchTransactions</Target>
    </DashBoard_HelpButton >
    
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
                    <Mode View="GenericView" X="9" Y="0" Width="300" Height="230"/>
            <Rec1>
            <Frame X="9" Y="50" Width="300" Height="230" Style=""/>
            <Column1>
            
            
            <FirstHeaderImage>
                    <Type>Image</Type>
                    <ImgSrc>bg1.png</ImgSrc>
                    <AltText></AltText>
                    <Style>FMB_10.2.1_SearchTransaction_GenericBGImage</Style>
                    <Frame X="0" Y="0" Width="300" Height="230" />
                </FirstHeaderImage>
                
                                            
                                 
                <DateDisplay>
                    <Type>Display</Type>
                    <Content>Date Range</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="10" Y="5" Width="100" Height="30" />

                </DateDisplay>
                
                
                <DateDisplay>
                    <Type>Display</Type>
                    <Content>From</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="10" Y="30" Width="100" Height="30" />
                    
                </DateDisplay>
                
                <FromDateDropdown>
                    <Type>Date</Type>
                    <Title></Title>
                    <DefDay>25 </DefDay>
                    <DefMonth>03 </DefMonth>
                    <DefYear>2010</DefYear>                    
                    <Style>FMB_10.2.1_SearchTransactionsDateBG</Style>
                    <Placeholder></Placeholder>
                    <Frame X="50" Y="30" Width="100" Height="27" />
                </FromDateDropdown>
                
                <DateDisplay>
                    <Type>Display</Type>
                    <Content>To</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="160" Y="30" Width="100" Height="30" />
                    
                </DateDisplay>
                
                
                <ToDateDropdown>
                    <Type>Date</Type>
                    <Title></Title>
                    <DefDay>25 </DefDay>
                    <DefMonth>03 </DefMonth>
                    <DefYear>2010</DefYear>
                    <Style>FMB_10.2.1_SearchTransactionsDateBG</Style>
                    <Placeholder></Placeholder>
                    <Frame X="180" Y="30" Width="100" Height="27" />
                </ToDateDropdown>
                
                 <LabelDisplay>
                    <Type>Display</Type>
                    <Content>Service Request Category</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="10" Y="60" Width="160" Height="40" />
                </LabelDisplay>
                
                
                <Selection>
                    <Type>Options</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    <Options>
<mba:out name="Category" object="cache"/>
                    </Options>
                    <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                    <Placeholder></Placeholder>
                    <Frame X="10" Y="50" Width="180" Height="35" />
                </Selection>
                
                <LabelDisplay>
                    <Type>Display</Type>
                    <Content>Status</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="10" Y="110" Width="160" Height="40" />
                </LabelDisplay>
                
                
                <Selection>
                    <Type>Options</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    <Options>
                        <mba:out name="Status" object="cache"/>
                    </Options>
                    <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                    <Placeholder></Placeholder>
                    <Frame X="10" Y="100" Width="180" Height="35" />
                </Selection>
                

                
                
                             
                 <Continuebutton>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Confirm</Value>                      
                    <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                    <ImgSrc>blueButtonRechargeMobile.png</ImgSrc>
                    <Target Action="Submit"></Target>
                    
                    <Frame X="150" Y="180" Width="70" Height="30" />
                </Continuebutton>

                
                
                <CancelButton>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Cancel</Value>                      
                    <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                    <ImgSrc>cancel_normal.png</ImgSrc>
                    <Target Action="Back"></Target>
                    <Frame X="75" Y="180" Width="70" Height="30" />
                </CancelButton>

               
            
            </Column1>
            
            
        </Rec1>
          
    </SearchTransactionsFormGenericView>
  
              
            
</iPhone_Status_Req>