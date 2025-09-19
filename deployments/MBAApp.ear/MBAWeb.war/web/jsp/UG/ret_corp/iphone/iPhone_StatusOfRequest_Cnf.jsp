<%@ include file="CommonInclude.jsp" %>

<iPhone_StatusOfRequest_Cnf>
    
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
    <DashBoard_MainHeader>
        <Type>Image</Type>
        <ImgSrc>tobbar_bg.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_LoginPage_Welcomeheader</Style>
    </DashBoard_MainHeader>
    
    <DashBoard_MainHeaderDisplay>
        <Type>Display</Type>
        <Content>Status of Requests</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
    <mba:Help/>
    
    <!--<DashBoard_HelpButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_two</Style>
        <ImgSrc>faq_btn.png</ImgSrc>
        <Target Action="New">FMB_10.2.1_Accounts_SearchTransactions</Target>
    </DashBoard_HelpButton >-->
    
    <DashBoard_SearchButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
        <ImgSrc>More_icon.png</ImgSrc>
        <Target Action="Submit"></Target>
    </DashBoard_SearchButton>

       
    
   		<!-- 		 <TransactionList_Date>
					<Type>Display</Type>
					<Content>Date</Content>
					<Style>FMB_10.2.1_Accounts_TransactionList_DescriptionDisplay</Style>
					
				</TransactionList_Date>

				<TransactionList_Amount>
					<Type>Display</Type>
					<Content>Ref. ID</Content>
					<Style>FMB_10.2.1_Accounts_TransactionList_DescriptionDisplay</Style>
				
				</TransactionList_Amount>

				<TransactionList_Status>
					<Type>Display</Type>
					<Content>Description</Content>
					<Style>FMB_10.2.1_Accounts_TransactionList_DescriptionDisplay</Style>
					
				</TransactionList_Status>
                
                <TransactionList_Status>
					<Type>Display</Type>
					<Content>Status</Content>
					<Style>FMB_10.2.1_Accounts_TransactionList_DescriptionDisplay</Style>					
				</TransactionList_Status>-->
	
	    
	    
	  <!--   <MiniStatement_Description>
        <Type>Image</Type>
        <ImgSrc>row1.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_Accounts_TransactionList_RecentImageTwo</Style>
    </MiniStatement_Description>
   <TransactionList_MainTable border="0.1">
		<Type>Table</Type>
		<Style></Style>
		<Mode View="GenericViewInTable" X="4" Y="27" Width="312" Height="27"/>
	
        <Frame X="0" Y="0" Width="312" Height="24" Style="FMB_10.2.1_Accounts_TransactionList_TableRowLightGray" TargetURL=""/>
				 
			<Column1>
    
    <MiniStatement_Date>
                <Type>Display</Type>
                <Content>Date</Content>
                <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray
					</Style>
                <Frame X="150" Y="-1" Width="100" Height="27" />
    </MiniStatement_Date>
    
    <MiniStatement_Description>
                <Type>Display</Type>
                <Content>Ref. ID</Content>
					<Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray
					</Style>
					<Frame X="10" Y="-1" Width="80" Height="27" />
    </MiniStatement_Description>
    
    <MiniStatement_CrDr>
                <Type>Display</Type>
                <Content>Description</Content>
                <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray
					</Style>
					<Frame X="150" Y="-1" Width="100" Height="27" />
    </MiniStatement_CrDr>
    
    <MiniStatement_Amount>
                <Type>Display</Type>
                <Content>Status</Content>
               <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray
					</Style>
					<Frame X="255" Y="-1" Width="80" Height="27" />
    </MiniStatement_Amount>
	    </Column1>
	</TransactionList_MainTable> 
	
	
     <TransactionList_MainTable border="0.1">
		<Type>Table</Type>
		<Style></Style>
		<Mode View="GenericViewInTable" X="4" Y="117" Width="312" Height="220"/>
		
		<mba:forEach items="${ValueObject1}" var="servicerequest" varStatus="loop" >
				<Rec1>
				
        <Frame X="0" Y="0" Width="312" Height="24" Style="${loop.index % 2 == 0 ? 'FMB_10.2.1_Accounts_TransactionList_TableRowLightGray' : 'FMB_10.2.1_Accounts_TransactionList_TableRowDarkGray'}" TargetURL=""/>
				 
			<Column1>

				<TransactionList_Date>
					<Type>Display</Type>
					<Content><mba:out value="${servicerequest.requestDate}"/></Content>
					<Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray
					</Style>
					<Frame X="10" Y="-1" Width="80" Height="27" />
				</TransactionList_Date>

				<TransactionList_Amount>
					<Type>Display</Type>
					<Content><mba:out value="${servicerequest.referenceId}"/></Content>
					<Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray
					</Style>
					<Frame X="90" Y="-1" Width="60" Height="27" />
				</TransactionList_Amount>

				<TransactionList_Desc>
					<Type>Display</Type>
					<Content><mba:out value="${servicerequest.reqDesc}"/></Content>
					<Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray
					</Style>
					<Frame X="150" Y="-1" Width="100" Height="27" />
				</TransactionList_Desc>
                
                <TransactionList_Status>
					<Type>Display</Type>
					<Content><mba:out value="${servicerequest.requestStatus}"/></Content>
					<Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray
					</Style>
					<Frame X="255" Y="-1" Width="80" Height="27" />
				</TransactionList_Status>



			</Column1>
		</Rec1>
		 </mba:forEach>

	</TransactionList_MainTable> -->
	
	    <TransactionList_Header>
        <Type>Image</Type>
        <ImgSrc>recent_trans.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_Request_StatusOfRequest_HeaderDisplayImage</Style>
    </TransactionList_Header>

    <TransactionList_Date>
        <Type>Display</Type>
        <Content>Date</Content>
        <Style>FMB_10.2.1_Request_StatusOfRequest_DateDisplay</Style>
    </TransactionList_Date>
    
    <TransactionList_RefID>
        <Type>Display</Type>
        <Content>Ref.ID</Content>
        <Style>FMB_10.2.1_Request_StatusOfRequest_RefIdDisplay</Style>
    </TransactionList_RefID>
    
    <TransactionList_Description>
        <Type>Display</Type>
        <Content>Description</Content>
        <Style>FMB_10.2.1_Request_StatusOfRequest_DescDisplay</Style>
    </TransactionList_Description>
    
    <TransactionList_Status>
        <Type>Display</Type>
        <Content>Status</Content>
        <Style>FMB_10.2.1_Request_StatusOfRequest_StatusDisplay</Style>
	</TransactionList_Status>
	
       
    <TransactionList_MainTable border="0.1">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericViewInTable" X="4" Y="50" Width="312" Height="260"/>
        <mba:forEach items="${ValueObject1}" var="servicerequest">
        <Rec1>
            <Frame X="0" Y="0" Width="312" Height="30" Style="FMB_10.2.1_Accounts_TransactionList_TableRowLightGray" TargetURL=""/>
            <Column1>
                
                
                 <Date>
                    <Type>Display</Type>
                    <Content><mba:out value="${servicerequest.requestDate}"/></Content>
                    <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray</Style>
                   <Frame X="10" Y="-1" Width="80" Height="27" />
                </Date>
                
                <RefID>
                    <Type>Display</Type>
                    <Content><mba:out value="${servicerequest.referenceId}"/></Content>
                    <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray</Style>
                   <Frame X="90" Y="-1" Width="60" Height="27" />
                </RefID>
                
                <Description>
                    <Type>Display</Type>
                    <Content><mba:out value="${servicerequest.reqDesc}"/></Content>
                    <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray</Style>
                   <Frame X="146" Y="-1" Width="100" Height="27" />
                </Description>
                
                <Status>
                    <Type>Display</Type>
                    <Content><mba:out value="${servicerequest.requestStatus}"/></Content>
                    <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray</Style>
                    <Frame X="245" Y="-1" Width="75" Height="27" />
                </Status>
                
               
                
                
                
            </Column1>
        </Rec1>
  </mba:forEach> 
   </TransactionList_MainTable>
    
    
                <AnotherRequest>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Make Another Request</Value>
                    <Style>10.2.1_SuccessPage_MakeAnotherTransfer_ButtonStyle</Style>
                    <ImgSrc>cancel_normal.png</ImgSrc>
                    <Target Action="Back"></Target>
                </AnotherRequest>
                                                                                      
        
                <SuccessPage_StopButton>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>OK</Value>
                    <Style>10.2.1_SuccessPage_OK_ButtonStyle2</Style>
                    <ImgSrc>make.png</ImgSrc>
                    <Target Action="Submit">iPhone_ServiceRqs</Target>
                </SuccessPage_StopButton>


    				<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
    
    
</iPhone_StatusOfRequest_Cnf>