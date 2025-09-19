<%@ include file="CommonInclude.jsp" %>
<iPhone_BillsList>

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
        <Content>Bill payment</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
      
     <!--<DashBoard_HelpButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_two</Style>
        <ImgSrc>faq_btn.png</ImgSrc>
        <Target Action="New">FMB_10.2.1_Accounts_SearchTransactions</Target>
    </DashBoard_HelpButton >-->
    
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

      <AccountTransferSegment>
        <Type>SegmentControl</Type>                                                                                       
        <SegmentFrame X="10" Y="35" Width="300" Height="35" />    
        <TargetFrame X="0" Y="75" Width="320" Height="420" />       
        <Style>FMB_10.2.1_TransferSegment</Style>
        <Segments>
			<Segment>
				<Title>Pending Bills</Title>                                                                               
                <Selected>1</Selected>
                <TransactionList_MainTable border="0.1">
					<Type>Table</Type>
					<Style></Style>
					<Mode View="GenericViewInTable" X="4" Y="0" Width="312" Height="300"/>
					<mba:set var="status" value="WTA"></mba:set>
					<mba:set var="noOfBills" value="0"></mba:set>
				<mba:forEach items="${ValueObject2}" var="bill">
				<mba:choose>
				<mba:when test="${bill.status eq status}">
				<mba:set var="noOfBills" value="${noOfBills+1}"></mba:set>
					<Rec1>
	            		<Frame X="0" Y="0" Width="312" Height="50" Style="FMB_10.2.1_Accounts_TransactionList_TableRowLightGray" TargetURL="iPhone_PendingBillDetailsUrlRq&amp;BillId=<mba:out value="${bill.billId}"/>"/>
	            		<Column1>
	                                            
			                <TransactionList_Date>
			                    <Type>Display</Type>
			                    <Content><mba:out value="${bill.beneficiaryName}"/></Content>
			                    <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray</Style>
			                    <Frame X="20" Y="5" Width="100" Height="27"/>
			                </TransactionList_Date><!--
	                
			                <TransactionList_Description>
			                    <Type>Display</Type>
			                    <Content><mba:out value="${bill.beneficiaryName}"/></Content>
			                    <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray</Style>
			                    <Frame X="20" Y="20" Width="150" Height="27"/>
			                </TransactionList_Description>
			                
			                --><TransactionList_Date>
			                    <Type>Display</Type>
			                    <Content><mba:out value="${bill.amount}"/></Content>
			                    <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray</Style>
			                    <Frame X="170" Y="5" Width="100" Height="27"/>
			                </TransactionList_Date>
			                
			                <TransactionList_Description>
			                    <Type>Display</Type>
			                    <Content>Due Date:<mba:out value="${bill.dueDate}"/></Content>
			                    <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray</Style>
			                    <Frame X="170" Y="20" Width="150" Height="27"/>
			                </TransactionList_Description>   
	                
	                        <ArrowImage>
		                        <Type>Image</Type>
		                        <ImgSrc>arrow.png</ImgSrc>
		                        <AltText></AltText>
		                        <Style>10.2.1_Dashboard_WelcomeImageStyle</Style>
		                        <Frame X="290" Y="20" Width="7" Height="10"/>
	                		</ArrowImage>                
	            		</Column1>
	        		</Rec1>
	        		</mba:when>
				</mba:choose>
				</mba:forEach>
				
				<mba:choose>
				<mba:when test="${noOfBills eq 0}">
				<!-- Removed target URL value since it should not be navigated on click of No pending bills -->
				<Rec1>
	            		<Frame X="0" Y="0" Width="312" Height="50" Style="FMB_10.2.1_Accounts_TransactionList_TableRowLightGray" TargetURL=""/>
	            		<Column1>
	                                            
			                <TransactionList_Date>
			                    <Type>Display</Type>
			                    <Content>No Pending Bills</Content>
			                    <Style>FMB_TableRowDisplayGray_Bills</Style>
			                    <Frame X="90" Y="0" Width="250" Height="40" />
			                </TransactionList_Date>
			                </Column1>
			                </Rec1>
			                </mba:when>
				</mba:choose>
    			</TransactionList_MainTable>
            </Segment>
            
            <Segment>
                <Title>Rejected Bills</Title>                                                                               
                <Selected>0</Selected>
                <TransactionList_MainTable_Rejected border="0.1">
			        <Type>Table</Type>
			        <Style></Style>
			        <Mode View="GenericViewInTable" X="4" Y="0" Width="312" Height="300"/>
			        <mba:set var="status" value="BRJ"></mba:set>
			        <mba:set var="noOfBills" value="0"></mba:set>
				<mba:forEach items="${ValueObject2}" var="bill">
				 <mba:choose>
				<mba:when test="${bill.status eq status}">
				<mba:set var="noOfBills" value="${noOfBills+1}"></mba:set>
			        <Rec1>
		            <Frame X="0" Y="0" Width="312" Height="50" Style="FMB_10.2.1_Accounts_TransactionList_TableRowLightGray" TargetURL="iPhone_RejectedBillDetailsUrlRq&amp;BillId=<mba:out value="${bill.billId}"/>"/>
		            <Column1>
		                                            
		                <TransactionList_Date>
		                    <Type>Display</Type>
		                    <Content><mba:out value="${bill.beneficiaryName}"/></Content>
		                    <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray</Style>
		                    <Frame X="20" Y="5" Width="100" Height="27"/>
		                </TransactionList_Date>
		                
		                <!--<TransactionList_Description>
		                    <Type>Display</Type>
		                    <Content><mba:out value="${bill.beneficiaryName}"/></Content>
		                    <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray</Style>
		                    <Frame X="20" Y="20" Width="150" Height="27"/>
		                </TransactionList_Description>
		                
		                --><TransactionList_Date>
		                    <Type>Display</Type>
		                    <Content><mba:out value="${bill.amount}"/></Content>
		                    <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray</Style>
		                    <Frame X="170" Y="5" Width="100" Height="27"/>
		                </TransactionList_Date>
		                
		                <TransactionList_Description>
		                    <Type>Display</Type>
		                    <Content>Due Date:<mba:out value="${bill.dueDate}"/></Content>
		                    <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray</Style>
		                    <Frame X="170" Y="20" Width="150" Height="27"/>
		                </TransactionList_Description>               
                
	                    <ArrowImage>
	                        <Type>Image</Type>
	                        <ImgSrc>arrow.png</ImgSrc>
	                        <AltText></AltText>
	                        <Style>10.2.1_Dashboard_WelcomeImageStyle</Style>
	                        <Frame X="290" Y="20" Width="7" Height="10"/>
	                	</ArrowImage>
            		</Column1>
        		</Rec1>
        		</mba:when>
				</mba:choose>
				</mba:forEach>
				
				<mba:choose>
				<mba:when test="${noOfBills eq 0}">
				<!-- Removed target URL value since it should not be navigated on click of No rejected bills -->
				<Rec1>
	            		<Frame X="0" Y="0" Width="312" Height="50" Style="FMB_10.2.1_Accounts_TransactionList_TableRowLightGray" TargetURL=""/>
	            		<Column1>
	                                            
			                <TransactionList_Date>
			                    <Type>Display</Type>
			                    <Content>No Rejected Bills</Content>
			                    <Style>FMB_TableRowDisplayGray_Bills</Style>
			                    <Frame X="90" Y="0" Width="250" Height="40" />
			                </TransactionList_Date>
			                </Column1>
			                </Rec1>
			                </mba:when>
				</mba:choose>
				
    		</TransactionList_MainTable_Rejected>
		</Segment>
	</Segments>
    </AccountTransferSegment>
    <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
</iPhone_BillsList>