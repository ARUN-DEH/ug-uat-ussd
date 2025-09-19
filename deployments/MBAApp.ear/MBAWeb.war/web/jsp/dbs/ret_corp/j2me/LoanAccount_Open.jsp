<%@ include file="CommonInclude.jsp" %>

<LoanAccount_Open>
<%@ include file="CommonHeader.jsp" %>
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
					<BtnValue>Back</BtnValue>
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
			<Content>Open Loan Account</Content>
			<Style>headerText</Style>
			</Step1>
		</List>
		
		<List>
		 	<LogOut>
				<Type>Button</Type>
				<BtnValue>Logout</BtnValue>
				<Value>Logout</Value>
				<ScaleFactor>.2</ScaleFactor>
				<Style>btnLogOut</Style>
				<DisplayType>Submit</DisplayType>
				<ValidationEnabled>False</ValidationEnabled>
			</LogOut>

		</List>
		 <mba:Help/>
		 <mba:favorite/>
		<List>
			<__HOME__>
					<Type>Button</Type>
					<BtnValue>Home</BtnValue>
					<Value>Home</Value>
					<ScaleFactor>.2</ScaleFactor>
					<Style>btnHome</Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
			</__HOME__>
		</List>
	</ComboList>
	</Combo1>
	
<line8>
		<Type>LineBreak</Type>
