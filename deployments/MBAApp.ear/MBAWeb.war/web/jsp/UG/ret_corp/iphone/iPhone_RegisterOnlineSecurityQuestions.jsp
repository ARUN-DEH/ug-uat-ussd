<%@ include file="CommonInclude.jsp" %>
<c:set var="buildtype"  value="${requestScope['UI_CACHE_MANAGER'].cache['BUILD_TYPE']}" />

<iPhone_RegisterOnlineSecurityQuestions>
<NavigationHeader>
        <Type>Navigation</Type>
        <Title></Title>
        <ImgSrc>Finacle_Logo.png</ImgSrc>
        <Style></Style>
    </NavigationHeader> 
    
    
    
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
        <Content>Register for security question</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
    <HelpButton>
     <Type>Button</Type>
     <DisplayType>Image</DisplayType>
     <Style>FMB_10.2.1_LoginPage_SwitchUserButton_two</Style>
     <ImgSrc>faq_btn.png</ImgSrc>
     <Target Action="New">NonLoggedInnContextHelp_Android_Iphone&amp;helpPage=iPhone_RegisterOnlineSecurityQuestions&amp;__AUTHENTICATE__=true&amp;USER_TYPE=1&amp;AUTHENTICATION_REQUEST=True</Target>
    </HelpButton>
       
     <DashBoard_HelpButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_two</Style>
        <ImgSrc>faq_btn.png</ImgSrc>
        <Target Action="New">FMB_10.2.1_Accounts_SearchTransactions</Target>
    </DashBoard_HelpButton >
    	 <mba:set var="framesize" value="${(LOOP_COUNT + 5) * 40}"></mba:set>
    
    
       <SuccessPageForm_GenericView border="0">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericView" X="0" Y="35" Width="320" height="${framesize+200}"/>
        <Canvas>
            <Frame X="0" Y="45" Width="320" Height="${framesize+200}" Style=""/>
            <Column1>
                                
                <FirstHeaderImage>
                    <Type>Image</Type>
                    <ImgSrc></ImgSrc>
                    <AltText></AltText>
                    <Style>FMB_10.2.1_SearchTransaction_GenericBGImage</Style>
                    <Frame X="0" Y="0" Width="300" Height="${framesize+200}" />
                </FirstHeaderImage>
               
                    <mba:set var="ycordcheck" value="${0}"></mba:set>
              	    <mba:set var="ycordque" value="${0}"></mba:set>
	   				<mba:set var="yaddcordans" value="${23}"></mba:set>
	   				<mba:set var="yaddcordtext" value="${43}"></mba:set>
                
             <mba:forEach items="${SECURITY_QUESTIONS}" var="questions" varStatus="rowCounter" begin="0">
               
                                               
                <SECURITY_QUESTION${rowCounter.index+1}>
                    <Type>CheckBox</Type>
                    <Title></Title>
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                    <Options>
                        <Option>
							<Value><mba:out value="${questions.questionId}"/></Value>
                            <Checked>0</Checked>
                        </Option>
                    </Options>
                    <Frame X="-20" Y="${ycordcheck}" Width="80" Height="33" />  
                    <mba:set var="ycordcheck" value="${ycordcheck+70}"></mba:set>                            
                </SECURITY_QUESTION${rowCounter.index+1}>
                
                <Question${rowCounter.index+1}>
                    <Type>Display</Type>
                   <Style>FMB_10.2.1_NormalDisplayStyle</Style>
					 <Frame X="50" Y="${ycordque}" Width="250" Height="33" /> 
					 <Content>&#160;&#160;<mba:out value="${questions.questionDescription}"/></Content>					  
					 <mba:set var="ycordque" value="${ycordque+70}"></mba:set>   
                </Question${rowCounter.index+1}>

                <SECURITY_ANSWER${rowCounter.index+1}>
                    <Type>Text</Type>
                    <Title></Title>
                    <Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
					<Value></Value>
					<Size>80</Size>
					<Frame X="50" Y="${yaddcordtext}" Width="200" Height="22" />
                     <mba:set var="yaddcordtext" value="${yaddcordtext+70}"></mba:set>
                </SECURITY_ANSWER${rowCounter.index+1}> 
                 
 	</mba:forEach>
             
             
             <ContinueButton>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Submit</Value>                      
                    <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                    <ImgSrc>blueButtonRechargeMobile.png</ImgSrc>
                    <Target Action="Submit"></Target>
                    <Frame X="150" Y="${yaddcordtext-10}" Width="70" Height="30" />
                </ContinueButton>
                
                         

                <Skip_btn>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Skip</Value>                      
                    <Style>FMB_10.2.1_ChangeCreditLimit_CancelButton</Style>
                    <ImgSrc>go_normal.png</ImgSrc>
                    <Target Action="Submit"></Target>
                    <Frame X="75" Y="${yaddcordtext-10}" Width="70" Height="30" />
                </Skip_btn>    
                                     
               
            </Column1>
        </Canvas>
    </SuccessPageForm_GenericView>

<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>

</iPhone_RegisterOnlineSecurityQuestions>
           