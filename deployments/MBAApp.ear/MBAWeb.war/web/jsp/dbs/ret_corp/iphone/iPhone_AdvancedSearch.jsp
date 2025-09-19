<%@ include file="CommonInclude.jsp" %>
<mba:set value="${IS_LOGIN}" var="loginstatus" scope="session"></mba:set> 
<iPhone_AdvancedSearch>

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
    
   
    <AccountTransferSegment>
        <Type>SegmentControl</Type>
        <SegmentFrame X="10" Y="35" Width="300" Height="35" />
        <TargetFrame X="0" Y="75" Width="320" Height="420" />
        <Style>FMB_10.2.1_TransferSegment</Style>
        <Segments>
            
            <Segment>
                <Title>Zip Code</Title>
                <Selected>1</Selected>
                
                <SearchTransactionsFormGenericView border="1">
                    <Type>Table</Type>
                    <Style></Style>
                    <Mode View="GenericView" X="9" Y="0" Width="300" Height="100"/>
                    <Rec1>
                        <Frame X="9" Y="10" Width="300" Height="100" Style=""/>
                        <Column1>
                            
                            <FirstHeaderImage>
                                <Type>Image</Type>
                                <ImgSrc>box_314x81.png</ImgSrc>
                                <AltText></AltText>
                                <Style>FMB_10.2.1_SearchTransaction_GenericBGImage</Style>
                                <Frame X="0" Y="0" Width="300" Height="90" />
                            </FirstHeaderImage>
                            
                            <TextZip>
                                <Type>Text</Type>
                                <Title></Title>
                                <Rqd></Rqd>
                                <Size></Size>
                                <Value></Value>
                                <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                                <Placeholder>Type Zip Code</Placeholder>
                                <Frame X="50" Y="10" Width="180" Height="30" />
                            </TextZip>
                            
                            <ButtonZipSearch>
                                <Type>Button</Type>
                                <DisplayType>Image</DisplayType>
                                <Value>Search</Value>
                                <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                                <ImgSrc>blueButtonRechargeMobile.png</ImgSrc>
                                <Target Action="Submit"></Target>
                                <Frame X="120" Y="50" Width="70" Height="30" />
                            </ButtonZipSearch>
                            
                        </Column1>
                        
                    </Rec1>
                </SearchTransactionsFormGenericView>
                
            </Segment>
            
            <Segment>
                <Title>Region</Title>
                <Selected>0</Selected>
                
                <SearchTransactionsFormGenericView border="1">
                    <Type>Table</Type>
                    <Style></Style>
                    <Mode View="GenericView" X="9" Y="0" Width="300" Height="150"/>
                    <Rec1>
                        <Frame X="9" Y="10" Width="300" Height="150" Style=""/>
                        <Column1>
                            
                            <FirstHeaderImage>
                                <Type>Image</Type>
                                <ImgSrc>box_314x81.png</ImgSrc>
                                <AltText></AltText>
                                <Style>FMB_10.2.1_SearchTransaction_GenericBGImage</Style>
                                <Frame X="0" Y="0" Width="300" Height="80" />
                            </FirstHeaderImage>
                            
                            <SelectDisplay>
                                <Type>Display</Type>
                                <Content>Select Country</Content>
                                <Style>10.2.1_Dashboard_WelcomeDisplayStyleRt</Style>
                                <Frame X="10" Y="5" Width="100" Height="30" />
                            </SelectDisplay>
                            
                            <ButtonStateGo>
                                <Type>Button</Type>
                                <DisplayType>Image</DisplayType>
                                <Value>Go</Value>
                                <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                                <ImgSrc>blueButtonRechargeMobile.png</ImgSrc>
                                <Target Action="Submit"></Target>
                                <Frame X="200" Y="28" Width="50" Height="30" />
                            </ButtonStateGo>
                            
                            <DropDownCountry>
                                <Type>Options</Type>
                                <Title></Title>
                                <Options>
                                <mba:forEach items="${ValueObject3}" var="CountryList" varStatus="index">
									<Option>										
										<Content><mba:out value="${CountryList.MCountry}"/></Content>
										<Value><mba:out value="${CountryList.MCountry}"/></Value>			
									</Option>
									</mba:forEach>
								</Options>
                                
                                <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                                <Placeholder></Placeholder>
                                <Frame X="10" Y="-10" Width="180" Height="35" />
                            </DropDownCountry>
         
                        </Column1>
                                       
                    </Rec1>
                </SearchTransactionsFormGenericView>
                
            </Segment>
            
        </Segments>
        
    </AccountTransferSegment>
    
</iPhone_AdvancedSearch>