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
        <Content>Status of Requests</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
    
       
   
    <mba:favorite/>
<mba:Help/>
    
     <DashBoard_SearchButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
        <ImgSrc>More_icon.png</ImgSrc>
        <Target Action="Submit"></Target>
    </DashBoard_SearchButton> 
    
       <ServiceReqDisplay>
        <Type>Display</Type>
        <Content>Enter the From Date and To Date, or the Reference Id</Content>
        <Style>FMB_10.2.1_TransferDisplayLarge</Style>
    </ServiceReqDisplay>
                  
         <SearchTransactionsFormGenericView border="1">
                    <Type>Table</Type>
                    <Style></Style>
                    <Mode View="GenericView" X="9" Y="0" Width="300" Height="355"/>
            <Rec1>
            <Frame X="9" Y="70" Width="300" Height="350" Style=""/>
            <Column1>
            
            
            <FirstHeaderImage>
                    <Type>Image</Type>
                    <ImgSrc>bg1.png</ImgSrc>
                    <AltText></AltText>
                    <Style>FMB_10.2.1_SearchTransaction_GenericBGImage</Style>
                    <Frame X="0" Y="0" Width="300" Height="275" />
                </FirstHeaderImage>
                
                                            
                 <LabelDisplay>
                    <Type>Display</Type>
                    <Content>Service Request Status</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="10" Y="5" Width="160" Height="40" />
                </LabelDisplay>
                
                
                <RequestStatus>
                    <Type>Options</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    <Options>
                        <Option>
										
						 <Content>All</Content>
                            <Value>All</Value>
					</Option>
                             <mba:out name="Status" object="cache"/>
                        
                    </Options>
                    <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                    <Placeholder></Placeholder>
                    <Frame X="10" Y="0" Width="180" Height="35" />
                </RequestStatus>
                
                                            
                                 
                <DateDisplay>
                    <Type>Display</Type>
                    <Content>Date Range</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                   <Frame X="10" Y="75" Width="100" Height="30" />

                </DateDisplay>
                
                
                <DateDisplay>
                    <Type>Display</Type>
                    <Content>From</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="10" Y="100" Width="100" Height="30" />
                    
                </DateDisplay>
                
                <TXN_DATE_FROM>
                    <Type>Date</Type>
                    <Title></Title>
                    <DefDay></DefDay>
                    <DefMonth></DefMonth>
                    <DefYear></DefYear>                    
                    <Style>FMB_10.2.1_SearchTransactionsDateBG</Style>
                    <Placeholder></Placeholder>
                    <Frame X="50" Y="100" Width="100" Height="27" />
                </TXN_DATE_FROM>
                
                <DateDisplay>
                    <Type>Display</Type>
                    <Content>To</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="160" Y="100" Width="100" Height="30" />                    
                </DateDisplay>
                
                
                <TXN_DATE_TO>
                    <Type>Date</Type>
                    <Title></Title>
                    <DefDay></DefDay>
                    <DefMonth></DefMonth>
                    <DefYear></DefYear>
                    <Style>FMB_10.2.1_SearchTransactionsDateBG</Style>
                    <Placeholder></Placeholder>
                     <Frame X="180" Y="100" Width="100" Height="27" />
                </TXN_DATE_TO>
                 
               <ReferenceIdDisplay>
                    <Type>Display</Type>
                    <Content>ReferenceId</Content>
                   <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                   <Frame X="10" Y="140" Width="100" Height="30" />
                </ReferenceIdDisplay>
                
                 <ReferenceId>
                        <Type>Number</Type>
                        <Title></Title>
                        <Rqd></Rqd>                        
                        <Size>25</Size>
                        <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                        <Placeholder></Placeholder>
                        <Frame X="160" Y="140" Width="100" Height="27" />
                </ReferenceId> 
                
                 <Continuebutton>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Confirm</Value>                      
                    <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                    <ImgSrc>blueButtonRechargeMobile.png</ImgSrc>
                    <Target Action="Submit"></Target>
                    
                    <Frame X="150" Y="200" Width="70" Height="30" />
                </Continuebutton>

                
                
                <CancelButton>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Cancel</Value>                      
                    <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                    <ImgSrc>cancel_normal.png</ImgSrc>
                    <Target Action="Back"></Target>
                    <Frame X="75" Y="200" Width="70" Height="30" />
                </CancelButton>

               
            </Column1>
            
            
        </Rec1>
          
    </SearchTransactionsFormGenericView>
  
         				<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
		     
            
</iPhone_Status_Req>