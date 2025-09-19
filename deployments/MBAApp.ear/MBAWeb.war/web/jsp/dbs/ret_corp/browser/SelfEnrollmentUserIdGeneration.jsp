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
					<Value></Value>
					<Style>btnBack</Style>
					<ScaleFactor>.2</ScaleFactor>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</__BACK__>
			</List>
		</ComboList>
	</Combo1>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<Login>
		<Type>Display</Type>
		<Content>Login</Content>
		<Style>BodytextCol1</Style>
	</Login>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<Display>
		<Type>Display</Type>
		<Content>Enter New Login Password</Content>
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

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<Display>
		<Type>Display</Type>
		<Content>Confirm New Login Password</Content>
		<Style>Bodytext</Style>
	</Display>

	<ConfirmLginPwd>
		<Type>Password</Type>
		<Value></Value>
		<Style>Bodytext</Style>
	</ConfirmLginPwd>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<Transaction>
		<Type>Display</Type>
		<Content>Transaction</Content>
		<Style>BodytextCol1</Style>
	</Transaction>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<Display>
		<Type>Display</Type>
		<Content>Enter New Transaction Password</Content>
		<Style>Bodytext</Style>
	</Display>

	<TxnNewPwd>
		<Type>Password</Type>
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

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<Display>
		<Type>Display</Type>
		<Content>Confirm New Transaction Password</Content>
		<Style>Bodytext</Style>
	</Display>

	<ConfrmTxnNewPwd>
		<Type>Password</Type>
		<Value></Value>
		<Style>Bodytext</Style>
	</ConfrmTxnNewPwd>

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
