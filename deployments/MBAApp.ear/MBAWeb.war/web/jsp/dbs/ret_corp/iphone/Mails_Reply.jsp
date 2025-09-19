<%@include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>

<Mails_Reply>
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
        <Content>Inbox</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
   
    <mba:Help/> 
    
    <DashBoard_SearchButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
        <ImgSrc>More_icon.png</ImgSrc>
        <Target Action="Submit"></Target>
    </DashBoard_SearchButton>
    

	
	<mba:set var="mailDetail" value="${cm.cache['MAIL_DETAIL']}"/>
	
	<SearchTransactionsFormGenericView border="1">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericView" X="10" Y="35" Width="300" Height="100"/>
        <Rec1>
            <Frame X="10" Y="35" Width="300" Height="100" Style=""/>
            <Column1>
                
                <ToDisplay>
                    <Type>Display</Type>
                    <Content>To</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="10" Y="10" Width="100" Height="30" />
                </ToDisplay>
                
                
                <TO_ID>
                    <Type>Display</Type>
                    <Content>${mailDetail.toID_Display}</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="102" Y="10" Width="200" Height="30" />                     
                </TO_ID> 

				<SubjectDisplay>
                    <Type>Display</Type>
                    <Content>Subject</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                   <Frame X="10" Y="35" Width="100" Height="40" />
                </SubjectDisplay>
                
                <MAIL_SUBJECT>
                    <Type>Display</Type>
                    <Content>${mailDetail.mailViewSubject}</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                   <Frame X="102" Y="35" Width="200" Height="40" />
                </MAIL_SUBJECT> 
	
				<!--<DateDisplay>
                    <Type>Display</Type>
                    <Content>Date</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="10" Y="55" Width="100" Height="30" />
                </DateDisplay>
                
                <MAIL_DATE>
                   <Type>Display</Type>
                    <Content>${mailDetail.mail.mailDate}</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="102" Y="55" Width="200" Height="30" /> 
                </MAIL_DATE>
                
                --><MessageDisplay>
                    <Type>Display</Type>
                    <Content>Message</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="10" Y="65" Width="100" Height="30" />
                </MessageDisplay>
                
		</Column1>
            
        </Rec1>
    </SearchTransactionsFormGenericView>
	
	<MAIL_BODY>
              <Type>TextArea</Type>
              <Title></Title>
              <Placeholder></Placeholder>
              <TRows>30</TRows>
              <TCols>300</TCols>
              <Rqd></Rqd>
              <Style>TextArea_RM_Reply</Style>
    </MAIL_BODY>
				<MAIL_BODY_HISTORY>
					<Type>TextArea</Type>
					<PlaceHolder>TextArea1</PlaceHolder>
					<Value>From : ${mailDetail.mail.fromID}&#10;Subject : ${mailDetail.mail.mailSubject}&#10;Date : ${mailDetail.mail.mailDate}&#10;&#10;${mailDetail.mailBody}
					</Value>
					<Rqd>False</Rqd>
					<Style>TextArea_RMMails</Style>
				</MAIL_BODY_HISTORY>
				
          
               
               <CANCEL_REPLY>
				        <Type>Button</Type>
				        <DisplayType>Image</DisplayType>
				        <Value>Cancel</Value>
				        <Style>FMB_10.2.1_ReportLostCard_SubmitButton</Style>
				        <ImgSrc>greyButtonRechargeMobile.png</ImgSrc>
				        <Target Action="Back">Mails_Inbox</Target>
				    </CANCEL_REPLY>
				    
				    <SEND_MAIL>
				        <Type>Button</Type>
				        <DisplayType>Image</DisplayType>
				        <Value>Send</Value>
				        <Style>FMB_10.2.1_ReportLostCard_CancelButton</Style>
				        <ImgSrc>go_normal.png</ImgSrc>
				        <Target Action="Submit"></Target>
				    </SEND_MAIL>
               
            
 
	<FOLDER_IDS>
		<Type>HiddenDisplay</Type>
		<Content>${mailDetail.mail.folderIDS}</Content>
	</FOLDER_IDS>
	
	<TO_ID>
		<Type>HiddenDisplay</Type>
		<Content>${mailDetail.toID_View}</Content>
	</TO_ID>
	
	<SUBJECT>
		<Type>HiddenDisplay</Type>
		<Content>${mailDetail.mailViewSubject}</Content>
	</SUBJECT>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>

</Mails_Reply>
