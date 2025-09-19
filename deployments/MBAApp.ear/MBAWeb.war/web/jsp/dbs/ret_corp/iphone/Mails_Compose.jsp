<%@include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>

<Mails_Compose>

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
        <Content>Compose</Content>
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
        <Style>10.2.5_HeaderImage_One</Style>
        <ImgSrc>Mail_Home.png</ImgSrc>
        <Target Action="New">Mails_Menu</Target>
    </DashBoard_SearchButton1>
    
   <SearchTransactionsFormGenericView border="1">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericView" X="10" Y="40" Width="300" Height="140"/>
        <Rec1>
            <Frame X="10" Y="40" Width="300" Height="140" Style=""/>
            <Column1>
            
            <!--
                <FirstHeaderImage>
                    <Type>Image</Type>
                    <ImgSrc>bg1.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
                    <Frame X="0" Y="0" Width="300" Height="160" />
                </FirstHeaderImage>
            -->
               <ToDisplay>
                    <Type>Display</Type>
                    <Content>To</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="10" Y="13" Width="100" Height="30" />
                </ToDisplay>
                
                
                <TO_ID>
                    <Type>Options</Type>
                    <Title></Title>
                    <Options>
	                    <mba:forEach items="${cm.cache['TO_LIST']}" var="cocd" varStatus="position">
							<Option>
								<Content><mba:out value="${cocd.description}"/></Content>
                                 <Value><mba:out value="${cocd.code}"/></Value>
                            </Option>
						</mba:forEach>
                    </Options>
                    <Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
                    <Placeholder></Placeholder>
                    <Frame X="102" Y="-25" Width="180" Height="35" />                    
                </TO_ID> 

				<DateDisplay>
                    <Type>Display</Type>
                    <Content>Date</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="10" Y="45" Width="100" Height="30" />
                </DateDisplay>
                
                <MAIL_DATE>
                    <Type>Display</Type>
                    <Content><mba:out name="DATE_DISPLAY" object="cache"/></Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="102" Y="50" Width="150" Height="27" />
                </MAIL_DATE> 

				<SubjectDisplay>
                    <Type>Display</Type>
                    <Content>Subject</Content>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Frame X="10" Y="75" Width="100" Height="30" />
                </SubjectDisplay>
                
                <SUBJECT>
                   <Type>Text</Type>
                    <Title></Title>
                    <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
                    <Placeholder></Placeholder>
                    <Frame X="102" Y="80" Width="180" Height="30" /> 
                </SUBJECT>
                
                <MessageDisplay>
                    <Type>Display</Type>
                    <Content>Message</Content>
                     <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                     <Frame X="10" Y="105" Width="100" Height="30" />
                </MessageDisplay>
	
	 		</Column1>
            
        </Rec1>
        		
       </SearchTransactionsFormGenericView>    
         
				<MAIL_BODY>
					<Type>TextArea</Type>
                    <Title></Title>
                    <Style>TextArea_RMMails</Style>
                    <Placeholder></Placeholder>
                    <Rqd>True</Rqd>
					<Frame X="50" Y="150" Width="100" Height="200" />
				</MAIL_BODY>

				<CANCEL_COMPOSE>
				        <Type>Button</Type>
				        <DisplayType>Image</DisplayType>
				        <Value>Cancel</Value>
				        <Style>FMB_10.2.1_ReportLostCard_SubmitButton</Style>
				        <ImgSrc>greyButtonRechargeMobile.png</ImgSrc>
				        <Target Action="New">
                    	<mba:choose><mba:when test="${cm.cache['FOLDER_ID'] eq '' or cm.cache['FOLDER_ID'] eq null}"> 
									Mails_Menu
									</mba:when>
									<mba:otherwise>Mails_Inbox</mba:otherwise>
						</mba:choose>
					</Target>
				    </CANCEL_COMPOSE>
				    
				    <SEND_MAIL>
				        <Type>Button</Type>
				        <DisplayType>Image</DisplayType>
				        <Value>Send</Value>
				        <Style>FMB_10.2.1_ReportLostCard_CancelButton</Style>
				        <ImgSrc>go_normal.png</ImgSrc>
				        <Target Action="Submit"></Target>
				    </SEND_MAIL>
   
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>

</Mails_Compose>
