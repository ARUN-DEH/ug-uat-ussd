<%@include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>

<Mails_Inbox>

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
    
    <mba:mbparam/>
    
    <DashBoard_MainHeader>
        <Type>Image</Type>
        <ImgSrc>tobbar_bg.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_LoginPage_Welcomeheader</Style>
    </DashBoard_MainHeader>
    
    <DashBoard_MainHeaderDisplay>
        <Type>Display</Type>
        <Content>Inbox <mba:if test="${cm.cache['INBOX_LIST_UNREAD_COUNT'] ne '0'}"> (<mba:out object="cache" name="INBOX_LIST_UNREAD_COUNT"/>)</mba:if></Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    <mba:favorite/>
   
    <mba:Help/> 
    
    <DashBoard_SearchButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
        <ImgSrc>More_icon.png</ImgSrc>
        <Target Action="Submit"></Target>
    </DashBoard_SearchButton>
   
    <DashBoard_SearchButton1>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>10.2.5_HeaderImage_Two</Style>
        <ImgSrc>Mail_Home.png</ImgSrc>
        <Target Action="New">Mails_Menu</Target>
    </DashBoard_SearchButton1>
     
    <DashBoard_ComposeButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>10.2.5_HeaderImage_One</Style>
        <ImgSrc>Compose_Mail.png</ImgSrc>
        <Target Action="Submit">Mails_Compose&amp;FOLDER_ID=IB&amp;menuId=MCOMP</Target>
    </DashBoard_ComposeButton> 
	
	<mba:choose>
		<mba:when test="${cm.cache['NO_MAILS'] eq 'Y'}">
			<SuccessPage_SuccessMessagebackgroundDisplay>
		        <Type>Image</Type>
		        <ImgSrc>topstrip.png</ImgSrc>
		        <AltText></AltText>
		        <Style>10.2.1_SuccessPage_Message_ButtonStyle_Large</Style>
	     	</SuccessPage_SuccessMessagebackgroundDisplay>
	
		    <MessageDisplay>
		        <Type>Display</Type>
		        <Content><mba:out name="NO_MAILS_MSG" object="cache"/></Content>
		        <Style>10.2.1_SuccessPage_HeaderLabel11</Style>
		   </MessageDisplay>
	   </mba:when>
	<mba:otherwise>
	

	<mba:set var="unread" value="U"></mba:set>
	
	         
        
	<TransactionList_MainTable border="0.1">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericViewInTable" X="5" Y="30" Width="310" Height="275"/>
            
        <mba:forEach items="${cm.cache['INBOX_LIST']}" var="mail">
        
        <Rec1>
            <Frame X="0" Y="0" Width="312" Height="55" Style="FMB_10.2.1_Accounts_TransactionList_TableRowLightGray" />
            <Column1>
                
                <MBOX_ID>
					<Type>CheckBox</Type>
					<Title></Title>
					<DisplayStyle>continous</DisplayStyle>
					<Style></Style>
					<Options>
							<Option>
								<Content></Content>
								<Value>${mail.mboxID}</Value>
								<Checked>0</Checked>
							</Option>
					</Options>
					<Frame X="5" Y="10" Width="30" Height="30"/>
				</MBOX_ID>
			
				<FROM_ID>
					<Type>Display</Type>
					<Content><mba:out value="${mail.fromID}"/></Content>
					<mba:choose>
						<mba:when test="${mail.mailStatus eq unread}">
							<Style>10.2.1_FMB_LocationSrchDetailsBoldDisplay</Style>
						</mba:when>
					    <mba:otherwise>
							<Style>10.2.1_FMB_LocationSrchDetailsPhNoDisplay</Style>
						</mba:otherwise>
					</mba:choose>
					<Frame X="45" Y="10" Width="150" Height="20"/>
				</FROM_ID>
				
				<MAIL_SUBJECT>
					<Type>HyperlinkDisplay</Type>
					<Content><mba:out value="${mail.mailSubject}"/></Content>
					<mba:choose>
						<mba:when test="${mail.mailStatus eq unread}">
							<Style>10.2.1_FMB_LocationSrchDetailsBoldDisplay</Style>
						</mba:when>
					    <mba:otherwise>
							<Style>10.2.1_FMB_LocationSrchDetailsPhNoDisplay</Style>
						</mba:otherwise>
					</mba:choose>
					<URL>Mails_Inbox_Detail&amp;MBOX_ID=<mba:out value="${mail.mboxID}"/></URL>
					<Frame X="34" Y="25" Width="150" Height="20"/>
				</MAIL_SUBJECT>
				
				<MAIL_DATE>
					<Type>Display</Type>
					<Content><mba:out value="${mail.mailDate}"/></Content>
					<mba:choose>
						<mba:when test="${mail.mailStatus eq unread}">
							<Style>10.2.1_FMB_LocationSrchDetailsBoldDisplay</Style>
						</mba:when>
					    <mba:otherwise>
							<Style>10.2.1_FMB_LocationSrchDetailsPhNoDisplay</Style>
						</mba:otherwise>
					</mba:choose>
					<Frame X="200" Y="20" Width="90" Height="20"/>
				</MAIL_DATE>
               
               <ArrowImage>
                        <Type>Image</Type>
                        <ImgSrc>arrow.png</ImgSrc>
                        <AltText></AltText>
                        <Style>10.2.1_Dashboard_WelcomeImageStyle</Style>
                        <Frame X="290" Y="20" Width="7" Height="10"/>
                </ArrowImage>
          </Column1>
        </Rec1>
        
     	</mba:forEach>
         	
    </TransactionList_MainTable>
    
     <SuccessPageForm_GenericView border="0">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericView" X="130" Y="320" Width="60" height="30"/>
        <Canvas>
            <Frame X="130" Y="320" Width="60" Height="30" Style=""/>
            <Column1>
                
                
			<MAIL_DELETE>
		        <Type>Button</Type>
		        <DisplayType>Image</DisplayType>
		        <Value>Delete</Value>                      
		        <Style>FMB_10.2.1_Mails_DeleteButton</Style>
		        <ImgSrc>go_normal.png</ImgSrc>
		        <Target Action="Submit"></Target>
		        <Frame X="0" Y="0" Width="60" Height="30"/>
		    </MAIL_DELETE>	
		    </Column1>
		    
		   </Canvas>
		   </SuccessPageForm_GenericView>

	</mba:otherwise>
	</mba:choose>
	
		
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	

</Mails_Inbox>
