<%@ include file="CommonInclude.jsp"%>
<mba:set value="${IS_LOGIN}" var="loginstatus" scope="session"></mba:set> 
<Android_ContactUSDetails>
				<HeaderCustom>
                                <Type>Custom</Type>
                                <DataTypeName>PageHead</DataTypeName>
                                <Data>
                                                <Style1>FBHeadingLeft</Style1>             
                                                <Name>Contact Us</Name>
                                                <HeadIndicator>NotHead</HeadIndicator>
                                                <Dummy1>NA</Dummy1>
                                                <Dummy2>NA</Dummy2>
                                                <Dummy3>NA</Dummy3>
                                                <Dummy4>NA</Dummy4>
                                                <Dummy5>NA</Dummy5>
                                                
                                                <Icon1>alertson_normal.png</Icon1>
                                                <Link1>NoPageLink</Link1>
                                                
                                                <Icon2>statistics_normal.png</Icon2>
                                                <Link2>NoPageLink </Link2>
                                                
                                                <Icon3>sale_normal.png</Icon3>
                                                <Link3>NoPageLink </Link3>
                                                
                                                <Icon4>favourite_normal.png</Icon4>
                                                <Link4>NoPageLink</Link4>
                                                
                                                <Icon5>preferences_normal.png</Icon5>
                                                <Link5>NoPageLink</Link5>
                                                
                                                <Himg1>More_icon.png</Himg1>
                                                <Hlink1>NoPageLink</Hlink1>
                                                
                                             
                                                
                                                <Himg3>faq_btn_105.png</Himg3>
                                                <mba:choose>
                                         		<mba:when test="${loginstatus eq '' or loginstatus eq null}">
                                                <Hlink3>NonLoggedInnContextHelp_Android_Iphone&amp;helpPage=Android_ContactUSDetails&amp;__AUTHENTICATE__=__AUTHENTICATE__&amp;USER_TYPE=1&amp;AUTHENTICATION_REQUEST=True</Hlink3>
                                                 </mba:when>
     											 <mba:when test="${loginstatus eq 'Y'}">
     											 <mba:Help/>
     											 </mba:when>
     											 </mba:choose>
                                              <Endflg>EndHere</Endflg>
                                              <Flg>Y</Flg>

                                </Data>
                </HeaderCustom>

	<Combo2>
		<Type>Combo</Type>
		<Style>ComboDisplay</Style>
		<ComboList>
			<List>
				<Display>
					<Type>Display</Type>
					<Content>Current ${cm.cache['stateorregion']}:${cm.cache['selectedstateorregion']}</Content>
					<Style>ContactUS_new</Style>
				</Display>
			</List>

			<List>
			 <mba:choose>
				 <mba:when test="${loginstatus eq 'Y'}">		 
				<Modify>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Modify</Value>					
					<Style>rightModifyButton</Style>
					<OnClick>FB_contactFrd</OnClick>
				</Modify>
				 </mba:when>
				<mba:otherwise> 
				<__AUTHENTICATE__>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Modify</Value>					
					<Style>rightModifyButton</Style>
					<OnClick>FB_contactFrd</OnClick>
				</__AUTHENTICATE__>
				</mba:otherwise>	
				 </mba:choose>
			</List>
		</ComboList>
	</Combo2>

	<DivDataType>
		<Type>DIVStart</Type>
		<Style>FBTransactionDiv</Style>
		<Value>DivDataType</Value>
	</DivDataType>

	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	<mba:set var="counter" value="1"></mba:set>
	<mba:forEach 	items="${ValueObject4}" var="resultvo" varStatus="i">
	<mba:set var="counter" value="2"></mba:set>
	<Combo${i.count}>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>${resultvo.name }</Content>
					<Style>FBret_disp111</Style>
				</Text>
			</List>
			<List>
				<Link>
					<Type>PhoneNumber</Type>
					<Content>${resultvo.contactNumber }</Content>
					<TelURL>${resultvo.contactNumber }</TelURL>
					<AccessKey>1</AccessKey>
					<DisplayStyle>ICON</DisplayStyle>
					<IsHTTP>True</IsHTTP>
				</Link>
			</List>
		</ComboList>
	</Combo${i.count}>

	<Line>
			<Type>Line</Type>
			<Style>FBret_line</Style>
	</Line>
	</mba:forEach>
	<mba:if test="${counter==1}">
	<NoData>
	<Type>Display</Type>
	<Content>
	<mba:out  value="Sorry, No results available for your search criteria" />
	</Content>
	</NoData>
	</mba:if>
	
	
	<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	</DivDataType>
	<mba:choose>
     		<mba:when test="${loginstatus eq '' or loginstatus eq null}">		 
	<USER_TYPE>
		<Type>HiddenDisplay</Type>
		<Content>1</Content>
	</USER_TYPE>    
	<AUTHENTICATION_REQUEST>
		<Type>HiddenDisplay</Type>
		<Content>True</Content>
	</AUTHENTICATION_REQUEST>
 <CancelPage>
		<Type>HiddenDisplay</Type>
		<Content>HomePage.xml</Content>
	</CancelPage>
	</mba:when>
	</mba:choose>
	<DRPDWN_REGION>
		<Type>HiddenDisplay</Type>		
		<Content>${param.DRPDWN_REGION}</Content>
	</DRPDWN_REGION>
	<DRPDWN_STATE>
		<Type>HiddenDisplay</Type>
		
		<Content>${param.DRPDWN_STATE}</Content>
	</DRPDWN_STATE>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
	<Back>
               <Type>Custom</Type>
				<DataTypeName>CustomBack</DataTypeName>
              <Data>
                        <BackRqd>Y</BackRqd>
              </Data>        
    </Back>
</Android_ContactUSDetails>