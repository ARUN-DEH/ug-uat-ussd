<%@ include file="CommonInclude.jsp" %>

<LoanAccountOpening_Confirm>
	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Open Loan Account</Name>
			<HeadIndicator>NotHead</HeadIndicator>
			<Dummy1>NA</Dummy1>
			<Dummy2>NA</Dummy2>
			<Dummy3>NA</Dummy3>
			<Dummy4>NA</Dummy4>
			<Dummy5>NA</Dummy5>

			<Icon1>alertson_normal.png</Icon1>
			<Link1>NoPageLink</Link1>

			<Icon2>statistics_normal.png</Icon2>
			<Link2>NoPageLink </Link2>

			<Icon3>sale_normal.png</Icon3>
			<Link3>NoPageLink </Link3>

			<Icon4>favourite_normal.png</Icon4>
			<Link4>NoPageLink</Link4>

			<Icon5>preferences_normal.png</Icon5>
			<Link5>NoPageLink</Link5>

			
				<mba:Help/> 
			

			<Endflg>EndHere</Endflg>
			<Flg>Y</Flg>

		</Data>
	</HeaderCustom>

	<DivDataType>
		<Type>DIVStart</Type>
		<Style>akhil_fbSearchTransactiondiv</Style>
		<Value>DivDataType</Value>
	</DivDataType>
	
	<Combo3>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<LOAN_DISPLAY>
					<Type>Display</Type>
					<Content>Loan Amount</Content>
					<Style>FBret_disp11</Style>
				</LOAN_DISPLAY>
			</List>
			<List>
				<USERENTEREDAMOUNT_P>
					<Type>Display</Type>
					<Content><mba:out name="USERENTEREDAMOUNT" object="cache" /></Content>
					<Style>FBret_disp22</Style>
				</USERENTEREDAMOUNT_P>
			</List>
		</ComboList>
	</Combo3>

	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>

