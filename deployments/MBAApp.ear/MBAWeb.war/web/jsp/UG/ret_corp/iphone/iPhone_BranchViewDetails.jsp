<%@ include file="CommonInclude.jsp" %>
<mba:set value="${IS_LOGIN}" var="loginstatus" scope="session"></mba:set> 
<iPhone_BranchViewDetails>
  
    <NavigationHeader>
        <Type>Navigation</Type>
        <Title></Title>
        <ImgSrc>Finacle_Logo.png</ImgSrc>
        <Style></Style>
    </NavigationHeader>
    
    
    
    <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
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
    
     <mba:choose>
     <mba:when test="${loginstatus eq 'Y'}">
     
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
        <Target Action="Back"></Target>
        <Style>10.2.1_LogoutButtonStyle_Back</Style>
    </BackButton>
  </mba:when>
     </mba:choose>
     
    <DashBoard_MainHeaderDisplay>
        <Type>Display</Type>
        <Content>Location Search</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
     <SearchTransactionsFormGenericView border="1">
                    <Type>Table</Type>
                    <Style></Style>
                    <Mode View="GenericView" X="9" Y="0" Width="300" Height="450"/>
                    <Rec1>
                        <Frame X="9" Y="20" Width="300" Height="450" Style=""/>
                        <Column1>
                        
			                 <Price1>
								<Type>Display</Type>
								<Content>Branch Name : </Content>
								<Style>locateUs_left</Style>								
								<Frame X="9" Y="20" Width="150" Height="30" Style=""/>
							</Price1>
			                        
			                 <Price2>
								<Type>Display</Type>
								<Content><mba:out value="${ValueObject8.MBranchName}"/></Content>
								<Style>locateUs_right1</Style>
								<Frame X="150" Y="20" Width="150" Height="30" Style=""/>
							</Price2>
							
							 <Price3>
								<Type>Display</Type>
								<Content>Branch Code :  </Content>
								<Style>locateUs_left</Style>								
								<Frame X="9" Y="50" Width="150" Height="30" Style=""/>
							</Price3>
			                        
			                 <Price4>
								<Type>Display</Type>
								<Content><mba:out value="${ValueObject8.MBranchCode}"/></Content>
								<Style>locateUs_right1</Style>
								<Frame X="150" Y="50" Width="150" Height="30" Style=""/>
							</Price4>
							
							<Price5>
								<Type>Display</Type>
								<Content>Postal Address : </Content>
								<Style>locateUs_left</Style>								
								<Frame X="9" Y="80" Width="150" Height="30" Style=""/>
							</Price5>
			                        
			                 <Price6>
								<Type>Display</Type>
								<Content><mba:out value="${ValueObject8.MPostalAddress}"/></Content>
								<Style>locateUs_right1</Style>
								<Frame X="150" Y="80" Width="150" Height="30" Style=""/>
							</Price6>
							
							<Price7>
								<Type>Display</Type>
								<Content>Operating Time</Content>
								<Style>locateUs_left</Style>
								
								<Frame X="9" Y="110" Width="150" Height="30" Style=""/>
							</Price7>
							
							<Price8>
								<Type>Display</Type>
								<Content>Days</Content>
								<Style>locateUs_left</Style>								
								<Frame X="9" Y="140" Width="150" Height="30" Style=""/>
							</Price8>
			                        
			                 <Price9>
								<Type>Display</Type>
								<Content>Lobby Hours</Content>
								<Style>locateUs_right1</Style>
								<Frame X="150" Y="140" Width="150" Height="30" Style=""/>
							</Price9>
							
							<Price10>
								<Type>Display</Type>
								<Content>Monday :</Content>
								<Style>locateUs_left</Style>								
								<Frame X="12" Y="170" Width="150" Height="30" Style=""/>
							</Price10>
			                        
			                 <Price11>
								<Type>Display</Type>
								<Content><mba:out value="${ValueObject8.MMonOT}"/></Content>
								<Style>locateUs_right1</Style>
								<Frame X="140" Y="170" Width="150" Height="30" Style=""/>
							</Price11>
							
							<Price12>
								<Type>Display</Type>
								<Content>Tuesday :</Content>
								<Style>locateUs_left</Style>								
								<Frame X="12" Y="200" Width="150" Height="30" Style=""/>
							</Price12>
			                        
			                 <Price13>
								<Type>Display</Type>
								<Content><mba:out value="${ValueObject8.MTueOT}"/></Content>
								<Style>locateUs_right1</Style>
								<Frame X="140" Y="200" Width="150" Height="30" Style=""/>
							</Price13>
							
							<Price14>
								<Type>Display</Type>
								<Content>Wednesday :</Content>
								<Style>locateUs_left</Style>								
								<Frame X="12" Y="230" Width="150" Height="30" Style=""/>
							</Price14>
			                        
			                 <Price15>
								<Type>Display</Type>
								<Content><mba:out value="${ValueObject8.MWedOT}"/></Content>
								<Style>locateUs_right1</Style>
								<Frame X="140" Y="230" Width="150" Height="30" Style=""/>
							</Price15>
							
							<Price16>
								<Type>Display</Type>
								<Content>Thursday :</Content>
								<Style>locateUs_left</Style>								
								<Frame X="12" Y="260" Width="150" Height="30" Style=""/>
							</Price16>
			                        
			                 <Price17>
								<Type>Display</Type>
								<Content><mba:out value="${ValueObject8.MThuOT}"/></Content>
								<Style>locateUs_right1</Style>
								<Frame X="140" Y="260" Width="150" Height="30" Style=""/>
							</Price17>
							
							<Price18>
								<Type>Display</Type>
								<Content>Friday :</Content>
								<Style>locateUs_left</Style>								
								<Frame X="12" Y="290" Width="150" Height="30" Style=""/>
							</Price18>
			                        
			                 <Price19>
								<Type>Display</Type>
								<Content><mba:out value="${ValueObject8.MFriOT}"/></Content>
								<Style>locateUs_right1</Style>
								<Frame X="140" Y="290" Width="150" Height="30" Style=""/>
							</Price19>
							
							<Price20>
								<Type>Display</Type>
								<Content>Saturday :</Content>
								<Style>locateUs_left</Style>								
								<Frame X="12" Y="320" Width="150" Height="30" Style=""/>
							</Price20>
			                        
			                 <Price21>
								<Type>Display</Type>
								<Content><mba:out value="${ValueObject8.MSatOT}"/></Content>
								<Style>locateUs_right1</Style>
								<Frame X="140" Y="320" Width="150" Height="30" Style=""/>
							</Price21>
							
							<Price22>
								<Type>Display</Type>
								<Content>Sunday :</Content>
								<Style>locateUs_left</Style>								
								<Frame X="12" Y="350" Width="150" Height="30" Style=""/>
							</Price22>
			                        
			                 <Price23>
								<Type>Display</Type>
								<Content><mba:out value="${ValueObject8.MSunOT}"/></Content>
								<Style>locateUs_right1</Style>
								<Frame X="140" Y="350" Width="150" Height="30" Style=""/>
							</Price23>
							
							<Price24>
								<Type>Display</Type>
								<Content>Service Offered : </Content>
								<Style>locateUs_left</Style>								
								<Frame X="12" Y="380" Width="150" Height="30" Style=""/>
							</Price24>
			                        
			                 <Price25>
								<Type>Display</Type>
								<Content><mba:out value="${ValueObject8.MServicesOffered}"/></Content>
								<Style>locateUs_right1</Style>
								<Frame X="140" Y="380" Width="150" Height="30" Style=""/>
							</Price25>
							
							 <Price25>
								<Type>Display</Type>
								<Content><mba:out value="${ValueObject8.MAtmDisclaimerText}"/></Content>
								<Style>locateUs_left</Style>
								<Frame X="12" Y="410" Width="150" Height="30" Style=""/>
							</Price25>
							 
							 <RegisterLink>
	                        	<Type>HyperlinkDisplay</Type>
								<Content>View Map</Content>								
								<URL>iPhoneMapViewURL&amp;type=B&amp;position=<mba:out name="branch_map_position" object="cache" /></URL>
								<Frame X="12" Y="450" Width="150" Height="30" Style=""/>
								<Style>10.2.1_Dashboard_WelcomeDisplayStyleRt</Style>
					   		</RegisterLink>
                                                
       					 </Column1>
                        
                    </Rec1>
                </SearchTransactionsFormGenericView>
    
</iPhone_BranchViewDetails>