<%@ include file="CommonInclude.jsp" %>
<mba:set value="${IS_LOGIN}" var="loginstatus" scope="session"></mba:set> 
<iPhone_CitySelection>
  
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
                <Selected>0</Selected>
                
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
                <Selected>1</Selected>
                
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
                                <Frame X="0" Y="0" Width="300" Height="150" />
                            </FirstHeaderImage>
                            
                            <SelectDisplay>
                                <Type>Display</Type>                                
                                <Content>Selected Country</Content>
                                <Style>10.2.1_Dashboard_WelcomeDisplayStyleRt</Style>
                                <Frame X="10" Y="5" Width="100" Height="30" />
                            </SelectDisplay>
                            
                            <SelectDisplay>
                                <Type>Display</Type>
                                <mba:choose>
						 			<mba:when test="${empty(DropDownCountry)}">
                                		<Content><mba:out name="DEFAULT_COUNTRY" object="cache"/></Content>
                                	</mba:when> 
                                	<mba:otherwise>
                                	<Content><mba:out name="DropDownCountry" object="cache"/></Content>
                                	</mba:otherwise>
                                 </mba:choose>
                                <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                                <Frame X="15" Y="20" Width="100" Height="30" />
                            </SelectDisplay>
                            
                            <SelectDisplay>
                                <Type>Display</Type>
                                <Content>Selected State</Content>
                                <Style>10.2.1_Dashboard_WelcomeDisplayStyleRt</Style>
                                <Frame X="10" Y="50" Width="100" Height="30" />
                            </SelectDisplay>
                            
                            <SelectDisplay>
                                <Type>Display</Type>
                                <Content><mba:out name="DropDownState" object="cache"/></Content>
                                <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                                <Frame X="15" Y="65" Width="100" Height="30" />
                            </SelectDisplay>
                            
                            <Continuebutton>
                                <Type>Button</Type>
                                <DisplayType>Image</DisplayType>
                                <Value>Modify</Value>
                                <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                                <ImgSrc>blueButtonRechargeMobile.png</ImgSrc>
                                <Target Action="Back">iPhone_StateSelection</Target>
                                <Frame X="200" Y="60" Width="50" Height="30" />
                            </Continuebutton>
                            
                            <SelectCity>
                                <Type>Display</Type>
                                <Content>Select City</Content>
                                <Style>10.2.1_Dashboard_WelcomeDisplayStyleRt</Style>
                                <Frame X="10" Y="90" Width="100" Height="30" />
                            </SelectCity>
                            
                            <Continuebutton>
                                <Type>Button</Type>
                                <DisplayType>Image</DisplayType>
                                <Value>Modify</Value>
                                <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                                <ImgSrc>blueButtonRechargeMobile.png</ImgSrc>
                                <Target Action="Back">iPhone_AdvancedSearch</Target>
                                <Frame X="200" Y="18" Width="50" Height="30" />
                            </Continuebutton>
                            
                            <DropDownCity>
                                <Type>Options</Type>
                                <Title></Title>
                                <Options>
									<mba:forEach items="${ValueObject4}" var="CityList" varStatus="position">
										<Option>
											<Content><mba:out value="${CityList.MCity}"/></Content>
											<Value><mba:out value="${CityList.MCity}"/></Value>											
										</Option>
										</mba:forEach>
								</Options>
                                <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                                <Placeholder></Placeholder>
                                <Frame X="10" Y="80" Width="180" Height="35" />
                            </DropDownCity>

                            <ButtonCityGo>
                                <Type>Button</Type>
                                <DisplayType>Image</DisplayType>
                                <Value>Go</Value>
                                <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                                <ImgSrc>blueButtonRechargeMobile.png</ImgSrc>
                                <Target Action="Submit"></Target>
                                <Frame X="200" Y="118" Width="50" Height="30" />
                            </ButtonCityGo>
                            
                        </Column1>
                        
                    </Rec1>
                </SearchTransactionsFormGenericView>
                
            </Segment>
            
        </Segments>
        
    </AccountTransferSegment>
    
</iPhone_CitySelection>