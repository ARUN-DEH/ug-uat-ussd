<%@ include file="CommonInclude.jsp" %>
<mba:choose>
<mba:when test="${not empty(SECONDARY_AUTH_MODE)}">
<J2MESecondaryAuthenticationPage>
	<LineBreak1>
		<Type>Line</Type>
		<Style>clsLine</Style>
	</LineBreak1>

	<Combo1>
		<Type>Combo</Type>
		<Style>headerBarText</Style>
		<ComboList>
			

			<List>
				<Step1>
					<Type>Display</Type>
					<Content>Secondary Authentication</Content>
					<Style>headerText</Style>
				</Step1>
			</List>

		</ComboList>
	</Combo1>
	<linebreak>
		<Type>LineBreak</Type>
	</linebreak>
	
	 <mba:secondaryauthentication/>


	<Combo3>
	<Type>Combo</Type>
	<Style>buttonCombo</Style>
	<ComboList>
		<List>
		        <LogOut>
					<Type>Button</Type>
					<BtnValue></BtnValue>
					<Value>Logout</Value>
					<ScaleFactor>.2</ScaleFactor>
					<Style>btnLogOut</Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</LogOut>
		</List>
		
		<List>
			<Space>
				<Type>Space</Type>
				<Value>&amp;#160&amp;#160&amp;#160&amp;#160&amp;#160&amp;#160
				</Value>
			</Space>
		</List>
		<mba:choose>
		<mba:when test="${BUILD_TYPE eq 'Pwd'}">
		<List>
			<SecondaryAuthenticateRq>
			<Type>Button</Type>
			<DisplayType>Submit</DisplayType>
			<Value>Submit</Value>
			<Style>otpSelectButton</Style>
			</SecondaryAuthenticateRq>	        
		</List>
		</mba:when>
		<mba:when test="${BUILD_TYPE eq 'OTP'}">
		<List>
			<SecondaryAuthenticateMpinRq>
			<Type>Button</Type>
			<DisplayType>Submit</DisplayType>
			<Value>Submit</Value>
			<Style>selectButton</Style>
			</SecondaryAuthenticateMpinRq>	        
		</List>
		</mba:when>
		</mba:choose>
		
	</ComboList>
	</Combo3>
<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>	

    <helpPage>
      <Type>HiddenDisplay</Type>
      <Content>SecondaryAuthentication</Content>
     </helpPage>
</J2MESecondaryAuthenticationPage>
</mba:when>
<mba:when test="${SEC_QUE_FLAG eq 'Q'}">
<c:set var="securityQueFlag"  value="${requestScope['UI_CACHE_MANAGER'].cache['SEC_QUE_FLAG']}" />
<SetSecurityQuestions>
	<mba:choose>
	<mba:when test="${not (securityQueFlag  eq 'Q')}">
	<jsp:include page="CommonHeader.jsp"></jsp:include>
	</mba:when>
	</mba:choose>
	<LineBreak1>
		<Type>Line</Type>
		<Style>clsLine</Style>
	</LineBreak1>

	<Combo1>
		<Type>Combo</Type>
		<Style>headerBarText</Style>
		<ComboList>
			<List>
				<__BACK__>
					<Type>Button</Type>
					<Value>Back</Value>
					<Style>btnBack</Style>
					<ScaleFactor>.2</ScaleFactor>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</__BACK__>
			</List>

			<List>
				<Step1>
					<Type>Display</Type>
					<Content>Set Security Questions</Content>
					<Style>headerText</Style>
				</Step1>
			</List>

			<List>
				<LogOut>
					<Type>Button</Type>
					<Value>Logout</Value>
					<ScaleFactor>.2</ScaleFactor>
					<Style>btnLogOut</Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</LogOut>

			</List>
			<mba:favorite/>
			 <mba:Help/> 
			
			<mba:choose>
			<mba:when test="${not (securityQueFlag  eq 'Q')}">
			<List>
				<__HOME__>
					<Type>Button</Type>
					<Value>Home</Value>
					<ScaleFactor>.2</ScaleFactor>
					<Style>btnHome</Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</__HOME__>
			</List>
			</mba:when>
			</mba:choose>
		</ComboList>
	</Combo1>
      
        <Line>
		<Type>LineBreak</Type>
	</Line>

	<helpPage>
      <Type>HiddenDisplay</Type>
      <Content>SetSecurityQuestions</Content>
     </helpPage>
	
	<mba:forEach items="${SECURITY_QUESTIONS}" var="questions" varStatus="rowCounter" begin="0">
					<SECURITY_QUESTION${rowCounter.index+1}>
					<Type>CheckBox</Type>
					<Title></Title>
					<BlockStyle>questionText</BlockStyle>
					<Options>
						<Option>
							<Content>&#160;&#160;<mba:out value="${questions.questionDescription}"/></Content>
							<Value><mba:out value="${questions.questionId}"/></Value>
							<Style></Style>
						</Option>
					</Options>
					
					</SECURITY_QUESTION${rowCounter.index+1}>
					
					
					<Line1>
					<Type>LineBreak</Type>
					</Line1>
					
					<AnswerDisplay>
					<Type>Display</Type>
					<Content>Answer</Content>
					<Style>answerDisplay</Style>
					</AnswerDisplay>	
	
					<SECURITY_ANSWER${rowCounter.index+1}>
					<Title></Title>
					<Type>Text</Type>
					<BlockStyle>answerText</BlockStyle>
					<Value></Value>
					<Size>80</Size>
					</SECURITY_ANSWER${rowCounter.index+1}>
					
					<Line1>
					<Type>LineBreak</Type>
					</Line1>
							
	</mba:forEach>
	
	<Line1>
		<Type>LineBreak</Type>
	</Line1>
	
	<ConfirmRq>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<Value>Submit</Value>
		<Style>selectButton</Style>
	</ConfirmRq>

