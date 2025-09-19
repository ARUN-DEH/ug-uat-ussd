<%@ include file="CommonInclude.jsp" %>

<LoanAccountOpening_Confirm>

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



	
	
	<ComboUSERCHOSENAMOUNT>
			<Type>Combo</Type>			
			<ComboList>
				<List>

				<USERCHOSENAMOUNT_DISPLAY>
				<Type>Display</Type>
				<Content>Loan Amount</Content>
				<Style>BodytextCol1</Style>
				</USERCHOSENAMOUNT_DISPLAY>
				</List>				
		
		<List>
		<USERENTEREDAMOUNT_P>
		<Type>Display</Type>		
		<Content><mba:out name="USERENTEREDAMOUNT" object="cache" entity="AMOUNT" /></Content>		
		<Style>BodytextCol2</Style>		
		</USERENTEREDAMOUNT_P>		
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
				<Content>Currency</Content>
				<Style>BodytextCol1</Style>
				</USERCHOSENCURRENCY_DISPLAY>
				</List>
				<List>
	
			<USERCHOSENCURRENCY_P>
			<Type>Display</Type>		
			<Content><mba:out name="USERCHOSENCURRENCYDESC" object="cache" /></Content>		
			<Style>BodytextCol2</Style>		
			</USERCHOSENCURRENCY_P>	
		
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
				<Content>Loan Start Date</Content>
				<Style>BodytextCol1</Style>
				</LOAN_START_DATE_DISPLAY>
				</List>
								
				<List>
				
				<LOAN_START_DATE_P>
				<Type>Display</Type>		
				<Content><mba:out name="LOAN_START_DATE" object="cache" /></Content>		
				<Style>BodytextCol2</Style>			
				</LOAN_START_DATE_P>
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
				<Content>Mode of Disbursement</Content>
				<Rqd>True</Rqd>
				<Style>BodytextCol1</Style>
				</DisbuMode_DISPLAY>
				
				</List>
				<List>
				
				<DISBURSEMENT_MODE_P>
				<Type>Display</Type>		
				<Content><mba:out name="DISBURSEMENT_MODE_DESC" object="cache" /></Content>		
				<Style>BodytextCol2</Style>	
				</DISBURSEMENT_MODE_P>
	
					</List>
					</ComboList>
					</ComboDisbuMode>
				
	<Line21>
		<Type>LineBreak</Type>
	</Line21>
	
	<c:set var="DisbMode"  value="${requestScope['UI_CACHE_MANAGER'].cache['DISBURSEMENT_MODE']}" />
	<c:if test="${DisbMode=='Credit to Account'}">
	
	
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
	
				<USERCHOSENACCID_P>
				<Type>Display</Type>		
				<Content><mba:out name="USERCHOSENACCID_LOAN" object="cache" entity="ACCOUNTID" /></Content>		
				<Style>BodytextCol2</Style>	
				</USERCHOSENACCID_P>
		
		
		</List>
		</ComboList>
		</ComboUSERCHOSENACCID>
	
	<Line31>
		<Type>LineBreak</Type>
	</Line31>
	
	</c:if>
	
	
	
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
					<PURPOSE_P>
						<Type>Display</Type>
						<Content><mba:out name="PURPOSE" object="cache" /></Content>				
						<Style>BodytextCol2</Style>
					</PURPOSE_P>
					
				</List>
				</ComboList>
				</ComboPurpose>
	
	<Line82>
		<Type>LineBreak</Type>
	</Line82>
	
	<Purpose_REPAYMENT>
						<Type>Display</Type>
						<Content>Repayment Options</Content>				
						<Style>BodyText</Style>
	</Purpose_REPAYMENT>
	
	<Line81>
		<Type>LineBreak</Type>
	</Line81>
	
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
				<PRINCIPAL_PAY_MODE_P>
				<Type>Display</Type>		
				<Content><mba:out name="PRINCIPAL_PAY_MODE_DESC" object="cache" /></Content>		
				<Style>BodytextCol2</Style>
				</PRINCIPAL_PAY_MODE_P>
	
					</List>
					</ComboList>
					</ComboPrinPayMode>
			
			<Line39>
			<Type>LineBreak</Type>
			</Line39>
			
			<c:set var="PrinPayMode"  value="${requestScope['UI_CACHE_MANAGER'].cache['PRINCIPAL_PAY_MODE']}" />
	<c:if test="${PrinPayMode=='Debit to Account'}">
	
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
				
				
				<PRIN_PAY_ACC_P>
				<Type>Display</Type>		
				<Content><mba:out name="PRIN_PAY_ACC" object="cache"  entity="ACCOUNTID"/></Content>		
				<Style>BodytextCol2</Style>
				</PRIN_PAY_ACC_P>
				</List>
				</ComboList>
				
				</ComboPRINPAYACCOUNT>
				<Line38>
					<Type>LineBreak</Type>
				</Line38>
				
				</c:if>
				
				
					
	
	
	
	<Line32>
		<Type>LineBreak</Type>
	</Line32>
	
	<line5>
		<Type>Line</Type>
	</line5>
				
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
				<INTEREST_PAY_MODE_P>
				<Type>Display</Type>		
				<Content><mba:out name="INTEREST_PAY_MODE_DESC" object="cache" /></Content>		
				<Style>BodytextCol2</Style>	
				
				</INTEREST_PAY_MODE_P>
	
					</List>
					</ComboList>
					</ComboIntPayMode>
				
				<Line37>
				<Type>LineBreak</Type>
				</Line37>
				
				<c:set var="IntPayMode"  value="${requestScope['UI_CACHE_MANAGER'].cache['INTEREST_PAY_MODE']}" />
				<c:if test="${IntPayMode=='Debit to Account'}">
	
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
				
				
				<INT_PAY_ACC_P>
				<Type>Display</Type>		
				<Content><mba:out name="INT_PAY_ACC" object="cache" entity="ACCOUNTID"/></Content>		
				<Style>BodytextCol2</Style>	
				</INT_PAY_ACC_P>
				</List>
				</ComboList>
				
				</ComboINTPAYACCOUNT>			
				
				</c:if>
				
			<Line40>
			<Type>LineBreak</Type>
			</Line40>			
			<mba:authorization/>
	
			<Line41>
				<Type>LineBreak</Type>
			</Line41>
		
		
	<c:set var="online"  value="${requestScope['UI_CACHE_MANAGER'].cache['LAO_ONLINE']}" />
	<c:set var="offline"  value="${requestScope['UI_CACHE_MANAGER'].cache['LAO_OFFLINE']}" />
	<c:if test="${online=='Y'}">	
	<SubmitOnline>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<Value>Submit Online</Value>
		<BtnValue>Submit Online</BtnValue>
		<ValidationEnabled>True</ValidationEnabled>
		<Style>SelectButton</Style>
	</SubmitOnline>
         </c:if>
         <linebreak>
	 			<Type>LineBreak</Type>
	</linebreak>
	
         <c:if test="${offline=='Y'}">	
	 	<SubmitOFFline>
	 		<Type>Button</Type>
	 		<DisplayType>Submit</DisplayType>
	 		<Value>Submit To RM</Value>
	 		<BtnValue>Submit To RM</BtnValue>
	 		<ValidationEnabled>True</ValidationEnabled>
	 		<Style>SelectButton</Style>
	 	</SubmitOFFline>
         </c:if>
         
	
		
	<Line43>
		<Type>LineBreak</Type>
	</Line43>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	
	<mba:mbparam/>

</LoanAccountOpening_Confirm>