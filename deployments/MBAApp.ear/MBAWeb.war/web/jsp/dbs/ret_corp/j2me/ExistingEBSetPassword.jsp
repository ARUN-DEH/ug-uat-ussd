<%@ include file="CommonInclude.jsp" %>
<ExistingEBSetPassword>
	<JavaScriptFile>web/js/en/passwordIndicator.js</JavaScriptFile>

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

	<mba:set var="NewChannels" value="${NEW_REG_FLAVORS}"/>	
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
	
		<StrengthIndicator1>
			<Type>Combo</Type>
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

	<c:set var="buildtype" value="${requestScope['UI_CACHE_MANAGER'].cache['BUILD_TYPE']}" />
	<CancelRq>
		<Type>Button</Type>
		<DisplayType>Button</DisplayType>
		<Value>Cancel</Value>
		<Style>selectButton</Style>
		<mba:choose>
			<mba:when test="${buildtype eq 'Pwd'}">
				<OnClick>SignOnRetRq_Pwd</OnClick>			
			</mba:when>
			<mba:otherwise>
				<OnClick>SignOnRetRq_OTP</OnClick>			
			</mba:otherwise>  
	    </mba:choose>   
 	</CancelRq>
	
	<helpPage>
		<Type>HiddenDisplay</Type>
		<Content>ExistingEBSetPassword</Content>
	</helpPage>
	
	<minPwdLength>
	   	<Type>HiddenDisplay</Type>
	   	<Content><mba:out name="MIN_LENGTH_OF_PASSWORD" object="cache"/></Content>
	</minPwdLength>
	<pwdWeak>
		<Type>HiddenDisplay</Type>
		<Content><mba:out name="WEAK_PWD_RULE" object="cache"/></Content>
	</pwdWeak>
	<pwdFair>
		<Type>HiddenDisplay</Type>
		<Content><mba:out name="FAIR_PWD_RULE" object="cache"/></Content>
	</pwdFair>
	<pwdStrong>
		<Type>HiddenDisplay</Type>
		<Content><mba:out name="STRONG_PWD_RULE" object="cache"/></Content>
	</pwdStrong>
	<pwdVStrong>
		<Type>HiddenDisplay</Type>
		<Content><mba:out name="VSTRONG_PWD_RULE" object="cache"/></Content>
	</pwdVStrong>

	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>

</ExistingEBSetPassword>
