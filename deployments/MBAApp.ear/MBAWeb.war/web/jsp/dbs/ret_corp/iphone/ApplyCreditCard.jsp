<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<ApplyCreditCard>
    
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
        <Target Action="Logout">iPhone_LoginTabRq.xml</Target>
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
        <Content>Apply New Credit Card</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
      <mba:favorite/>
    <mba:Help/>
    <Link_Credit_Card_GenericView border="0">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericView" X="5" Y="0" Width="300" Height="70"/>
        <Canvas>
            <Frame X="10" Y="18" Width="300" Height="70"
            Style=""/>
            <Column1>

                <Card_No_Display>
                    <Type>Display</Type>
                    <Content>Name</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="20" Width="150" Height="60"/>
                </Card_No_Display>
                
                <NAME>
                    <Type>Text</Type>
                    <Title></Title>
                    <Value><mba:if test="${cm.cache['NAME'] eq '' or cm.cache['NAME'] eq null}">
						${cm.cache['USER_NAME']}
						</mba:if></Value>
                    <Style>10.2.1_TransactionList_HeaderLabel_CCLink</Style>                    
                    <Frame X="150" Y="35" Width="150" Height="30"/>
                </NAME>
                
               
                
                
                
                </Column1>
			        </Canvas>
			    </Link_Credit_Card_GenericView>
                
                <Mail_Address_Display>
                    <Type>Display</Type>
                    <Content>Mailing Address</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel_ApplyCC</Style>
                    <Frame X="15" Y="70" Width="150" Height="60"/>
                </Mail_Address_Display>
                
                <MADDR>
                    <Type>TextArea</Type>
                    <Title></Title>
                    <Style>TextArea_RMMails_Operative</Style>
                    <Frame X="150" Y="365" Width="10" Height="5"/> 
                    <Size>150</Size>
                    <TRows>5</TRows>
					<TCols>30</TCols>	
                </MADDR>
                
	<Link_Credit_Card_GenericView1 border="0">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericView" X="5" Y="145" Width="300" Height="300"/>
        <Canvas>
            <Frame X="10" Y="145" Width="300" Height="300"
            Style=""/>
            <Column1>            
                <DOB_Display>
                    <Type>Display</Type>
                    <Content>Date of Birth</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="40" Width="150" Height="60"/>
                </DOB_Display>
                
                <DOB>
                    <Type>Date</Type>
                    <Title></Title>
                    <Placeholder></Placeholder>
                    <Style>10.2.1_TransactionList_HeaderLabel_CCLink</Style>
                    <Frame X="150" Y="55" Width="150" Height="30"/>
                </DOB>
          
                
                <AccountOpeningDate_Display>
                    <Type>Display</Type>
                    <Content>Income per Month</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="90" Width="150" Height="60"/>
                </AccountOpeningDate_Display>
                
                <INCOME>
                    <Type>Options</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    <Options>
								<mba:forEach items="${ValueObject5}" var="income">
									<Option>
									<Content><mba:out value="${income.description}" /></Content> 
									<Value><mba:out value="${income.description}" />|<mba:out value="${income.code}" /></Value>
									</Option>
								</mba:forEach>
					</Options>
                    <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                    <Placeholder>Select</Placeholder>
                    <Frame X="150" Y="60" Width="150" Height="40"/>
                </INCOME>
                
             
                
                <Occupation_Display>
                    <Type>Display</Type>
                    <Content>Occupation</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="160" Width="150" Height="60"/>
                </Occupation_Display>
                
                <OCCUPATION>
                    <Type>Options</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    <Options>
								<mba:forEach items="${ValueObject6}" var="occup">
									<Option>
									<Content><mba:out value="${occup.description}" /></Content> 
									<Value><mba:out value="${occup.description}" />|<mba:out value="${occup.code}" /></Value>
									</Option>
								</mba:forEach>
					</Options>
                    <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                    <Placeholder>Select</Placeholder>
                    <Frame X="150" Y="110" Width="150" Height="40"/>
                </OCCUPATION>
                
                
                <TypeOfCard_Display>
                    <Type>Display</Type>
                    <Content>Type Of Card</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="190" Width="150" Height="60"/>
                </TypeOfCard_Display>
                
                <CARDTYPE>
                    <Type>Options</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    <Options>
								<mba:forEach items="${ValueObject7}" var="ctype">
									<Option>
									<Content><mba:out value="${ctype.description}" /></Content> 
									<Value><mba:out value="${ctype.description}" />| <mba:out value="${ctype.code}" /></Value>
									</Option>
								</mba:forEach>
								
					</Options>
                    <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                    <Placeholder>Select</Placeholder>
                    <Frame X="150" Y="160" Width="150" Height="40"/>
                </CARDTYPE>
                
                <Confirm>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Continue</Value>
                    <Style>FMB_10.2.1_ReportLostCard_SubmitButton</Style>
                    <ImgSrc>go_normal.png</ImgSrc>
                    <Target Action="Submit"></Target>
                    <Frame X="130" Y="270" Width="60" Height="30"/>
                </Confirm>
                </Column1>
			        </Canvas>
			    </Link_Credit_Card_GenericView1>
                
                 
                
           
            
<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>


</ApplyCreditCard>