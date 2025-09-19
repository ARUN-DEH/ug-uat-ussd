<%@ include file="CommonInclude.jsp" %>
<SelfEnrollmentUserIdGeneration>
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

	<Login>
		<Type>Display</Type>
		<Content>Login</Content>
		<Style>BodytextCol1</Style>
	</Login>

	<LginNewPwd>
		<Type>Password</Type>
		<Title>Enter New Login Password</Title>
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

	<ConfirmLginPwd>
		<Type>Password</Type>
		<Title>Confirm New Login Password</Title>
		<Value></Value>
		<Style>Bodytext</Style>
	</ConfirmLginPwd>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<Transaction>
		<Type>Display</Type>
		<Content>Transaction</Content>
		<Style>BodytextCol1</Style>
	</Transaction>

	<TxnNewPwd>
		<Type>Password</Type>
		<Title>Enter New Transaction Password</Title>
		<Value></Value>
		<Event name="OnFocus" method="check(this,IndText2,'IndBlock2',10)"/>
		<Style>Bodytext</Style>
	</TxnNewPwd>

	<StrengthIndicator2>
		<Type>Combo</Type>
		<ComboList>
		<List>
			<IndText2>
				<Type>Display</Type>
				<Content>Password Strength:</Content>
				<Style>displayBlockStyle</Style>
			</IndText2>			
		</List>		
		<List>
			<IndBlock21>
				<Type>Display</Type>
				<Content></Content>
				<Style>innerBlockStyle</Style>
			</IndBlock21>
			<IndBlock22>
				<Type>Display</Type>
				<Content></Content>
				<Style>innerBlockStyle</Style>
			</IndBlock22>
		</List>
		<List>
			<IndBlock23>
				<Type>Display</Type>
				<Content></Content>
				<Style>innerBlockStyle</Style>
			</IndBlock23>	
			<IndBlock24>
				<Type>Display</Type>
				<Content></Content>
				<Style>innerBlockStyle</Style>
			</IndBlock24>
		</List>
		<List>			
			<IndBlock25>
				<Type>Display</Type>
				<Content></Content>
				<Style>innerBlockStyle</Style>
			</IndBlock25>
			<IndBlock26>
				<Type>Display</Type>
				<Content></Content>
				<Style>innerBlockStyle</Style>
			</IndBlock26>

		</List>
		<List>
			<IndBlock27>
				<Type>Display</Type>
				<Content></Content>
				<Style>innerBlockStyle</Style>
			</IndBlock27>
			<IndBlock28>
				<Type>Display</Type>
				<Content></Content>
				<Style>innerBlockStyle</Style>
			</IndBlock28>
		</List>
		<List>
			<IndBlock29>
				<Type>Display</Type>
				<Content></Content>
				<Style>innerBlockStyle</Style>
			</IndBlock29>
			<IndBlock210>
				<Type>Display</Type>
				<Content></Content>
				<Style>innerBlockStyle</Style>
			</IndBlock210>
		</List>
		</ComboList>
		<Style>indDivStyle</Style>
	</StrengthIndicator2>

	<ConfrmTxnNewPwd>
		<Type>Password</Type>
		<Title>Confirm New Transaction Password</Title>
		<Value></Value>
		<Style>Bodytext</Style>
	</ConfrmTxnNewPwd>

	<c:set var="buildtype" value="${requestScope['UI_CACHE_MANAGER'].cache['BUILD_TYPE']}" />
	<mba:choose>
		<mba:when test="${buildtype eq 'Pwd'}">
			<List>
				<BtnContinue>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Submit</Value>
					<Style>selectButton</Style>
				</BtnContinue>
			</List>
		</mba:when>
		<mba:otherwise>
			<List>
				<BtnMPIN>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Submit</Value>
					<Style>selectButton</Style>
				</BtnMPIN>
			</List>
		</mba:otherwise>
	</mba:choose>	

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
		<Content>SelfEnrollmentUserIdGeneration</Content>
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
	
</SelfEnrollmentUserIdGeneration>
