<%@ include file="CommonInclude.jsp" %>

<SelfAudit_Inquiry>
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
        <Content>Self Audit</Content>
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
    
                   
	<SearchTransactionsFormGenericView border="1">
           <Type>Table</Type>
           <Style></Style>
           <Mode View="GenericView" X="9" Y="0" Width="300" Height="100"/>
		   <Rec1>
			   <Frame X="9" Y="50" Width="300" Height="195" Style=""/>
			   <Column1>
  					<FirstHeaderImage>
			           <Type>Image</Type>
			           <ImgSrc>bg1.png</ImgSrc>
			           <AltText></AltText>
			           <Style>FMB_10.2.1_SearchTransaction_GenericBGImage</Style>
    				   <Frame X="0" Y="0" Width="300" Height="95" />
					</FirstHeaderImage>

 					<DateDisplay>
					    <Type>Display</Type>
					    <Content>Date </Content>
					    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
   						<Frame X="10" Y="15" Width="100" Height="30" />
					</DateDisplay>
					
					<ActInqFromDate>
	                    <Type>Date</Type>
	                    <Title></Title>
	                    <DefDay></DefDay>
	                    <DefMonth></DefMonth>
	                    <DefYear></DefYear>                    
	                    <Style>FMB_10.2.1_SearchTransactionsDateBG</Style>
	                    <Placeholder></Placeholder>
	                    <Frame X="50" Y="15" Width="100" Height="27" />
                	</ActInqFromDate>
                
	               <ActInqToDate>
	                    <Type>Date</Type>
	                    <Title></Title>
	                    <DefDay></DefDay>
	                    <DefMonth></DefMonth>
	                    <DefYear></DefYear>
	                    <Style>FMB_10.2.1_SearchTransactionsDateBG</Style>
	                    <Placeholder></Placeholder>
	                     <Frame X="160" Y="15" Width="100" Height="27" />
	                </ActInqToDate>
  
					<SelfAuditInquiry>
					    <Type>Button</Type>
					    <DisplayType>Image</DisplayType>
					    <Value>Confirm</Value>                      
					    <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
					    <ImgSrc>blueButtonRechargeMobile.png</ImgSrc>
					    <Target Action="Submit"></Target>
    					<Frame X="150" Y="60" Width="70" Height="30" />
					</SelfAuditInquiry>

					<ButtonCancel>
					    <Type>Button</Type>
					    <DisplayType>Image</DisplayType>
					    <Value>Cancel</Value>                      
					    <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
					    <ImgSrc>cancel_normal.png</ImgSrc>
					    <Target Action="Back"></Target>
					    <Frame X="75" Y="60" Width="70" Height="30" />
					</ButtonCancel>

     </Column1>
   </Rec1>
   </SearchTransactionsFormGenericView>
   <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
            
</SelfAudit_Inquiry>