<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>	
		
	

</SetSecurityQuestions>
</mba:when>
<mba:when test="${FORCEPWDCHANGE eq 'TRUE' && BUILD_TYPE eq 'Pwd' }">
<PwdExpireResetLoginPwd>
<Combo1>
		<Type>Combo</Type>
		<Style>headerBarText</Style>
		<ComboList>
			<List>
				<Step1>
					<Type>Display</Type>
					<Content>Force Password Change</Content>
					<Style>headerText</Style>
				</Step1>
			</List>

			<List>
				<LogOut>
					<Type>Button</Type>
					<Value>Logout</Value>
					<ScaleFactor>.2</ScaleFactor>
					<Style>btnLogOut</Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</LogOut>

			</List>
		
			 <mba:Help/> 
			
		</ComboList>
	</Combo1>
	
	<Line1>
		<Type>LineBreak</Type>
	</Line1>
	
	<PwdExpDisplay>
		<Type>Display</Type>
	 	<Content><mba:out name="EXPIRED" object="cache"/></Content>
		<Style>PwdExpDisplay</Style>
	</PwdExpDisplay>
	
				<LoginPwdChk>
					<Type>CheckBox</Type>
					<Style>Bodytext</Style>
					<Title></Title>
					<Options>
						<Option>
							<Content>Login Password</Content>
							<Value>LginPwd</Value>
						</Option>
					</Options>
				</LoginPwdChk>
			
	
	<Line1>
		<Type>LineBreak</Type>
	</Line1>
	
	<LginOldPwd>
		<Type>Password</Type>
		<Title>Old Login Password</Title>
		<Value></Value>
		<Size>20</Size>
		<Rqd></Rqd>
		<Style>Bodytext</Style>
	</LginOldPwd>
	
	
	


	<Line1>
		<Type>LineBreak</Type>
	</Line1>

		<LginNewPwd>
			<Type>Password</Type>
			<Title>Enter New Login Password</Title>
			<Value></Value>
			<Size></Size>
			<Style>TextInputBox</Style>
		</LginNewPwd>
		
		<Line1>
		<Type>LineBreak</Type>
		</Line1>
		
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
		
		<Line1>
			<Type>LineBreak</Type>
		</Line1>	
		
		<LginNewCnfPwd>
			<Type>Password</Type>
			<Title>Re-Enter New Login Password</Title>
			<Value></Value>
			<Size></Size>
			<Style>TextInputBox</Style>
		</LginNewCnfPwd>
		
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
		
		<TxnOldPwd>
		<Type>Password</Type>
		<Title>Old Transaction Password </Title>
		<Value></Value>
		<Size>20</Size>
		<Rqd></Rqd>
		<Style>Bodytext</Style>
	</TxnOldPwd>
	

	<Line1>
		<Type>LineBreak</Type>
	</Line1>

	
		<TxnNewPwd>
			<Type>Password</Type>
			<Title>Enter New Transaction Password</Title>
			<Value></Value>
			<Size></Size>
			<Style>TextInputBox</Style>
		</TxnNewPwd>
			
		
		<Line1>
			<Type>LineBreak</Type>
		</Line1>

	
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
	
		
		<TxnNewCnfPwd>
			<Type>Password</Type>
			<Title>Re-Enter New Transaction Password</Title>
			<Value></Value>
			<Size></Size>
			<Style>TextInputBox</Style>
		</TxnNewCnfPwd>
		<L1>
			<Type>LineBreak</Type>
		</L1>
	 	
	 
				<SubmitRq>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Continue</Value>
					<Style>selectButton</Style>
				</SubmitRq>
	 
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
           <Content><mba:out name="PWD_FIELDS" object="cache"/></Content>
        </Data>
