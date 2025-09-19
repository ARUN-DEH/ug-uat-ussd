<%@ include file="CommonInclude.jsp" %>
<ChangeLoginPassword>
	<jsp:include page="CommonHeader.jsp"></jsp:include>
	<JavaScriptFile>passwordIndicator.js</JavaScriptFile>
	<JavaScriptFile>Njquery-5.js</JavaScriptFile>
	<JavaScriptFile>Njquery-jcryption.js</JavaScriptFile>
	<JavaScriptFile>Nencrypt.js</JavaScriptFile>
	<Combo1>
		<Type>Combo</Type>
		<Style>headerBarText</Style>
		<ComboList>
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

			<List>
				<Step1>
					<Type>Display</Type>
					<Content>Change Password</Content>
					<Style>headerText</Style>
				</Step1>
			</List>

			<List>
				<LogOut>
					<Type>Button</Type>
					<BtnValue></BtnValue>
					<Value></Value>
					<ScaleFactor>.2</ScaleFactor>
					<Style>btnLogOut</Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</LogOut>

			</List>
			
			<mba:Help/> 
			
			
			<List>
				<__HOME__>
					<Type>Button</Type>
					<BtnValue></BtnValue>
					<Value></Value>
					<ScaleFactor>.2</ScaleFactor>
					<Style>btnHome</Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</__HOME__>
			</List>
		
		</ComboList>
	</Combo1>

	<Line1>
		<Type>LineBreak</Type>
	</Line1>

	<LginOldPwd>
		<Type>Password</Type>
		<Title>Old Password</Title>
		<Value></Value>
		<Size>20</Size>
		<Rqd>True</Rqd>
		<Style>Bodytext</Style>
	</LginOldPwd>
	<L1>
		<Type>LineBreak</Type>
	</L1>
	<LginNewPwd>
		<Type>Password</Type>
		<Title>New Password</Title>
		<Value></Value>
		<Size>20</Size>
		<Rqd>True</Rqd>
		<Event name="OnFocus" method="check(this,IndText1,'IndBlock1',10)"/>
		<Style>Bodytext</Style>
	</LginNewPwd>
	<L1>
		<Type>LineBreak</Type>
	</L1>
	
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
	<L1>
		<Type>LineBreak</Type>
	</L1>
	<LginNewCnfPwd>
		<Type>Password</Type>
		<Title>Confirm New Password</Title>
		<Value></Value>
		<Size>20</Size>
		<Rqd>True</Rqd>
		<Style>Bodytext</Style>
	</LginNewCnfPwd>

	<L1>
		<Type>LineBreak</Type>
	</L1>
	<L1>
		<Type>LineBreak</Type>
	</L1>

	<L1>
		<Type>LineBreak</Type>
	</L1>

	<SubmitRq>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<Value>Update</Value>
		<OnClick>return encrypt('SubmitRq',JavaScriptEnabled); </OnClick> 
		<Style>SelectButton</Style>
	</SubmitRq>
	
	<__JS_ENCRYPT_KEY__>
		<Type>HiddenDisplay</Type>
		<Content/>
	</__JS_ENCRYPT_KEY__>
	<JavaScriptEnabled>
		<Type>HiddenDisplay</Type>
		<Content>N</Content>
	</JavaScriptEnabled>
	
	<mba:mbparam/>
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
      <Content>ChangePassword</Content>
     </helpPage>
	
</ChangeLoginPassword>