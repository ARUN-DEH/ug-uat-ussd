<%@ include file="CommonInclude.jsp" %>
<mba:set value="${IS_LOGIN}" var="loginstatus" scope="session"></mba:set> 
<iPhone_NearByATMBranchList>
    
    <NavigationHeader>
        <Type>Navigation</Type>
        <Title></Title>
        <ImgSrc>Finacle_Logo.png</ImgSrc>
        <Style></Style>
    </NavigationHeader>  
    
   
    <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
    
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
    
    
    <ButtonSearch>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
        <ImgSrc>search.png</ImgSrc>
        <Target Action="Submit"></Target>
    </ButtonSearch>   
    
  
    
    <LocationSearch_SubHeaderDisplay>
        <Type>Display</Type>
        <Content>Current Location : <mba:out name="CURRENT_LOCATION" object="cache"/></Content>
        <Style>FMB_10.2.1_LocationSearchSubHeaderDisplay</Style>
    </LocationSearch_SubHeaderDisplay>
        
    <ATMLocatorSegmentName>
        <Type>SegmentControl</Type>                                     
        <SegmentFrame X="10" Y="90" Width="300" Height="35" />
        <TargetFrame X="0" Y="55" Width="320" Height="420" />      
        <Style>FMB_10.2.1_LocationSearchSegment</Style>
        <Segments>
            
            <Segment>
                <Title>Branch</Title>                                                                               
                <Selected>1</Selected>
                <ATMsGenericViewInTable border="1">
                    <Type>Table</Type>
                    <Style></Style>
                    <Mode View="GenericViewInTable" X="0" Y="75" Width="320" Height="250"/>
                    
                    <mba:set var="noOfBranches" value="0"></mba:set>
				
				<mba:forEach items="${ValueObject1}" var="branch" varStatus="index">
				<mba:set var="noOfBranches" value="${noOfBranches+1}"></mba:set>
                    
                    <Rec1>
                        <Frame X="0" Y="0" Width="320" Height="80" Style="" 
                        TargetURL="iPhoneMapViewURL&amp;type=B&amp;position=${index.index}"/>
                        <Column1>
                        
                            <Address1>
                                <Type>Display</Type>
                                <Content><mba:out value="${branch.MBankName}"/></Content>
                                <Style>10.2.1_FMB_LocSrchGenViewTabBoldDisplay</Style>
                                <Frame X="10" Y="-15" Width="200" Height="50" />
                            </Address1>
                            
                            <Address2>
                                <Type>Display</Type>
                                <Content><mba:out value="${branch.MArea}"/>,<mba:out value="${branch.MCity}"/></Content>
                                <Style>10.2.1_FMB_LocSrchGenViewTabNorDisplay</Style>
                                <Frame X="10" Y="5" Width="200" Height="50" />
                            </Address2>
                            
                            <Address3>
                                <Type>Display</Type>
                                <Content><mba:out value="${branch.MState}"/>,<mba:out value="${branch.MZipCode}"/></Content>
                                <Style>10.2.1_FMB_LocSrchGenViewTabNorDisplay</Style>
                                <Frame X="10" Y="25" Width="200" Height="50" />
                            </Address3>
                            
                              <Address4>
                                <Type>Display</Type>
                                <Content>Distance: <mba:out value="${branch.MDistance}"/> <mba:out name="Distance_Metric" object="cache" /></Content>
                                <Style>10.2.1_FMB_LocSrchGenViewTabNorDisplay</Style>
                                <Frame X="10" Y="45" Width="200" Height="50" />
                            </Address4>
                             
                            <AccessoryImage>
                                <Type>Image</Type>
                                <ImgSrc>arrow.png</ImgSrc>
                                <AltText>any description of the image</AltText>
                                <Style></Style>
                                <Frame X="280" Y="25" Width="10" Height="12" />
                            </AccessoryImage>
                            
                        <RegisterLink>
                        	<Type>HyperlinkDisplay</Type>
							<Content>View Branch</Content>
							<URL>iPhone_BranchViewDetailsURL&amp;branch_code=${branch.MBranchCode}&amp;branch_position=${index.index}</URL>
							<Frame X="160" Y="25" Width="100" Height="30" />
							<Style>10.2.1_Dashboard_WelcomeDisplayStyleRt</Style>
					   </RegisterLink>
                            
                        </Column1>
                    </Rec1>
                    </mba:forEach>
                    
                    
                    <mba:choose>
				<mba:when test="${noOfBranches eq 0}">
				
				<Rec1>
	            		<Frame X="0" Y="0" Width="320" Height="50" Style="FMB_10.2.1_Accounts_TransactionList_TableRowLightGray" 
	            		TargetURL=""/>
	            		<Column1>
	                                            
			                <TransactionList_Date>
			                    <Type>Display</Type>
			                    <Content>No Branches found Near By</Content>
			                    <Style>FMB_TableRowDisplayGray_Bills</Style>
			                    <Frame X="60" Y="0" Width="280" Height="40" />
			                </TransactionList_Date>
			                </Column1>
			                </Rec1>
			                </mba:when>
				</mba:choose>
                    
                </ATMsGenericViewInTable>
                
            </Segment>
            
            <Segment>
                <Title>ATM</Title>                                                                               
                <Selected>0</Selected>
                
             	
                <LocationSearchDummyDisplay>
                    <Type>Display</Type>
                    <Content>Dummy Display</Content>
                    <Style>10.2.1_FMB_LocationSrchDummyDisplay</Style>
                </LocationSearchDummyDisplay>
                
                  <ATMImage>
       				 <Type>Image</Type>
        			<ImgSrc>blue_atm_icon.png</ImgSrc>
        			<AltText></AltText>
        			<Style>AtmLocatorImageOwnAtm</Style>
   				 </ATMImage>
                

              
                <CheckBoxDisplay1>
                    <Type>Display</Type>
                    <Content>Home ATM</Content>
                    <Style>10.2.1_FMB_LoacationSrch_ChkBoxDisplay1</Style>
                </CheckBoxDisplay1>
                
                <ATMImage>
       				 <Type>Image</Type>
        			<ImgSrc>red_atm.png</ImgSrc>
        			<AltText></AltText>
        			<Style>AtmLocatorImageOtherAtm</Style>
   				 </ATMImage>

                
               
                <CheckBoxDisplay2>
                    <Type>Display</Type>
                    <Content>Other ATM</Content>
                    <Style>10.2.1_FMB_LoacationSrch_ChkBoxDisplay2</Style>
                </CheckBoxDisplay2>                
                <ATMsGenericViewInTable border="1">
                    <Type>Table</Type>
                    <Style></Style>
                    <Mode View="GenericViewInTable" X="0" Y="110" Width="320" Height="180"/>
                    
                    <mba:set var="noOfATMs" value="0"></mba:set>
				
				<mba:forEach items="${ValueObject2}" var="atm" varStatus="index">
				<mba:set var="noOfATMs" value="${noOfATMs+1}"></mba:set>
                    
                    <Rec1>
                        <Frame X="0" Y="0" Width="320" Height="80" Style="10.2.1_FMB_LocationSearchATMGenericViewTableRow"
                         TargetURL="iPhoneMapViewURL&amp;type=A&amp;position=${index.index}"/>
                        <Column1>
                            
                            <Address1>
                                <Type>Display</Type>
                                <Content><mba:out value="${atm.MBankName}"/></Content>
                                <Style>10.2.1_FMB_LocSrchGenViewTabBoldDisplay</Style>
                                <Frame X="10" Y="-15" Width="200" Height="50" />
                            </Address1>
                            
                            <Address2>
                                <Type>Display</Type>
                                <Content><mba:out value="${atm.MArea}"/>,<mba:out value="${atm.MCity}"/></Content>
                                <Style>10.2.1_FMB_LocSrchGenViewTabNorDisplay</Style>
                                <Frame X="10" Y="5" Width="200" Height="50" />
                            </Address2>
                            
                            <Address3>
                                <Type>Display</Type>
                                <Content><mba:out value="${atm.MState}"/>,<mba:out value="${atm.MZipCode}"/></Content>
                                <Style>10.2.1_FMB_LocSrchGenViewTabNorDisplay</Style>
                                <Frame X="10" Y="25" Width="200" Height="50" />
                            </Address3>
                            
                            <Address4>
                                <Type>Display</Type>
                                <Content>Distance: <mba:out value="${atm.MDistance}"/> <mba:out name="Distance_Metric" object="cache" /></Content>
                                <Style>10.2.1_FMB_LocSrchGenViewTabNorDisplay</Style>
                                <Frame X="10" Y="45" Width="200" Height="50" />
                            </Address4>
                            
                            <AccessoryImage>
                                <Type>Image</Type>
                             <mba:choose>
                             	<mba:when test="${atm.MSubType eq 'H' && atm.MType eq 'ATM'}">
									<ImgSrc>blue_atm_icon.png</ImgSrc>
								</mba:when>                                
								<mba:when test="${atm.MSubType eq 'A'}">
									<ImgSrc>red_atm.png</ImgSrc>
								</mba:when>
							</mba:choose>                                 
                                <Style></Style>
                                <Frame X="250" Y="20" Width="20" Height="20" />
                            </AccessoryImage>
                            
                            <AccessoryImage>
                                <Type>Image</Type>
                                <ImgSrc>arrow.png</ImgSrc>
                                <AltText>any description of the image</AltText>
                                <Style></Style>
                                <Frame X="280" Y="25" Width="10" Height="12" />
                            </AccessoryImage>
                            
                           
                            
                        </Column1>
                    </Rec1>
                    </mba:forEach>
                    
                    <mba:choose>
				<mba:when test="${noOfATMs eq 0}">
				
				<Rec1>
	            		<Frame X="0" Y="0" Width="320" Height="50" Style="FMB_10.2.1_Accounts_TransactionList_TableRowLightGray"
	            		 TargetURL=""/>
	            		<Column1>

			                <TransactionList_Date>
			                    <Type>Display</Type>
			                    <Content>No ATMs found Near By</Content>
			                    <Style>FMB_TableRowDisplayGray_Bills</Style>
			                    <Frame X="60" Y="0" Width="280" Height="40" />
			                </TransactionList_Date>
			                </Column1>
			                </Rec1>
			                </mba:when>
				</mba:choose>
                    
                </ATMsGenericViewInTable>
                
            </Segment>
            
        </Segments>
        
    </ATMLocatorSegmentName>
</iPhone_NearByATMBranchList>