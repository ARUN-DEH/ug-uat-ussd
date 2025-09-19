<%@ include file="CommonInclude.jsp" %>
<SelfEnrollmentSetPassword>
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
		</ComboList>
	</Combo1>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<mba:cget name="NEXT_CHANNEL_PAGE" var="flag" />
	<mba:choose>
		<mba:when test="${flag eq 'SMSUSSD'}">
			<SMS>
				<Type>Display</Type>
				<Content>SMS</Content>
				<Style>BodytextCol1</Style>
			</SMS>
		
			<LineBreak>
				<Type>LineBreak</Type>
			</LineBreak>
		
			<Display>
				<Type>Display</Type>
				<Content>Enter New SMS Password</Content>
				<Style>Bodytext</Style>
			</Display>
		
			<LginNewPwd>
				<Type>Password</Type>
				<Value></Value>
				<Event name="OnFocus" method="check(this,IndText1,'IndBlock1',10)"/>
				<Style>Bodytext</Style>
			</LginNewPwd>
		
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

			<Display>
				<Type>Display</Type>
				<Content>Confirm New SMS Password</Content>
				<Style>Bodytext</Style>
			</Display>
		
			<ConfrmLginNewPwd>
				<Type>Password</Type>
				<Value></Value>
				<Style>Bodytext</Style>
			</ConfrmLginNewPwd>
		
			<LineBreak>
				<Type>LineBreak</Type>
			</LineBreak>
		
			<LineBreak>
				<Type>LineBreak</Type>
			</LineBreak>
		
			<USSD>
				<Type>Display</Type>
				<Content>USSD</Content>
				<Style>BodytextCol1</Style>
			</USSD>
		
			<LineBreak>
				<Type>LineBreak</Type>
			</LineBreak>
		
			<Display>
				<Type>Display</Type>
				<Content>Enter New USSD PIN</Content>
				<Style>Bodytext</Style>
			</Display>
		
			<USSDPwd>
				<Type>Password</Type>
				<Value></Value>
				<Style>Bodytext</Style>
			</USSDPwd>
		
			<Display>
				<Type>Display</Type>
				<Content>Confirm New USSD PIN</Content>
				<Style>Bodytext</Style>
			</Display>
		
			<cnfrmnewUSSD>
				<Type>Password</Type>
				<Value></Value>
				<Style>Bodytext</Style>
			</cnfrmnewUSSD>
		</mba:when>

		<mba:when test="${flag eq 'SMS'}">
			<SMS>
				<Type>Display</Type>
				<Content>SMS</Content>
				<Style>BodytextCol1</Style>
			</SMS>
		
			<LineBreak>
				<Type>LineBreak</Type>
			</LineBreak>
		
			<Display>
				<Type>Display</Type>
				<Content>Enter New SMS Password</Content>
				<Style>Bodytext</Style>
			</Display>
		
			<LginNewPwd>
				<Type>Password</Type>
				<Value></Value>
				<Event name="OnFocus" method="check(this,IndText1,'IndBlock1',10)"/>
				<Style>Bodytext</Style>
			</LginNewPwd>
		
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

			<Display>
				<Type>Display</Type>
				<Content>Confirm New SMS Password</Content>
				<Style>Bodytext</Style>
			</Display>
		
			<ConfrmLginNewPwd>
				<Type>Password</Type>
				<Value></Value>
				<Style>Bodytext</Style>
			</ConfrmLginNewPwd>
		</mba:when>

		<mba:when test="${flag eq 'USSD'}">
			<USSD>
				<Type>Display</Type>
				<Content>USSD</Content>
				<Style>BodytextCol1</Style>
			</USSD>
		
			<LineBreak>
				<Type>LineBreak</Type>
			</LineBreak>
		
			<Display>
				<Type>Display</Type>
				<Content>Enter New USSD PIN</Content>
				<Style>Bodytext</Style>
			</Display>
		
			<USSDPwd>
				<Type>Password</Type>
				<Value></Value>
				<Style>Bodytext</Style>
			</USSDPwd>
		
			<Display>
				<Type>Display</Type>
				<Content>Confirm New USSD PIN</Content>
				<Style>Bodytext</Style>
			</Display>
		
			<cnfrmnewUSSD>
				<Type>Password</Type>
				<Value></Value>
				<Style>Bodytext</Style>
			</cnfrmnewUSSD>
		</mba:when>

		<mba:otherwise>
			<jsp:forward page="SelfEnrollmentAccountSelection.jsp"></jsp:forward>
		</mba:otherwise>
	</mba:choose>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<BtnContinue>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<Value>Submit</Value>
		<Style>selectButton</Style>
	</BtnContinue>

	<CancelRq>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<Value>Cancel</Value>
		<Style>selectButton</Style>
	</CancelRq>

	<CancelPage>
		<Type>HiddenDisplay</Type>
		<Content>HomePage.xml</Content>		
	</CancelPage>
	
	<helpPage>
		<Type>HiddenDisplay</Type>
		<Content>SelfEnrollmentSetPassword</Content>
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

</SelfEnrollmentSetPassword>
