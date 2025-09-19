<%@ include file="CommonInclude.jsp" %>
<iPhone_RegisterOtherChannelsConfirmation>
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
    
    
      <DashBoard_MainHeader>
        <Type>Image</Type>
        <ImgSrc>tobbar_bg.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_LoginPage_Welcomeheader</Style>
    </DashBoard_MainHeader>
    
    <DashBoard_MainHeaderDisplay>
        <Type>Display</Type>
        <Content>Register for Other Channels</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
    <mba:Help/>
    	 
  <mba:set var="NewRegisteredChannels" value="${NEW_REG_FLAVORS}"/>
<mba:set var="NewDeRegisteredChannels" value="${NEW_DEREG_FLAVORS}"/>
       <SuccessPageForm_GenericView border="0">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericView" X="0" Y="35" Width="320" height="70"/>
        <Canvas>
            <Frame X="0" Y="10" Width="320" Height="70" Style=""/>
            <Column1>                    
                <Display>
                    <Type>Display</Type>
                    <Content>Please Confirm the selection</Content>
                    <Style>FMB_10.2.1_Accounts_TransactionList_RecentDisplay_Black</Style>
                    <Frame X="15" Y="30" Width="280" Height="35" />
                </Display>                             
            </Column1>
        </Canvas>
    </SuccessPageForm_GenericView>
       
	<mba:if test="${NewRegisteredChannels.size()!='0'}">                
     <Display>
			<Type>Display</Type>
			<Content>Registration:</Content>
			<Style>FMB_10.6.x_NormalDisplay</Style>
			<!-- <Style>FBConfirmationMsgDisp</Style> -->
		</Display>
	 <mba:forEach items="${CHANNAL_ARRAY}" var="channal" varStatus="counter"> 	
	 	<mba:if test="${NewRegisteredChannels.contains(channal.getChannal_code())}">
		<Display>
			<Type>Display</Type>
			<Content><mba:out value="${channal.getChannal_Name()}" /></Content>
			<Style>FMB_10.6.x_NormalDisplay1</Style>
			<!-- <Style>FBConfirmationMsgDisp</Style> -->
		</Display>
		</mba:if>
	 </mba:forEach>
	</mba:if>
	           
    <mba:if test="${NewDeRegisteredChannels.size()!='0'}">
	 <Display>
			<Type>Display</Type>
			<Content>De-Registration:</Content>
			<Style>FMB_10.6.x_NormalDisplay</Style>
			<!-- <Style>FBConfirmationMsgDisp</Style> -->
		</Display>
		<mba:forEach items="${CHANNAL_ARRAY}" var="channal" varStatus="counter"> 	
	 	<mba:if test="${NewDeRegisteredChannels.contains(channal.getChannal_code())}">
		<Display>
			<Type>Display</Type> 
			<Content><mba:out value="${channal.getChannal_Name()}" /></Content>
			<Style>FMB_10.6.x_NormalDisplay1</Style>
			<!-- <Style>FBConfirmationMsgDisp</Style> -->
		</Display>
		</mba:if>
	<mba:if test="${NewDeRegisteredChannels.contains('G')}">     
    <ChannelG>
        <Type>Custom</Type> 
		<DataTypeName>G</DataTypeName> 
		<Data>G</Data>                
    </ChannelG> 
    </mba:if>
	 </mba:forEach>
	<mba:authorization/>
	</mba:if>    
	        
      <SelfEnroll_Channel_Cancel>
     <Type>Button</Type>
     <DisplayType>Image</DisplayType>
     <Value>Cancel</Value>
     <Style>FMB_10.2.1_ChangeCreditLimit_SubmitButton</Style>
     <ImgSrc>cancel_normal.png</ImgSrc>
     				<c:set var="buildtype"  value="${requestScope['UI_CACHE_MANAGER'].cache['BUILD_TYPE']}" />
                    <mba:choose>
                    <mba:when test="${buildtype eq 'Pwd'}">
                    <Target Action="New">iPhone_MorePageUserPwd</Target>
                    </mba:when>
                    <mba:otherwise>
                    <Target Action="New">iPhone_MorePage</Target>
                    </mba:otherwise>
                    </mba:choose>
     </SelfEnroll_Channel_Cancel>
     
     <SelfEnroll_OtherChannel_Confirm>
     <Type>Button</Type>
     <DisplayType>Image</DisplayType>
     <Value>Proceed</Value>
     <Style>FMB_10.2.1_ChangeCreditLimit_CancelButton</Style>
  	<ImgSrc>go_normal.png</ImgSrc>
     <Target Action="Submit"></Target>
     </SelfEnroll_OtherChannel_Confirm> 
   		    
        
 
<mba:mbparam/>
	
<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>

</iPhone_RegisterOtherChannelsConfirmation>
           