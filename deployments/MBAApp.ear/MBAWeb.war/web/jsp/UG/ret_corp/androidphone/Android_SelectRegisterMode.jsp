<%@ include file="CommonInclude.jsp" %>
<Android_SelectRegisterMode>

	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>User Registrations</Name>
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
			
<!-- 		<Himg2>search.png</Himg2>
            <URL>Android_TxnHistory&amp;menuId=TRNHIS</URL>
 -->			
			<!--<Himg3>faq_btn.png</Himg3>
			<Hlink3>NoPageLink</Hlink3>-->
		<!-- 	<Himg3>faq_btn_105.png</Himg3>
			<Hlink3>NonLoggedInnContextHelp_Android_Iphone&amp;helpPage=Android_SelectRegisterMode&amp;__AUTHENTICATE__=__AUTHENTICATE__&amp;USER_TYPE=1&amp;AUTHENTICATION_REQUEST=True</Hlink3>
			 -->
			 <mba:Help/>
			 <Endflg>EndHere</Endflg>
             <Flg>N</Flg>
		</Data>
	</HeaderCustom>

	

 	<DivDataType>
		<Type>DIVStart</Type>
		<Style>akhil_fbSearchTransactiondiv</Style>
		<Value>DivDataType</Value>
	</DivDataType>
	
	
	
	<mba:cget name="REGISTRATION_MODE" var="flag" />
	<mba:choose>
		<!-- Online Registration -->
		<mba:when test="${flag eq '1' }">
			<jsp:forward page="Android_SelfEnrollmentOnlineDetails.jsp"></jsp:forward>
		</mba:when>
	
		<!-- Offline Registration -->
		<mba:when test="${flag eq '0' }">
			<jsp:forward page="Android_SelfEnrollmentOfflineDetails.jsp"></jsp:forward>
		</mba:when>
		
		<!-- Select Register Mode -->
		<mba:otherwise>
			<SelfEnroll_Online>
				<Type>Button</Type>
				<DisplayType>Submit</DisplayType>
				<Value>Register Online</Value>
				<Style>footertext2</Style>
				<!-- <OnClick>Android_Autherization_DebitcrdDetails.xml</OnClick> -->
			</SelfEnroll_Online>
			<SelfEnroll_Offline>
				<Type>Button</Type>
				<DisplayType>Submit</DisplayType>
				<Value>Register Offline</Value>
				<Style>footertext2</Style>
				<!-- <OnClick>FB_Activation1</OnClick> -->
			</SelfEnroll_Offline>
			<Inquire_status>
				<Type>Button</Type>
				<DisplayType>Submit</DisplayType>
				<Value>Inquire Registrations Status</Value>
				<Style>footertext2</Style>
				<!-- <OnClick>FB_Activation1</OnClick> -->
			</Inquire_status>

			<%-- <jsp:forward page="Android_SelectRegisterModeDummy.jsp"></jsp:forward> --%>
		</mba:otherwise>
	</mba:choose>

    <DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
    </DivDataType>
    
	<lb>
		<Type>LineBreak</Type>
	</lb>
	
	<lb>
		<Type>LineBreak</Type>
	</lb>

	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>

	<mba:mbparam/>

 	<USER_TYPE>
		<Type>HiddenDisplay</Type>
		<Content>1</Content>
	</USER_TYPE>
	
	<!-- <Language>
		<Type>HiddenDisplay</Type>
		<Content>en</Content>
	</Language> -->
	
	<!-- <AUTHENTICATION_REQUEST>
		<Type>HiddenDisplay</Type>
		<Content>True</Content>
	</AUTHENTICATION_REQUEST> -->
	<Back>
			<Type>Custom</Type>
			<DataTypeName>Back</DataTypeName>
			<Data>
				<BackRqd>N</BackRqd>
			</Data>
			<OnClick>Android_Ministatement</OnClick>
	</Back>
</Android_SelectRegisterMode>
