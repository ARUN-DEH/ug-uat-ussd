<%@ include file="CommonInclude.jsp" %>
<SelectRegistrationMode>
	<Combo1>
		<Type>Combo</Type>
		<Style>headerBarText</Style>
		<ComboList>			
			<List>
				<CancelRq>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value></Value>
					<Style>btnBack</Style>
					<ScaleFactor>.2</ScaleFactor>
					<ValidationEnabled>False</ValidationEnabled>
				</CancelRq>

				<message>
					<Type>Display</Type>
					<Content>Select Registration Mode</Content>
					<Style>headerText</Style>
				</message>	
			</List>

			<mba:Help/> 
		</ComboList>
	</Combo1>

	<mba:choose>
		<!-- SelectRegistrationMode -->
		<mba:when test="${REGISTRATION_MODE eq '2'}">
			<LineBreak>
				<Type>LineBreak</Type>
			</LineBreak>
		
			<RegisterOnline>
				<Type>HyperlinkDisplay</Type>
				<Content>Register Online</Content>
				<URL>SelfEnrollmentOnlineDetails&amp;__AUTHENTICATE__=True&amp;AUTHENTICATION_REQUEST=True&amp;USER_TYPE=1</URL>
				<Style>MainMenuStyle</Style>
			</RegisterOnline>
		
			<RegisterOffline>
				<Type>HyperlinkDisplay</Type>
				<Content>Register Offline</Content>
				<URL>SelfEnrollmentOfflineDetails&amp;__AUTHENTICATE__=True&amp;AUTHENTICATION_REQUEST=True&amp;USER_TYPE=1</URL>
				<Style>MainMenuStyle</Style>
			</RegisterOffline>
		
			<InquireRegistration>
				<Type>HyperlinkDisplay</Type>
				<Content>Inquire Registration Status</Content>
				<URL>SelfEnrollmentInquire&amp;__AUTHENTICATE__=True&amp;AUTHENTICATION_REQUEST=True&amp;USER_TYPE=1</URL>
				<Style>MainMenuStyle</Style>
			</InquireRegistration>
		
			<LineBreak>
				<Type>LineBreak</Type>
			</LineBreak>
		</mba:when>
	
		<!-- SelfEnrollmentOnlineDetails -->
		<mba:when test="${REGISTRATION_MODE eq '1'}">
			<jsp:forward page="SelfEnrollmentOnlineDetails.jsp"></jsp:forward>
		</mba:when>
	
		<!-- SelfEnrollmentOfflineDetails -->
		<mba:otherwise>
			<jsp:forward page="SelfEnrollmentOfflineDetails.jsp"></jsp:forward>
		</mba:otherwise>
	</mba:choose>
	
	<USER_TYPE>
		<Type>HiddenDisplay</Type>
		<Content>1</Content>
	</USER_TYPE>

	<helpPage>
		<Type>HiddenDisplay</Type>
		<Content>SelectRegistrationMode</Content>
	</helpPage>
	
	<CancelPage>
		<Type>HiddenDisplay</Type>
		<Content>HomePage.xml</Content>		
	</CancelPage>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>

</SelectRegistrationMode>
