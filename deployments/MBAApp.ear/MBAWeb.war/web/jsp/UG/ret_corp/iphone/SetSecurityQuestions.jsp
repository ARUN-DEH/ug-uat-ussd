<%@ include file="CommonInclude.jsp" %>
<SetSecurityQuestions>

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
		<Content>Set Security Questions</Content>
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
    
	 <mba:set var="framesize" value="${(LOOP_COUNT + 5) * 40}"></mba:set>
	 <SearchTransactionsFormGenericView border="1">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericView" X="9" Y="100" Width="300" Height="${framesize+200}"/>
        <Rec1>
            <Frame X="9" Y="60" Width="300" Height="${framesize+200}" Style=""/>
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
                    <Style>FMB_10.2.1_NormalDisplayStyle</Style>
					<Title></Title>
					<Options>
						<Option>
							<Content></Content>
							<Value><mba:out value="${questions.questionId}"/></Value>
						</Option>
					</Options>
					<Frame X="-20" Y="${ycordcheck}" Width="80" Height="33" />  
                    <mba:set var="ycordcheck" value="${ycordcheck+70}"></mba:set>     
					</SECURITY_QUESTION${rowCounter.index+1}>
					
					<Question${rowCounter.index+1}>
						<Type>Display</Type>
						<Content><mba:out value="${questions.questionDescription}"/></Content>
						<Style>FMB_10.2.1_NormalDisplayStyle</Style>
					 <Frame X="50" Y="${ycordque}" Width="250" Height="33" />  
					 <mba:set var="ycordque" value="${ycordque+70}"></mba:set>     
					</Question${rowCounter.index+1}>
					
					<Answer>
						<Type>Display</Type>
						<Content>Answer</Content>
						<Style>FMB_10.2.1_NormalDisplayStyle</Style>
					    <Frame X="50" Y="${yaddcordans}" Width="250" Height="20" />  
					     <mba:set var="yaddcordans" value="${yaddcordans+70}"></mba:set>     
					</Answer>
		
				
	
					<SECURITY_ANSWER${rowCounter.index+1}>
					<Title></Title>
					<Type>Text</Type>
					<Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
					<Value></Value>
					<Size>80</Size>
					<Frame X="50" Y="${yaddcordtext}" Width="200" Height="22" />
                     <mba:set var="yaddcordtext" value="${yaddcordtext+70}"></mba:set>     
					</SECURITY_ANSWER${rowCounter.index+1}>
					
					
	</mba:forEach>
                 
                <ConfirmRq>
     			<Type>Button</Type>
     			 <DisplayType>Image</DisplayType>
    			 <Value>Submit</Value>
    			 <Style>10.2.1_SuccessPage_OkButton</Style>
  				  <ImgSrc>go_normal.png</ImgSrc>
   				  <Target Action="Submit"></Target>
   				  <Frame X="115" Y="${yaddcordtext-10}" Width="70" Height="27" />
    			 </ConfirmRq> 
    			 
    			  
                
            </Column1>
            
            
        </Rec1>
    </SearchTransactionsFormGenericView>
	
     
     
   		
	
 
   <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
</SetSecurityQuestions>

	



