<%@ include file="CommonInclude.jsp" %>
<c:set var="buildtype"  value="${requestScope['UI_CACHE_MANAGER'].cache['BUILD_TYPE']}" />
<c:set var="securityQueFlag"  value="${requestScope['UI_CACHE_MANAGER'].cache['SEC_QUE_FLAG']}" />
<mba:choose>	   
<mba:when test="${securityQueFlag eq 'Q' }">
<iPhone_AlreadyEbankSecQues>
<NavigationHeader>
        <Type>Navigation</Type>
        <Title></Title>
        <ImgSrc>Finacle_Logo.png</ImgSrc>
        <Style></Style>
    </NavigationHeader> 
    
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
    
    <mba:Help/>
  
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
             
             
             <SelfEnroll_AlreadyEbanking_SecQues_Submit>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Submit</Value>                      
                    <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                    <ImgSrc>blueButtonRechargeMobile.png</ImgSrc>
                    <Target Action="Submit"></Target>
                    <Frame X="150" Y="${yaddcordtext-10}" Width="70" Height="30" />
                </SelfEnroll_AlreadyEbanking_SecQues_Submit>
                
                         
    
                <SelfEnroll_AlreadyEbanking_SecQues_Skip>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Cancel</Value>                      
                    <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                    <ImgSrc>cancel_normal.png</ImgSrc>
                    <Target Action="Submit"></Target>
                    <Frame X="75" Y="${yaddcordtext-10}" Width="70" Height="30" />
                </SelfEnroll_AlreadyEbanking_SecQues_Skip>    
      
    	                                       
               
            </Column1>
        </Canvas>
    </SuccessPageForm_GenericView>

<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>

</iPhone_AlreadyEbankSecQues>
   
</mba:when>
<mba:otherwise>
   <jsp:forward page="iPhone_ChannelsSuccess.jsp"></jsp:forward>
</mba:otherwise>
</mba:choose>