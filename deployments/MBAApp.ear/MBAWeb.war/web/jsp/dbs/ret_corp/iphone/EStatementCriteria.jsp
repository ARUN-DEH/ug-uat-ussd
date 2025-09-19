<%@ include file="CommonInclude.jsp"%>
<EStatementCriteria>

    <NavigationHeader>
        <Type>Navigation</Type>
        <Title></Title>
        <ImgSrc>Finacle_Logo.png</ImgSrc>
        <Style></Style>
    </NavigationHeader> 
    
    <__Logout__>
         <Type>Button</Type>
         <DisplayType>NavigationButton</DisplayType>
         <Alignment>Right</Alignment> 
         <Title>Logout</Title>
         <ImgSrc>logout_plain.png</ImgSrc>
         <Target Action="Logout">FutureBank_LoginTabPage</Target>
         <Style>10.2.1_LogoutButtonStyle</Style>
     </__Logout__>
    
    
    <__Back__>
        <Type>Button</Type>
        <DisplayType>NavigationButton</DisplayType>
        <Alignment>Left</Alignment> 
        <Title>Back</Title>
        <ImgSrc>back.png</ImgSrc>
        <Target Action="Cancel"></Target>
        <Style>10.2.1_LogoutButtonStyle_Back</Style>
    </__Back__>
    <mba:mbparam/> 
   
     <DashBoard_MainHeader>
        <Type>Image</Type>
        <ImgSrc>tobbar_bg.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_LoginPage_Welcomeheader</Style>
    </DashBoard_MainHeader>
   
     <DashBoard_MainHeaderDisplay>
        <Type>Display</Type>
        <Content>EStatements</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
 <mba:favorite/>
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
        <Mode View="GenericView" X="9" Y="50" Width="300" Height="215"/>
        <Rec1>
            <Frame X="9" Y="50" Width="300" Height="215" Style=""/>
            <Column1>
            
            
            <FirstHeaderImage>
        <Type>Image</Type>
        <ImgSrc>bg1.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_SearchTransaction_GenericBGImage</Style>
        <Frame X="0" Y="0" Width="300" Height="280" />
    </FirstHeaderImage>
    
   <CurrecnyDisplay>
                    <Type>Display</Type>
                    <Content>Statement Type</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="5" Y="5" Width="100" Height="30" />
                </CurrecnyDisplay>
                
                
                <STMT_TYPE>
                    <Type>Options</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    <Options>
                        
                        <mba:forEach items="${STMT_TYPE_VO}" var="stmtType" >
								<Option>
								<Content><mba:out value="${stmtType.description}"/></Content>
								<Value><mba:out value="${stmtType.code}"/></Value>
								</Option>
								</mba:forEach>
                    </Options>
                     <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                    <Placeholder></Placeholder>
                    <Frame X="100" Y="-30" Width="150" Height="35" />                    
                </STMT_TYPE> 
                
                
                
                 <CurrecnyDisplay>
                    <Type>Display</Type>
                    <Content>Account Number</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="5" Y="60" Width="100" Height="30" />
                </CurrecnyDisplay>
                
                
                <DEBIT_ACCOUNT>
                    <Type>Options</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    <Options>
                      <Option>
<Content>Select</Content>
<Value>-1</Value>
</Option><Option>
	<Content>ALL</Content>
	<Value>ALL</Value>
	</Option><mba:out name="ESTMT_ACCOUNT_ID" object="cache" />
                    </Options>
                    <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                    <Placeholder></Placeholder>
                    <Frame X="100" Y="30" Width="150" Height="35" />                    
                </DEBIT_ACCOUNT> 
                
                
                 <DateDisplay>
                    <Type>Display</Type>
                    <Content>Date</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="10" Y="120" Width="100" Height="30" />

                </DateDisplay>
                
                <txnSrcFromDate>
                    <Type>Date</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    <DefDay>1</DefDay>
                            <DefMonth>1</DefMonth>
                            <DefYear>2010</DefYear>
                    <Style>FMB_10.2.1_SearchTransactionsDateBG</Style>
                    <Placeholder></Placeholder>
                    <Frame X="90" Y="120" Width="90" Height="30" />
                    <ValidationEnabled>False</ValidationEnabled>
                    <VALID_START_DATE>01/01/2010</VALID_START_DATE>
   		        </txnSrcFromDate> 
                
                <txnSrcToDate>
                    <Type>Date</Type>
                    <Title></Title>
                    <Rqd></Rqd>
                    <DefDay>1</DefDay>
                            <DefMonth>1</DefMonth>
                            <DefYear>2014</DefYear>
                    <Style>FMB_10.2.1_SearchTransactionsDateBG</Style>
                    <Placeholder></Placeholder>
                    <Frame X="190" Y="120" Width="90" Height="30" />
                    <ValidationEnabled>False</ValidationEnabled>
                    <VALID_END_DATE>01/01/2014</VALID_END_DATE>
     </txnSrcToDate>  
                
             
                
               

                <eStatementSubmitRq>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Go</Value>                      
                    <Style>FMB_10.2.1_SearchTransactions_GoButton</Style>
                    <ImgSrc>go_normal.png</ImgSrc>
                    <Target Action="Submit"></Target>
                    <Frame X="150" Y="180" Width="45" Height="27" />
                    
                </eStatementSubmitRq>
     
                <ButtonConfirm>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Cancel</Value>                      
                    <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                    <ImgSrc>cancel_normal.png</ImgSrc>
                    <Target Action="Back">iPhone_AccountHome</Target>
                    <Frame X="80" Y="180" Width="55" Height="27" />
                      </ButtonConfirm>
   
    
     </Column1>
            
        </Rec1>
    
    </SearchTransactionsFormGenericView>
    
   
    <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
 <mba:mbparam />
</EStatementCriteria>