<Combo5>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<DISB_DISPLAY>
					<Type>Display</Type>
					<Content>Currency</Content>
					<Style>FBret_disp11</Style>
				</DISB_DISPLAY>
			</List>
			<List>
				<USERCHOSENCURRENCY_P>
					<Type>Display</Type>
					<Content><mba:out name="USERCHOSENCURRENCYDESC" object="cache" /></Content>
					<Style>FBret_disp22</Style>
				</USERCHOSENCURRENCY_P>
			</List>
		</ComboList>
	</Combo5>
	
		<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	
	<Combo4>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<DATE_DISPLAY>
					<Type>Display</Type>
					<Content>Loan Start Date</Content>
					<Style>FBret_disp11</Style>
				</DATE_DISPLAY>
			</List>
			<List>
				<LOAN_START_DATE_P>
					<Type>Display</Type>
					<Content><mba:out name="LOAN_START_DATE" object="cache" /></Content>
					<Style>FBret_disp22</Style>
				</LOAN_START_DATE_P>
			</List>
		</ComboList>
	</Combo4>

	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>

	<Combo6>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<DisbuMode_DISPLAY>
					<Type>Display</Type>
					<Content>Mode of Disbursement</Content>
					<Style>FBret_disp11</Style>
				</DisbuMode_DISPLAY>
			</List>
			<List>
				<DISBURSEMENT_MODE_P>
					<Type>Display</Type>
					<Content><mba:out name="DISBURSEMENT_MODE_DESC" object="cache" /></Content>
					<Style>FBret_disp22</Style>
				</DISBURSEMENT_MODE_P>
			</List>
		</ComboList>
	</Combo6>

	
	
	<c:set var="DisbMode"  value="${requestScope['UI_CACHE_MANAGER'].cache['DISBURSEMENT_MODE']}" />
	<c:if test="${DisbMode=='Credit to Account'}">
	
	<Combo19>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<DisbuMode_DISPLAY>
					<Type>Display</Type>
					<Content>Account No.</Content>
					<Style>FBret_disp11</Style>
				</DisbuMode_DISPLAY>
			</List>
			<List>
				<DisbuMode_P>
					<Type>Display</Type>
					<Content><mba:out name="USERCHOSENACCID_LOAN" object="cache" entity="ACCOUNTID" /></Content>
					<Style>FBret_disp22</Style>
				</DisbuMode_P>
			</List>
		</ComboList>
	</Combo19>
	
	</c:if>
	
	
	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>

	<Combo9>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<PURPOSE_DISPLAY>
					<Type>Display</Type>
					<Content>Puspose</Content>
					<Style>FBret_disp11</Style>
				</PURPOSE_DISPLAY>
			</List>
			<List>
				<PURPOSE_P>
					<Type>Display</Type>
					<Content><mba:out name="PURPOSE" object="cache" /></Content>
					<Style>FBret_disp22</Style>
				</PURPOSE_P>
			</List>
		</ComboList>
	</Combo9>
	
	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	
	<Text1>
		<Type>Display</Type>
		<Content>Repayment Options</Content>
		<Style>SR_OperativeAcText</Style>
	</Text1>
	<Combo9>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<PPM_DISPLAY>
					<Type>Display</Type>
					<Content>Principal Payment Mode</Content>
					<Style>FBret_disp11</Style>
				</PPM_DISPLAY>
			</List>
			<List>
				<PRINCIPAL_PAY_MODE_P>
					<Type>Display</Type>
					<Content><mba:out name="PRINCIPAL_PAY_MODE_DESC" object="cache" /></Content>
					<Style>FBret_disp22</Style>
				</PRINCIPAL_PAY_MODE_P>
			</List>
		</ComboList>
	</Combo9>
	
	
	
		<c:set var="PrinPayMode"  value="${requestScope['UI_CACHE_MANAGER'].cache['PRINCIPAL_PAY_MODE']}" />
	<c:if test="${PrinPayMode=='Debit to Account'}">
	
	<Combo19>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<PRIN_AC_DISPLAY>
					<Type>Display</Type>
					<Content>Account No.</Content>
					<Style>FBret_disp11</Style>
				</PRIN_AC_DISPLAY>
			</List>
			<List>
				<PRIN_PAY_ACC_P>
					<Type>Display</Type>
					<Content><mba:out name="PRIN_PAY_ACC" object="cache" entity="ACCOUNTID" /></Content>
					<Style>FBret_disp22</Style>
				</PRIN_PAY_ACC_P>
			</List>
		</ComboList>
	</Combo19>
	
	
	
	</c:if>
	
	<Line100>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line100>
	
	<Combo9>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<IPM_DISPLAY>
					<Type>Display</Type>
					<Content>Interest Payment Mode</Content>
					<Style>FBret_disp11</Style>
				</IPM_DISPLAY>
			</List>
			<List>
				<INTEREST_PAY_MODE_P>
					<Type>Display</Type>
					<Content><mba:out name="INTEREST_PAY_MODE_DESC" object="cache" /></Content>
					<Style>FBret_disp22</Style>
				</INTEREST_PAY_MODE_P>
			</List>
		</ComboList>
	</Combo9>
	
	
	
	 
	<c:set var="IntPayMode"  value="${requestScope['UI_CACHE_MANAGER'].cache['INTEREST_PAY_MODE']}" />
				<c:if test="${IntPayMode=='Debit to Account'}">
				
	<Combo9>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<INT_AC_DISPLAY>
					<Type>Display</Type>
					<Content>Account No.</Content>
					<Style>FBret_disp11</Style>
				</INT_AC_DISPLAY>
			</List>
			<List>
				<INT_PAY_ACC_P>
					<Type>Display</Type>
					<Content><mba:out name="INT_PAY_ACC" object="cache" entity="ACCOUNTID" /></Content>
					<Style>FBret_disp22</Style>
				</INT_PAY_ACC_P>
			</List>
		</ComboList>
	</Combo9>
	
	</c:if>
	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	
	<mba:authorization/>	
	
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>


	<c:set var="online"  value="${requestScope['UI_CACHE_MANAGER'].cache['LAO_ONLINE']}" />
	<c:set var="offline"  value="${requestScope['UI_CACHE_MANAGER'].cache['LAO_OFFLINE']}" />

	<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBRetailComboStyle</Style>
		<ComboList>
	
			<List>
				<Button>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Cancel</Value>
					<Style>FBcancel_button</Style>	
					<OnClick>Android_ServiceRqs</OnClick>				
				</Button>
			</List>
				<List>
				
					<c:if test="${online=='Y'}">
				<SubmitOnline>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Submit Online</Value>
					<Style>FB_myFBSubmit</Style>					
				</SubmitOnline>
				</c:if>
				
				<c:if test="${offline=='Y'}">
				
				<SubmitOFFline>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Submit to RM</Value>
					<Style>FB_myFBSubmit</Style>					
				</SubmitOFFline>
				
				 </c:if>
				
				
			</List>
				
		</ComboList>
	</ButtonCombo>	
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>

	<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	</DivDataType>
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
		
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	
	<mba:mbparam/>

</LoanAccountOpening_Confirm>