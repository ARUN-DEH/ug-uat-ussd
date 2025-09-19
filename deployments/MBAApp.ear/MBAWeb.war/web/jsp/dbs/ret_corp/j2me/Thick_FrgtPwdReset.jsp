<%@ include file="CommonInclude.jsp" %>

<Thick_FrgtPwdReset>
	<Combo1>
		<Type>Combo</Type>
		<Style>headerBarText</Style>
		<ComboList>
			<List>
				<Step1>
					<Type>Display</Type>
					<Content>Forgot Password</Content>
					<Style>headerText</Style>
				</Step1>
			</List>
			<mba:Help/>
		</ComboList>
	</Combo1>

				<LginPwdChk>
					<Type>CheckBox</Type>
					<Style>Bodytext</Style>
					<Title></Title>
					<Options>
						<Option>
							<Content>Login Password</Content>
							<Value>LginPwd</Value>
						</Option>
					</Options>
				</LginPwdChk>


	<Line1>
		<Type>LineBreak</Type>
	</Line1>

	
	<LginNewPwd>
		<Type>Password</Type>
		<Title>Enter New Password</Title>
		<Value></Value>
		<Size>20</Size>		
		<Style>Bodytext</Style>	
	</LginNewPwd>
	<StrengthIndicator>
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
		<Style>clsStyle</Style>
	</StrengthIndicator>
	<L1>
		<Type>LineBreak</Type>
	</L1>
	<LginNewCnfPwd>
		<Type>Password</Type>
		<Title>Re-Enter New Password</Title>
		<Value></Value>
		<Size>20</Size>		
		<Style>Bodytext</Style>
	</LginNewCnfPwd>

	<L1>
		<Type>LineBreak</Type>
	</L1>
	<L1>
		<Type>LineBreak</Type>
	</L1>

				<TxnPwdChk>
					<Type>CheckBox</Type>
					<Style>Bodytext</Style>
					<Title></Title>
					<Options>
						<Option>
							<Content>Transaction Password</Content>
							<Value>TxnPwd</Value>
						</Option>
					</Options>
				</TxnPwdChk>

	<Line1>
		<Type>LineBreak</Type>
	</Line1>

	
	<TxnNewPwd>
		<Type>Password</Type>
		<Title>Enter New Password</Title>
		<Value></Value>
		<Size>20</Size>
		<Rqd></Rqd>
		<Style>Bodytext</Style>
	</TxnNewPwd>
	<StrengthIndicator>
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
		<Style>clsStyle</Style>
	</StrengthIndicator>
	<L1>
		<Type>LineBreak</Type>
	</L1>
	<TxnNewCnfPwd>
		<Type>Password</Type>
		<Title>Re-Enter New Password</Title>
		<Value></Value>
		<Size>20</Size>
		<Rqd></Rqd>
		<Style>Bodytext</Style>
	</TxnNewCnfPwd>

	<L1>
		<Type>LineBreak</Type>
	</L1>

 	
 	<Type>Combo</Type>
	<ComboList>
		<List>
			<ContinueRq>
				<Type>Button</Type>
				<DisplayType>Submit</DisplayType>
				<Value>Continue</Value>
				<Style>selectButton</Style>
			</ContinueRq>
		</List>
		<List>
			<CancelFlow>
				<Type>Button</Type>
				<DisplayType>Submit</DisplayType>
				<Value>Cancel</Value>
				<Style>selectButton</Style>
				<ValidationEnabled>False</ValidationEnabled>
			</CancelFlow>
		</List>

	</ComboList>
 
 	<USER_TYPE>
		<Type>HiddenDisplay</Type>
		<Content>1</Content>
	</USER_TYPE>
	<MBLocale>
		<Type>HiddenDisplay</Type>
		<Content>en</Content>
	</MBLocale>
	<AUTHENTICATION_REQUEST>
		<Type>HiddenDisplay</Type>
		<Content>True</Content>
	</AUTHENTICATION_REQUEST>
	<!--
		<DB_ACCOUNT_TYPE> <Type>HiddenDisplay</Type> <Content>OPR</Content>
		</DB_ACCOUNT_TYPE>
	-->

	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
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
          <Content><mba:out name="PASSWORD_STRENGTH_FIELDS" object="cache"/></Content>
        </Data>
	</PWD_STRENGTH_INDICATOR>

<helpPage>
	       <Type>HiddenDisplay</Type>
	       <Content>Thick_FrgtPwdReset</Content>
	</helpPage>
</Thick_FrgtPwdReset>