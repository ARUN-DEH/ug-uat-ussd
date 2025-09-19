<%@ include file="CommonInclude.jsp" %>
<DisplayRoleDetailsStopTxn>
<mba:set var="REFERENCE_PAGE" value="${requestScope['UI_CACHE_MANAGER'].cache['REFERENCE_PAGE']}"></mba:set>   
    
          
        <SuccessPage_NavigationHeader>
            <Type>Navigation</Type>
            <Title></Title>
            <ImgSrc>Finacle_Logo.png</ImgSrc>
            <Style></Style>
        </SuccessPage_NavigationHeader>
        
        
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
            <Content><mba:out value="${HEADER}"/></Content>
            <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
        </DashBoard_MainHeaderDisplay>
        
        <DashBoard_HelpButton>
            <Type>Button</Type>
            <DisplayType>Image</DisplayType>
            <Value></Value>
            <Style>FMB_10.2.1_LoginPage_SwitchUserButton_two</Style>
            <ImgSrc>faq_btn.png</ImgSrc>
            <Target Action="New">FMB_10.2.1_Accounts_SearchTransactions</Target>
        </DashBoard_HelpButton >
        
        <DashBoard_SearchButton>
            <Type>Button</Type>
            <DisplayType>Image</DisplayType>
            <Value></Value>
            <Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
            <ImgSrc>More_icon.png</ImgSrc>
            <Target Action="Submit"></Target>
        </DashBoard_SearchButton>
        
        <mba:set var="selectedRule" value="${WFRULE[WFRULEINDEX]}"></mba:set>
        
        <SuccessPageForm_GenericView border="0">
            <Type>Table</Type>
            <Style></Style>
            <Mode View="GenericView" X="5" Y="40" Width="300" height="500"/>
            <Canvas>
                <Frame X="10" Y="40" Width="300" Height="250"
                Style=""/>
                <Column1>
                    
                    <GenericViewBackgroundImage>
                        <Type>Image</Type>
                        <ImgSrc>bg1.png</ImgSrc>
                        <AltText>Secure Lock</AltText>
                        <Frame X="0" Y="0" Width="300" Height="380" />
                        <Style>LockImageStyle</Style>
                    </GenericViewBackgroundImage>
                    
                    <SuccessPage_ReferenceDisplay>
                        <Type>Display</Type>
                        <Content>Applicable Rule:</Content>
                        <Style>10.2.1_TransactionList_HeaderLabel</Style>
                        <Frame X="15" Y="-15" Width="200" Height="75"/>
                    </SuccessPage_ReferenceDisplay>
                    
                    <SuccessPage_ReferenceValueDisplay>
                        <Type>Display</Type>
                        <Content><mba:out value="${selectedRule.ruleAuthority}"/></Content>
                        <Style>10.2.1_TransactionList_HeaderLabel</Style>
                        <Frame X="150" Y="-15" Width="200" Height="75"/>
                    </SuccessPage_ReferenceValueDisplay>
                    
                    <seperator>
                        <Type>Image</Type>
                        <ImgSrc>seperator.png</ImgSrc>
                        <AltText></AltText>
                        <Style></Style>
                        <Frame X="0" Y="40" Width="320" Height="2" />
                    </seperator>
                    
                    <SuccessPage_ReferenceDisplay>
                        <Type>Display</Type>
                        <Content>Select Approver ID:</Content>
                        <Style>10.2.1_TransactionList_HeaderLabel</Style>
                        <Frame X="15" Y="30" Width="200" Height="60"/>
                    </SuccessPage_ReferenceDisplay>
                    
                    <mba:set var="followHier" value="${selectedRule.followHierarchyFlag}"></mba:set>
	 				<mba:set var="Y2" value="45"></mba:set>
	 				<mba:set var="Y1" value="66"></mba:set>
					<mba:forEach items="${ROLE_DETAILS}" var="roleDetails" varStatus="rowCounter">
					
					 
					 
                    <SuccessPage_ReasonDisplay>
                        <Type>Display</Type>
                        <mba:choose>
							<mba:when test="${selectedRule.followHierarchyFlag eq 'Y'}">
								<Content><mba:out value="${roleDetails[0].roleDesc}" /></Content>
							</mba:when>
				 			<mba:otherwise>
				 				<Content>Select User</Content>
				 			</mba:otherwise>
						</mba:choose>
                        
                        <Style>10.2.1_TransactionList_HeaderLabel</Style>                       
                        <Frame X="15" Y="<mba:out value="${Y1}"/>" Width="200" Height="60"/>
                         
                    </SuccessPage_ReasonDisplay>
                     <mba:set var="Y1" value="${Y1+40}"></mba:set>
                   
                    <ROLEDETAIL_ARRAY${rowCounter.index}>
                        <Type>Options</Type>
                        <Title></Title>
                        <Rqd></Rqd>
                        <Options>
                            <Option>
                                <Content>Select</Content>
                                <Value>-1</Value>
                                <Selected>1</Selected>
                            </Option>
                            <mba:forEach items="${roleDetails}" var="role" varStatus="position">
                            <Option>                          
                            <mba:choose>
								<mba:when test="${selectedRule.followHierarchyFlag eq 'Y'}">
									<Content><mba:out value="${role.userId}"/></Content>
								</mba:when>
								 <mba:otherwise>
				 					<Content><mba:out value="${role.userId}"/>|<mba:out value="${role.roleDesc}"/></Content>
								 </mba:otherwise>
								</mba:choose>
                            
                               <Value><mba:out value="${role.userId}"/></Value>
                            </Option>
                            </mba:forEach>                  
                        </Options>
                        <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                        <Placeholder>Select</Placeholder>
                        
                        <Frame X="150" Y="<mba:out value="${Y2}"/>" Width="135" Height="35"/>
                       <mba:set var="Y2" value="${Y2+35}"></mba:set>
                    </ROLEDETAIL_ARRAY${rowCounter.index}>
                    </mba:forEach>
                    
                    
                    <ButtonCancel>
                        <Type>Button</Type>
                        <DisplayType>Image</DisplayType>
                        <Value>Cancel</Value>
                        <Style>10.2.1_SuccessPage_OK_ButtonStyle</Style>
                        <ImgSrc>cancel_normal.png</ImgSrc>
                        <mba:choose>
							<mba:when test="${REFERENCE_PAGE eq 'BILLSINGREC'}">
							<Target Action="Back">iPhone_PaymentMenu</Target>
							</mba:when>
							<mba:otherwise>
							 <Target Action="Back">iPhone_TransactionMenu</Target>
							</mba:otherwise>
							</mba:choose>
                       		<Frame X="55" Y="<mba:out value="${Y2+40}"/>" Width="80" Height="30" />
                    </ButtonCancel>
                    
                    
                    
                    <ButtonConfirm>
                        <Type>Button</Type>
                        <DisplayType>Image</DisplayType>
                        <Value>Continue</Value>
                        <Style>10.2.1_SuccessPage_OK_ButtonStyle</Style>
                        <ImgSrc>logout_plain.png</ImgSrc>
                        <Target Action="Submit"></Target>
                        
                        <Frame X="145" Y="<mba:out value="${Y2+40}"/>" Width="80" Height="30" />
                    </ButtonConfirm>
                    
                    
                    
                    
                </Column1>
            </Canvas>
        </SuccessPageForm_GenericView>
        
        <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
    
</DisplayRoleDetailsStopTxn>