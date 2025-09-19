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
			<Content>Open Loan Account</Content>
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
		<mba:favorite/>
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
	
<line8>
		<Type>LineBreak</Type>
</line8>

	<Line>
		<Type>LineBreak</Type>
	</Line>



	
	
	<ComboUSERCHOSENAMOUNT>
			<Type>Combo</Type>			
			<ComboList>
				<List>

				<USERCHOSENAMOUNT_DISPLAY>
				<Type>Display</Type>
				<Content>Loan Amount *</Content>
				<Style>BodytextCol1</Style>
				</USERCHOSENAMOUNT_DISPLAY>
				</List>
				<List>
	
			
		
		</List>
		
		<List>
		
		<USERENTEREDAMOUNT>
		<Type>Number</Type>		
		<Size>10</Size>
		<Rqd>True</Rqd>
		<Style>BodytextCol2</Style>
		
		</USERENTEREDAMOUNT>
		
		</List>
		</ComboList>
		</ComboUSERCHOSENAMOUNT>
	
	<Line30>
		<Type>LineBreak</Type>
	</Line30>
	
	<ComboUSERCHOSENCURRENCY>
			<Type>Combo</Type>			
			<ComboList>
				<List>
					<USERCHOSENCURRENCY_DISPLAY>
					<Type>Display</Type>
					<Content>Currency *</Content>
					<Style>BodytextCol1</Style>
					</USERCHOSENCURRENCY_DISPLAY>
				</List>
				
				<List>	
					<USERCHOSENCURRENCY>
						<Type>Options</Type>			
						<Style>BodytextCol2</Style>
		
					<Options>									
							<mba:forEach items="${ValueObject5}" var="currency">
						<Option>
							<Content><mba:out value="${currency.description}" /></Content>
							<Value><mba:out value="${currency.description}" />|<mba:out value="${currency.code}"/></Value>
						</Option>
							</mba:forEach>
					</Options>
					</USERCHOSENCURRENCY>		
				</List>		
			</ComboList>
		</ComboUSERCHOSENCURRENCY>
	
	<Line50>
		<Type>LineBreak</Type>
	</Line50>
	
	
	<ComboDate>
			<Type>Combo</Type>			
			<ComboList>
				<List>
				
				<LOAN_START_DATE_DISPLAY>
				<Type>Display</Type>
				<Content>Date (<mba:out name="DATE_FORMAT" object="cache" />) *</Content>
				<Style>BodytextCol1</Style>
				</LOAN_START_DATE_DISPLAY>
				</List>
								
				<List>
				
				<LOAN_START_DATE>
						<Type>Text</Type>		
						<Value><mba:out name="FROM_DATE" object="cache" /></Value>		
						<Size>15</Size>		
						<Rqd>True</Rqd>
						<Style>BodytextCol2</Style>			
				</LOAN_START_DATE>
					</List>
				</ComboList>
	</ComboDate>
	
	<Line1>
		<Type>LineBreak</Type>
	</Line1>
	
	
	<ComboDisbuMode>
			<Type>Combo</Type>			
			<ComboList>
				<List>
				
				<DisbuMode_DISPLAY>
				<Type>Display</Type>
				<Content>Disbursement Mode *</Content>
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
	
	
	
	<ComboUSERCHOSENACCID>
			<Type>Combo</Type>			
			<ComboList>
				<List>

					<USERCHOSENACCID_DISPLAY>
					<Type>Display</Type>
					<Content>Account No.</Content>
					<Style>BodytextCol1</Style>
					</USERCHOSENACCID_DISPLAY>
				
				</List>
				
				<List>
	
				<INITOR_ID>
						<Type>Options</Type>			
						
						<Style>BodytextCol2</Style>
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
		
		
		</List>
		</ComboList>
		</ComboUSERCHOSENACCID>
	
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
			
				<ComboPurpose>
				<Type>Combo</Type>			
				<ComboList>
				<List>
					<Purpose_DISPLAY>
						<Type>Display</Type>
						<Content>Purpose</Content>				
						<Style>BodytextCol1</Style>
					</Purpose_DISPLAY>
				</List>
				<List>
					<PURPOSE>
						<Type>Text</Type>
						<Size>20</Size>				
						<Style>BodytextCol2</Style>
					</PURPOSE>
					
				</List>
				</ComboList>
				</ComboPurpose>
				
		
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
				<Content>Principal Payment Mode *</Content>				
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
			
			<ComboPRINPAYACCOUNT>
				<Type>Combo</Type>			
				<ComboList>
				<List>

					<INTPAYACCOUNT_DISPLAY>
					<Type>Display</Type>
					<Content>Account No.</Content>
					<Style>BodytextCol1</Style>
					</INTPAYACCOUNT_DISPLAY>
				
				</List>
				
				<List>
				
				
				<PRIN_PAY_ACC>
						<Type>Options</Type>						
						<Style>BodytextCol2</Style>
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
				</List>
				</ComboList>
				
				</ComboPRINPAYACCOUNT>
					
				<Line38>
			<Type>LineBreak</Type>
			</Line38>
			
			<LineBreak1>
					<Type>Line</Type>					
			</LineBreak1>
			
				<ComboIntPayMode>
				<Type>Combo</Type>			
				<ComboList>
				
				<List>
				<IntPayMode_DISPLAY>
				<Type>Display</Type>
				<Content>Interest Payment Mode *</Content>				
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
				
				<ComboINTPAYACCOUNT>
					<Type>Combo</Type>			
					<ComboList>
					<List>
	
						<INTPAYACCOUNT_DISPLAY>
						<Type>Display</Type>
						<Content>Account No.</Content>
						<Style>BodytextCol1</Style>
						</INTPAYACCOUNT_DISPLAY>
					
					</List>
				
					<List>				
					<INT_PAY_ACC>
							<Type>Options</Type>						
							<Style>BodytextCol2</Style>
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
					</List>
					</ComboList>				
				</ComboINTPAYACCOUNT>
				
			
				
			
			
				
			<Line40>
			<Type>LineBreak</Type>
			</Line40>	
		
					<INTEREST_RATE_VALUE>
						<Type>HiddenDisplay</Type>						
						<Content><mba:out name="INTEREST_RATE_VALUE" object="cache" /></Content>											
					</INTEREST_RATE_VALUE>
			
		<helpPage>
	      <Type>HiddenDisplay</Type>
	      <Content>LoanAccount_Open</Content>
     	</helpPage>		
				
			
	
	<Confirm>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>		
		<Value>Continue</Value>
		<Style>SelectButton</Style>
	</Confirm>
	
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	
	<mba:mbparam/>

</LoanAccount_Open>