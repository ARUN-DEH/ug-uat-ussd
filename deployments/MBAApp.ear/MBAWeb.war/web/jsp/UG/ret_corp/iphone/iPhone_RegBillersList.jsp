<%@ include file="CommonInclude.jsp" %>
<iPhone_RegBillersList>
    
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

        
    <DashBoard_MainHeader>
        <Type>Image</Type>
        <ImgSrc>tobbar_bg.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_LoginPage_Welcomeheader</Style>
    </DashBoard_MainHeader>
    
    <DashBoard_MainHeaderDisplay>
        <Type>Display</Type>
        <Content>Bill Pay</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
    <mba:Help/>
    <mba:favorite/>
    <DashBoard_SearchButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
        <ImgSrc>More_icon.png</ImgSrc>
        <Target Action="Submit"></Target>
    </DashBoard_SearchButton>   
    
 <mba:choose>
	<mba:when test="${empty(ValueObject2)}">
                 
        <SearchTransactionsFormGenericView
					border="1">
					<Type>Table</Type>
					<Style></Style>
					<Mode View="GenericView" X="9" Y="50" Width="300" Height="320" />
					<Rec1>
						<Frame X="9" Y="50" Width="300" Height="320" Style="" />
						<Column1>


							
							<Account_Number>
                    			<Type>Display</Type>
                   				 <Content>No Billers registered</Content>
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
                
                <BillerNickName>
                    <Type>Text</Type>
                    <Title></Title>
                    <Value></Value>
                    <Placeholder>Nick Name</Placeholder>
                    <Size></Size>
                    <Rqd>False</Rqd>
                    <Style>FMB_10.2.1_LocationSearchtextField</Style>
                </BillerNickName>
                
                
                <SearchBillers>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value></Value>                      
                    <Style>FMB_10.2.1_LocationSearch_SearchButton</Style>
                    <ImgSrc>search.png</ImgSrc>
                    <Target Action="Submit"></Target>
                </SearchBillers >
                
                
                
                
                 
                <TransactionList_MainTable border="0.1">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericViewInTable" X="4" Y="70" Width="312" Height="245"/>
        
         <mba:forEach items="${ValueObject2}" var="regBillers" varStatus="position">
        <Rec1>
            <Frame X="0" Y="0" Width="312" Height="50" Style="FMB_10.2.1_Accounts_TransactionList_TableRowLightGray" TargetURL="iPhone_RegBillerDetails&amp;ValueObject10=${position.index}"/>
            <Column1>
            
          
                                            
                <TransactionList_Date>
                    <Type>Display</Type>
                    <Content><mba:out value="${regBillers.billerNickName}"/></Content>
                    <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray</Style>
                    <Frame X="15" Y="-2" Width="120" Height="60"/>
                </TransactionList_Date>
                
                
                <TransactionList_Date>
                    <Type>Display</Type>
                    <Content><mba:out value="${regBillers.billerName}"/></Content>
                   <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray</Style>
                  <Frame X="15" Y="10" Width="120" Height="60"/>
                </TransactionList_Date>
                
                              
                <ArrowImage>
                        <Type>Image</Type>
                        <ImgSrc>arrow.png</ImgSrc>
                        <AltText></AltText>
                        <Style>10.2.1_Dashboard_WelcomeImageStyle</Style>
                        <Frame X="290" Y="10" Width="7" Height="10"/>
                </ArrowImage>

                               
                       
            </Column1>
        </Rec1>
        </mba:forEach>
                    

                         
                     
    </TransactionList_MainTable>
</mba:otherwise>
</mba:choose>

               
                
                
                
                <AddBillers>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Add Biller</Value>
            		<Style>FMB_10.2.1_AddBiller_SubmitButton</Style>
                   	<ImgSrc>go_normal.png</ImgSrc>
            		<Target Action="Submit"></Target>
            		<Frame X="250" Y="55" Width="250" Height="30"/>
                </AddBillers >
            <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>	
	<mba:mbparam/>    
              
</iPhone_RegBillersList>