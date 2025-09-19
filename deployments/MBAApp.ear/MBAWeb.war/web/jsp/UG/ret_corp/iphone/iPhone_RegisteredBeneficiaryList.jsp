<%@ include file="CommonInclude.jsp" %>
<iPhone_RegisteredBeneficiaryList>
    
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

    <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>  
    <mba:mbparam/>
        
    <DashBoard_MainHeader>
        <Type>Image</Type>
        <ImgSrc>tobbar_bg.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_LoginPage_Welcomeheader</Style>
    </DashBoard_MainHeader>
    
    <DashBoard_MainHeaderDisplay>
        <Type>Display</Type>
        <Content>Manage Beneficiary</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    <mba:favorite/>
    <mba:Help/>
        <RegisteredBeneficiarySegment>
        <Type>SegmentControl</Type>                                                                                       
        <SegmentFrame X="10" Y="35" Width="300" Height="35" />    
        <!-- Fix for 679332. To make Add beneficiary link visible. Changed height from 285 to 300 -->
        <TargetFrame X="0" Y="75" Width="320" Height="300" />       
        <Style>FMB_10.2.1_TransferSegment</Style>
        <Segments>
            
            <Segment>
            
                <Title>Home / Other Banks</Title>                                                                               
                <Selected>1</Selected>
        
    <mba:set var="BenfAvailable" value="${ValueObject10}"></mba:set>
	<mba:set var="dummyVal" value="TRUE"></mba:set>
	<mba:choose>
	<mba:when test="${BenfAvailable eq dummyVal}">
	
                 
        <SearchTransactionsFormGenericView
					border="1">
					<Type>Table</Type>
					<Style></Style>
					
					<Mode View="GenericView" X="9" Y="50" Width="300" Height="320" />
					<Rec1>
					<!-- Fix for 679332. To make Add beneficiary link visible. Changed height from 320 to 180 -->
						<Frame X="9" Y="50" Width="300" Height="180" Style="" />
						<Column1>


							
							<Account_Number>
                    			<Type>Display</Type>
                   				 <Content>No Beneficiaries registered</Content>
                    			<Style>10.2.1_EditBeneficiaryFontEighteen</Style>
                   			 <Frame X="30" Y="5" Width="300" Height="27"/>
                		</Account_Number>

							


						</Column1>


					</Rec1>
				</SearchTransactionsFormGenericView>
              </mba:when>     
                   
                 <mba:otherwise>
                <DashBoard_MainHeader>
                    <Type>Image</Type>
                    <ImgSrc>tobbar_bg.png</ImgSrc>
                    <AltText></AltText>
                    <Style>FMB_10.2.1_LocationSrchTextfieldBGImageTwo</Style>
                </DashBoard_MainHeader>
                
                <NickName>
                    <Type>Text</Type>
                    <Title></Title>
                    <Value></Value>
                    <Placeholder>Nick Name</Placeholder>
                    <Size></Size>
                    <Rqd>False</Rqd>
                    <Style>FMB_10.2.1_LocationSearchtextField</Style>
                </NickName>
                
                
                <ButtonSearch>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value></Value>                      
                    <Style>FMB_10.2.1_LocationSearch_SearchButton</Style>
                    <ImgSrc>search.png</ImgSrc>
                    <Target Action="Submit"></Target>
                </ButtonSearch>
                
                
                
    <TransactionList_MainTable border="0.1">
        <Type>Table</Type>
        <Style></Style>
        <!-- Fix for 679332. To make Add beneficiary link visible. Changed height from 245 to 180 -->
        <Mode View="GenericViewInTable" X="4" Y="70" Width="312" Height="180"/>
        
         <mba:forEach items="${ValueObject2}" var="benfList" varStatus="position">
        <Rec1>
            <Frame X="0" Y="0" Width="312" Height="40" Style="FMB_10.2.1_Accounts_TransactionList_TableRowLightGray" TargetURL="iPhone_RegisteredBeneficiaryDetails&amp;position=${position.index}"/>
            <Column1>
            
                <Account_NickName>
                    <Type>Display</Type>
                    <Content><mba:out value="${benfList.beneficiaryNickName}"/></Content>
                    <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray</Style>
                    <Frame X="15" Y="2" Width="100" Height="27"/>
                </Account_NickName>
                
                <Account_Number>
                    <Type>Display</Type>
                    <Content><mba:out value="${benfList.beneficiaryAccountNumber}" entity="ACCOUNTID"/> <mba:out value="${benfList.beneficiaryAccountCurrency}" />
                    </Content>
                    <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray</Style>
                    <Frame X="15" Y="15" Width="100" Height="27"/>
                </Account_Number>
                              
                <ArrowImage>
                        <Type>Image</Type>
                        <ImgSrc>arrow.png</ImgSrc>
                        <AltText></AltText>
                        <Style>10.2.1_Dashboard_WelcomeImageStyle</Style>
                        <Frame X="290" Y="15" Width="7" Height="10"/>
                </ArrowImage>
                       
            </Column1>
        </Rec1>
        </mba:forEach>
                     
    </TransactionList_MainTable>
                
                
               
        </mba:otherwise>
        </mba:choose>                     
    <!--                
     <ManagePayeeList>
        <Type>Custom</Type> 
		<DataTypeName>ManageBeneficiaryList</DataTypeName> 
		<Data> 
		<mba:forEach items="${ValueObject2}" var="benfList" varStatus="position"> 
			<Title><mba:out value="${benfList.beneficiaryNickName}" /></Title> 
            <AvailableBalance><mba:out value="${benfList.beneficiaryAccountNumber}" /></AvailableBalance>
            <URL>${position.index}</URL>
            </mba:forEach>
        </Data> 
    
    </ManagePayeeList> 
	-->

            <AddBeneficiaryRq>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value></Value>                      
                    <Style></Style>
                    <ImgSrc>add_manageBeneficiary.png</ImgSrc>
                    <Target Action="New">iPhone_AddBeneficiary</Target>
            </AddBeneficiaryRq>

             </Segment>
                
             <Segment>
                <Title>IMPS</Title>                                                                               
                <Selected>0</Selected>                  
     <mba:choose>
                        <mba:when test="${empty(ValueObject3)}">
			
		
	
                 
        <SearchTransactionsFormGenericView
					border="1">
					<Type>Table</Type>
					<Style></Style>
					<Mode View="GenericView" X="9" Y="50" Width="300" Height="320" />
					<Rec1>
					<!-- Fix for 679332. To make Add beneficiary link visible. Changed height from 320 to 180 -->
						<Frame X="9" Y="50" Width="300" Height="180" Style="" />
						<Column1>


							
							<Account_Number>
                    			<Type>Display</Type>
                   				 <Content>No IMPS Beneficiaries registered</Content>
                    			<Style>10.2.1_EditBeneficiaryFontEighteen</Style>
                   			 <Frame X="30" Y="5" Width="300" Height="27"/>
                		</Account_Number>

							


						</Column1>


					</Rec1>
				</SearchTransactionsFormGenericView>
              </mba:when>     
                   
                 <mba:otherwise>
                <DashBoard_MainHeader>
                    <Type>Image</Type>
                    <ImgSrc>tobbar_bg.png</ImgSrc>
                    <AltText></AltText>
                    <Style>FMB_10.2.1_LocationSrchTextfieldBGImageTwo</Style>
                </DashBoard_MainHeader>
                
                <NickName>
                    <Type>Text</Type>
                    <Title></Title>
                    <Value></Value>
                    <Placeholder>Nick Name</Placeholder>
                    <Size></Size>
                    <Rqd>False</Rqd>
                    <Style>FMB_10.2.1_LocationSearchtextField</Style>
                </NickName>
                
                
                <Search>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value></Value>                      
                    <Style>FMB_10.2.1_LocationSearch_SearchButton</Style>
                    <ImgSrc>search.png</ImgSrc>
                    <Target Action="Submit"></Target>
                </Search>
                
                
                
    <TransactionList_MainTable border="0.1">
        <Type>Table</Type>
        <Style></Style>
        <!-- Fix for 679332. To make Add beneficiary link visible. Changed height from 245 to 180 -->
        <Mode View="GenericViewInTable" X="4" Y="70" Width="312" Height="180"/>
        
         <mba:forEach items="${ValueObject3}" var="benfList" varStatus="position">
        <Rec1>
            <Frame X="0" Y="0" Width="312" Height="40" Style="FMB_10.2.1_Accounts_TransactionList_TableRowLightGray" TargetURL="ViewIMPSBeneficiaryDetails&amp;ValueObject10=${position.index}"/>
            <Column1>
            
                 <Account_NickName>
                    <Type>Display</Type>
                    <Content><mba:out value="${benfList.benNickName}"/></Content>
                    <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray</Style>
                    <Frame X="15" Y="2" Width="100" Height="27"/>
                </Account_NickName>
                
                <Account_Number>
                    <Type>Display</Type>
                    <Content></Content>
                    <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray</Style>
                    <Frame X="15" Y="15" Width="100" Height="27"/>
                </Account_Number>
                              
                <ArrowImage>
                        <Type>Image</Type>
                        <ImgSrc>arrow.png</ImgSrc>
                        <AltText></AltText>
                        <Style>10.2.1_Dashboard_WelcomeImageStyle</Style>
                        <Frame X="290" Y="15" Width="7" Height="10"/>
                </ArrowImage>
                      
                       
            </Column1>
        </Rec1>
        </mba:forEach>
                     
    </TransactionList_MainTable>
                
                
               
        </mba:otherwise>
        </mba:choose>                     

            <AddIMPSBeneficiaryRq>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value></Value>                      
                    <Style></Style>
                    <ImgSrc>add_manageBeneficiary.png</ImgSrc>
                    <Target Action="New">iPhone_AddBeneficiary&amp;menuId=ADDCP</Target>
            </AddIMPSBeneficiaryRq>


             </Segment>
              </Segments>
              </RegisteredBeneficiarySegment> 
              
</iPhone_RegisteredBeneficiaryList>