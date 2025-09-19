<%@ include file="CommonInclude.jsp" %>
<RegisterSetPassword>
	<JavaScriptFile>passwordIndicator.js</JavaScriptFile>
	<JavaScriptFile>Njquery-5.js</JavaScriptFile>
	<JavaScriptFile>Njquery-jcryption.js</JavaScriptFile>
	<JavaScriptFile>Nencrypt.js</JavaScriptFile>

	<Combo1>
		<Type>Combo</Type>
		<Style>headerBarText</Style>
		<ComboList>
			<List>
				<Heading>
					<Type>Display</Type>
					<Content>Set Password</Content>
					<Style>headerText</Style>
				</Heading>
			</List>

			<mba:Help/>

			<List>
				<__BACK__>
					<Type>Button</Type>
					<BtnValue></BtnValue>
					<Value>Back</Value>
					<Style>btnBack</Style>
					<ScaleFactor>.2</ScaleFactor>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</__BACK__>
			</List>
		</ComboList>
	</Combo1>

	<mba:set var="ShowSuccess" value="${SHOW_SUCCESS_PAGE}"/>
	<mba:set var="NewChannels" value="${NEW_REG_FLAVORS}"/>	
	<mba:if test="${ShowSuccess=='N'}">	
		<mba:if test="${NewChannels.contains('S')}">	
			<SMS>
				<Type>Display</Type>
				<Content>SMS</Content>
				<Style>BodytextCol1</Style>
			</SMS>
		
			<smspassword>
				<Type>Password</Type>
				<Title>Enter New SMS Password</Title>
				<Value></Value>
				<Event name="OnFocus" method="check(this,IndText1,'IndBlock1',10)"/>
				<Style>Bodytext</Style>
			</smspassword>
		
			<LineBreak>
				<Type>LineBreak</Type>
			</LineBreak>
		
			<StrengthIndicator1>
				<Type word-wrap="True">Combo</Type>
				<ComboList>
				<List>
					<IndText1>
						<Type>Display</Type>
						<Content>Password Strength:</Content>
						<Style>displayBlockStyle</Style>
					</IndText1>			
				</List>		
				<List>
					<IndBlock11>
						<Type>Display</Type>
						<Content></Content>
						<Style>innerBlockStyle</Style>
					</IndBlock11>
					<IndBlock12>
						<Type>Display</Type>
						<Content></Content>
						<Style>innerBlockStyle</Style>
					</IndBlock12>
				</List>
				<List>
					<IndBlock13>
						<Type>Display</Type>
						<Content></Content>
						<Style>innerBlockStyle</Style>
					</IndBlock13>	
					<IndBlock14>
						<Type>Display</Type>
						<Content></Content>
						<Style>innerBlockStyle</Style>
					</IndBlock14>
				</List>
				<List>			
					<IndBlock15>
						<Type>Display</Type>
						<Content></Content>
						<Style>innerBlockStyle</Style>
					</IndBlock15>
					<IndBlock16>
						<Type>Display</Type>
						<Content></Content>
						<Style>innerBlockStyle</Style>
					</IndBlock16>
		
				</List>
				<List>
					<IndBlock17>
						<Type>Display</Type>
						<Content></Content>
						<Style>innerBlockStyle</Style>
					</IndBlock17>
					<IndBlock18>
						<Type>Display</Type>
						<Content></Content>
						<Style>innerBlockStyle</Style>
					</IndBlock18>
				</List>
				<List>
					<IndBlock19>
						<Type>Display</Type>
						<Content></Content>
						<Style>innerBlockStyle</Style>
					</IndBlock19>
					<IndBlock110>
						<Type>Display</Type>
						<Content></Content>
						<Style>innerBlockStyle</Style>
					</IndBlock110>
				</List>
				</ComboList>
				<Style>indDivStyle</Style>
			</StrengthIndicator1>
	
			<LineBreak>
				<Type>LineBreak</Type>
			</LineBreak>
		
			<smspassword_confirm>
				<Type>Password</Type>
				<Title>Confirm New SMS Password</Title>
				<Value></Value>
				<Style>Bodytext</Style>
			</smspassword_confirm>
		</mba:if>
		
		<mba:if test="${NewChannels.contains('U')}"> 
			<USSD>
				<Type>Display</Type>
				<Content>USSD</Content>
				<Style>BodytextCol1</Style>
			</USSD>
		
			<ussdpin>
				<Type>Password</Type>
				<Title>Enter New USSD PIN</Title>
				<Value></Value>
				<Style>Bodytext</Style>
			</ussdpin>
		
			<ussdpin_confirm>
				<Type>Password</Type>
				<Title>Confirm New USSD PIN</Title>
				<Value></Value>
				<Style>Bodytext</Style>
			</ussdpin_confirm>
		</mba:if>

		<BtnContinue>
			<Type>Button</Type>
			<DisplayType>Submit</DisplayType>
			<Value>Submit</Value>
			<Style>selectButton</Style>
		</BtnContinue>
	</mba:if>

 	<mba:if test="${ShowSuccess=='Y'}">	
	   <jsp:forward page="RegisterSuccess.jsp"></jsp:forward>
	</mba:if>	

	<helpPage>
		<Type>HiddenDisplay</Type>
		<Content>RegisterSetPassword</Content>
	</helpPage>
	
	<PWD_STRENGTH_RULES_CUSTOM>
		<Type>Custom</Type>
		<DataTypeName>PWD_STRENGTH_RULES_CUSTOM</DataTypeName>
		<Data>
			<Content><mba:out name="WEAK_PWD_RULE" object="cache"/></Content>
			<Content><mba:out name="FAIR_PWD_RULE" object="cache"/></Content>
			<Content><mba:out name="STRONG_PWD_RULE" object="cache"/></Content>
			<Content><mba:out name="VSTRONG_PWD_RULE" object="cache"/></Content>
			<Content><mba:out name="MIN_LENGTH_OF_PASSWORD" object="cache"/></Content>
		</Data>
	</PWD_STRENGTH_RULES_CUSTOM>

	<PWD_STRENGTH_INDICATOR>
		<Type>Custom</Type>
        <DataTypeName>PWD_STRENGTH_INDICATOR</DataTypeName>
        <Data>
           <Content><mba:out name="PWD_FIELDS" object="cache"/></Content>
        </Data>
	</PWD_STRENGTH_INDICATOR>

	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>

</RegisterSetPassword>