</line8>

	<Line>
		<Type>LineBreak</Type>
	</Line>

		
		
		<USERENTEREDAMOUNT>
		<Type>Number</Type>	
		<Title>Loan Amount</Title>	
		<Size>10</Size>
		<Rqd>True</Rqd>
		<Style>DecimalField</Style>		
		</USERENTEREDAMOUNT>
		
		
	
	<Line30>
		<Type>LineBreak</Type>
	</Line30>
	
	
					<USERCHOSENCURRENCY>
						<Type>Options</Type>
						<Title>Currency *</Title>			
						<Style>BodyText</Style>
		
					<Options>									
							<mba:forEach items="${ValueObject5}" var="currency">
						<Option>
							<Content><mba:out value="${currency.description}" /></Content>
							<Value><mba:out value="${currency.description}" />|<mba:out value="${currency.code}"/></Value>
						</Option>
							</mba:forEach>
					</Options>
					</USERCHOSENCURRENCY>		
				
	<Line50>
		<Type>LineBreak</Type>
	</Line50>
	
	
				<LOAN_START_DATE>
						<Type>Text</Type>
						<Title>Date(<mba:out name="DATE_FORMAT" object="cache" />)</Title>			
						<Value><mba:out name="FROM_DATE" object="cache" /></Value>		
						<Size>15</Size>		
						<Rqd>True</Rqd>
						<Style>BodytextCol2</Style>			
				</LOAN_START_DATE>
				
	<Line1>
		<Type>LineBreak</Type>
	</Line1>
	
	
	<ComboDisbuMode>
			<Type>Combo</Type>			
			<ComboList>
				<List>
				
				<DisbuMode_DISPLAY>
				<Type>Display</Type>
				<Content>Disbursement Mode</Content>
				<Rqd>True</Rqd>
				<Style>BodytextCol1</Style>
				</DisbuMode_DISPLAY>
				
				</List>
				<List>
				
				<DISBURSEMENT_MODE>
					<Type>RadioButton</Type>		
					<DisplayStyle>OBO</DisplayStyle>
					<Style>BodyText</Style>
					<Rqd>True</Rqd>
					<Options>
					
						<Option>
							<Content>Account</Content>
							<Value>Credit to Account</Value>
							<Checked>1</Checked>
						</Option>	
								
						<Option>
							<Content>Cheque</Content>
							<Value>By Cheque</Value>
						</Option>	
										
					</Options>
				</DISBURSEMENT_MODE>
	
					</List>
					</ComboList>
					</ComboDisbuMode>
				
	<Line21>
		<Type>LineBreak</Type>
	</Line21>
	
	
	
	
				<INITOR_ID>
						<Type>Options</Type>			
						<Title>Account No.</Title>
						<Style>BodyText</Style>
						<Options>
						
							<Option>
								<Content>Select</Content>
							</Option>
							
							<mba:forEach items="${ValueObject1}" var="accounts">
								<Option>
										<Content><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID" /></Content>
										<Value><mba:out value="${accounts.accountNumber}"/></Value>
								</Option>
							</mba:forEach>
						</Options>
				</INITOR_ID>
		
		
	
	<Line31>
		<Type>LineBreak</Type>
	</Line31>
	
	
	<ComboInterestRate>
			<Type>Combo</Type>			
			<ComboList>
				<List>
				
					<DisbuMode_DISPLAY>
						<Type>Display</Type>
						<Content>Interest Rate</Content>				
						<Style>BodytextCol1</Style>
					</DisbuMode_DISPLAY>
				
				</List>
				
				<List>
				
					<INTEREST_RATE_VALUE_D>
						<Type>Display</Type>						
						<Content><mba:out name="INTEREST_RATE_VALUE" object="cache" />%</Content>	
						<Style>BodytextCol2</Style>					
					</INTEREST_RATE_VALUE_D>
	
				</List>
			</ComboList>
		</ComboInterestRate>
	
	
	<Line32>
		<Type>LineBreak</Type>
	</Line32>
			
				
					<PURPOSE>
						<Type>Text</Type>
						<Title>Purpose</Title>		
						<Size>20</Size>				
						<Style>BodytextCol2</Style>
					</PURPOSE>
					
				
				
		
	<Line33>
		<Type>LineBreak</Type>
	</Line33>
	
	<Purpose_REPAYMENT>
						<Type>Display</Type>
						<Content>Repayment Options</Content>				
						<Style>BodyText</Style>
	</Purpose_REPAYMENT>
	
	<Line34>
		<Type>LineBreak</Type>
	</Line34>			
			
			<ComboPrinPayMode>
				<Type>Combo</Type>			
				<ComboList>
				
				<List>
				<PrinPayMode_DISPLAY>
				<Type>Display</Type>
				<Content>Principal Payment Mode</Content>				
				<Style>BodytextCol1</Style>
				<Rqd>True</Rqd>
				</PrinPayMode_DISPLAY>
				</List>
				
				
				<List>				
				<PRINCIPAL_PAY_MODE>
					<Type>RadioButton</Type>		
					<DisplayStyle>OBO</DisplayStyle>
					<Style>BodyText</Style>	
					<Rqd>True</Rqd>				
					<Options>
					
						<Option>
							<Content>Account</Content>
							<Value>Debit to Account</Value>
							<Checked>1</Checked>
						</Option>	
								
						<Option>
							<Content>Cheque</Content>
							<Value>By Cheque</Value>
						</Option>	
										
					</Options>
				</PRINCIPAL_PAY_MODE>
	
					</List>
					</ComboList>
					</ComboPrinPayMode>
			
			<Line39>
			<Type>LineBreak</Type>
			</Line39>
			
			
				
				
				<PRIN_PAY_ACC>
						<Type>Options</Type>
						<Title>Account No.</Title>						
						<Style>BodyText</Style>
						<Options>
						
							<Option>
								<Content>Select</Content>
							</Option>
							
							<mba:forEach items="${ValueObject1}" var="accounts">
								<Option>
										<Content><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID" /></Content>
										<Value><mba:out value="${accounts.accountNumber}"/></Value>
								</Option>
							</mba:forEach>
						</Options>
				</PRIN_PAY_ACC>
				
					
				<Line38>
			<Type>LineBreak</Type>
			</Line38>
			
			<LineBreak1>
					<Type>Line</Type>
					<Style>clsLine</Style>				
			</LineBreak1>
			
				<ComboIntPayMode>
				<Type>Combo</Type>			
				<ComboList>
				
				<List>
				<IntPayMode_DISPLAY>
				<Type>Display</Type>
				<Content>Interest Payment Mode</Content>				
				<Style>BodytextCol1</Style>
				<Rqd>True</Rqd>
				</IntPayMode_DISPLAY>
				</List>
				
				
				<List>				
				<INTEREST_PAY_MODE>
					<Type>RadioButton</Type>		
					<DisplayStyle>OBO</DisplayStyle>
					<Style>BodyText</Style>	
					<Rqd>True</Rqd>				
					<Options>
					
						<Option>
							<Content>Account</Content>
							<Value>Debit to Account</Value>
							<Checked>1</Checked>
						</Option>	
								
						<Option>
							<Content>Cheque</Content>
							<Value>By Cheque</Value>
						</Option>	
										
					</Options>
				</INTEREST_PAY_MODE>
	
					</List>
					</ComboList>
					</ComboIntPayMode>
				
				<Line37>
				<Type>LineBreak</Type>
				</Line37>
				
							
					<INT_PAY_ACC>
							<Type>Options</Type>
							<Title>Account No.</Title>					
							<Style>BodyText</Style>
							<Options>
							
									<Option>
										<Content>Select</Content>
									</Option>
								
									<mba:forEach items="${ValueObject1}" var="accounts">
									<Option>
											<Content><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID" /></Content>
											<Value><mba:out value="${accounts.accountNumber}"/></Value>
									</Option>
									</mba:forEach>
							</Options>
						</INT_PAY_ACC>
								
			
			
				
			<Line40>
			<Type>LineBreak</Type>
			</Line40>	
				
		<helpPage>
	      <Type>HiddenDisplay</Type>
	      <Content>LoanAccount_Open</Content>
     	</helpPage>		
				
			<INTEREST_RATE_VALUE>
						<Type>HiddenDisplay</Type>						
						<Content><mba:out name="INTEREST_RATE_VALUE" object="cache" /></Content>											
					</INTEREST_RATE_VALUE>
	
	<Confirm>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>		
		<Value>Continue</Value>
		<Style>SelectButton</Style>
	</Confirm>
	
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	
	<mba:mbparam/>

</LoanAccount_Open>