</PWD_STRENGTH_INDICATOR>
	 <helpPage>
      <Type>HiddenDisplay</Type>
		<Content>PwdExpireResetLoginPwd</Content>
     </helpPage>
	

</PwdExpireResetLoginPwd>

</mba:when>
<mba:when test="${FORCEPWDCHANGE eq 'TRUE' && BUILD_TYPE eq 'OTP' }">
<J2ME_Change_Txn_Password>
<Combo1>
		<Type>Combo</Type>
		<Style>headerBarText</Style>
		<ComboList>
			<List>
				<Step1>
					<Type>Display</Type>
					<Content>Set New Transaction Password</Content>
					<Style>headerText</Style>
				</Step1>
			</List>

			<List>
				<LogOut>
					<Type>Button</Type>
					<Value>Logout</Value>
					<ScaleFactor>.2</ScaleFactor>
					<Style>btnLogOut</Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</LogOut>

			</List>
		
			 <mba:Help/> 
			
		</ComboList>
	</Combo1>
	
	<TxnOldPwd>
		<Type>Password</Type>
		<Title>Enter Old Password</Title>
		<Value></Value>
		<Size>25</Size>
		<Rqd>True</Rqd>
		<Style>TextInputBox</Style>
	</TxnOldPwd>
	
	<lb>
		<Type>LineBreak</Type>
	</lb>
	
	<TxnNewPwd>
		<Type>Password</Type>
		<Title>Enter New Password</Title>
		<Value></Value>
		<Size>25</Size>
		<Rqd>True</Rqd>
		<Style>TextInputBox</Style>
	</TxnNewPwd>
	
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
	
	
	<lb>
		<Type>LineBreak</Type>
	</lb>
	
	<TxnNewCnfPwd>
		<Type>Password</Type>
		<Title>Confirm New Password</Title>
		<Value></Value>
		<Size>25</Size>
		<Rqd>True</Rqd>
		<Style>TextInputBox</Style>
	</TxnNewCnfPwd>
		
	<lb>
		<Type>LineBreak</Type>
	</lb>
	
	<ButtonCombo>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<CancelRq>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Cancel</Value>
					<OnClick>SignOnRetRq_OTP.xml</OnClick>
				</CancelRq>
			</List>
			<List>
				<ChangePwd>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Update</Value>
				</ChangePwd>
			</List>
		</ComboList>
	</ButtonCombo>	
		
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
           <Content><mba:out name="PWD_FIELDS" object="cache"/></Content>
        </Data>
</PWD_STRENGTH_INDICATOR>
</J2ME_Change_Txn_Password>
</mba:when>
<mba:when test="${FORCEPWDCHANGE eq 'FALSE'}">
<LoginRs>
<jsp:include page="CommonHeader.jsp"></jsp:include>
	<LineBreak1>
			<Type>Line</Type>
			<Style>clsLine</Style>
		</LineBreak1>

	<Combo1>
		<Type>Combo</Type>
		<Style>headerBarText</Style>
		<ComboList>
			<List>

				<Step1>
					<Type>Display</Type>
					<Content>Main Menu</Content>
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
				<dashBoard>
					<Type>Button</Type>
					<Value></Value>
					<BtnValue></BtnValue>
					<ScaleFactor>.2</ScaleFactor>
					<Style>btnDashboard</Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</dashBoard>
			</List>
		
		</ComboList>
	</Combo1>


	<linebreak>
		<Type>LineBreak</Type>
	</linebreak>

	<mba:menuDisplay page = "MainMenu" />
	
	<mba:mbparam/>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>    
	
	</LoginRs>
	</mba:when>
	</mba:choose>
