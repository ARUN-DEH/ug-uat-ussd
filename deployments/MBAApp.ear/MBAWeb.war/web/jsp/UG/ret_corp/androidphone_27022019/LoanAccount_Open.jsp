<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<LoanAccount_Open>	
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

	
			<mba:favorite/>			
			<mba:Help/> 
			
			<Endflg>EndHere</Endflg>
			<Flg>Y</Flg>

		</Data>
	</HeaderCustom>
<mba:set var="ACCIDX" value="${cm.cache['ACC_IDX']}"/>
	<DivDataType>
		<Type>DIVStart</Type>
		<Style>Loandiv2</Style>
		<Value>DivDataType</Value>
	</DivDataType>

	<Combo1>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<LOAN_DISPLAY>					
						<Type>Display</Type>
						<Content>Loan Amount</Content>
						<Style>Display_Loan</Style>				
				</LOAN_DISPLAY>
			</List>



			<List>
				<USERENTEREDAMOUNT>					
						<Type>Number</Type>
						<Style>Loan_Text</Style>
						<Placeholder>0.00</Placeholder>
						<Size>10</Size>	
						<Rqd>True</Rqd>					
				</USERENTEREDAMOUNT>
			</List>


		</ComboList>
	</Combo1>


	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<Combo1>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<CURRENCY_DISPLAY>					
						<Type>Display</Type>
						<Content>Currency</Content>
						<Style>Display_Loan</Style>					
				</CURRENCY_DISPLAY>
			</List>

			<List>
				<USERCHOSENCURRENCY>
					<Type>Options</Type>
					<TSize>100</TSize>

					<Style>SRLoan_DropDown</Style>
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
	</Combo1>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<Combo2>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<DATE_DISPLAY>
					
						<Type>Display</Type>
						<Content>Date </Content>
						<Style>Display_Loan</Style>
					
				</DATE_DISPLAY>
			</List>


			<List>

				<LOAN_START_DATE>					
						<Type>Date</Type>
						<Placeholder></Placeholder>
						<Style>Loan_Text</Style>					
				</LOAN_START_DATE>
			</List>

		</ComboList>
	</Combo2>



	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	<Combo3>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				
					<DISB_MOD_DISPLAY>
						<Type>Display</Type>
						<Content>Disbursement Mode</Content>
						<Style>Display_Loan</Style>
					</DISB_MOD_DISPLAY>
				
			</List>
			<List>
				<DISBURSEMENT_MODE>
					<Type>RadioButton</Type>
					<DisplayStyle>C</DisplayStyle>
					<Rqd>True</Rqd>
					<Style>Loan_RadioButton</Style>
					<Options>
						<Option>
							<Content>Account</Content>
							<Value>Credit to Account</Value>
							<Checked>1</Checked>
						</Option>
						<Option>
							<Content>Cheque</Content>
							<Value>By Cheque</Value>
							<Checked>0</Checked>
						</Option>

					</Options>
				</DISBURSEMENT_MODE>
			</List>
		</ComboList>
	</Combo3>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<!--<USERCHOSENACCID_LOAN>
		<Type>Custom</Type>
		<DataTypeName>SimpleAccordian</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Style2>Dashboard</Style2>
			<Name>General</Name>

			<Headerinfo>Headerinfo</Headerinfo>
			<Content1>fbDateText_Layout</Content1>
			<Content2>FBheadlogout</Content2>
			<Content3>FBmainheader</Content3>
			<Content4>fbfinacleogo</Content4>

			<Icon1>alertson_normal.png</Icon1>
			<Link1>NA_DepChq</Link1>
			<Icon2>statistics_normal.png</Icon2>
			<Link2>NA_DepChq </Link2>
			<Icon3>sale_normal.png</Icon3>
			<Link3>NA_DepChq </Link3>
			<Icon4>favourite_normal.png</Icon4>
			<Link4>NA_DepChq</Link4>
			<Icon5>preferences_normal.png</Icon5>
			<Link5>NA_DepChq</Link5>

			<Himg1>More_icon.png</Himg1>
			<Hlink1>NA_DepChq</Hlink1>

			<Himg3>faq_btn.png</Himg3>
			<Hlink3>NA_DepChq</Hlink3>
			<EndFlag>EndHere</EndFlag>

			<asd></asd>
			<TextView>Account No.</TextView>
			<Style>Display_Loan</Style>
			<Hint>Select Account</Hint>
			<Style>Loan_Text</Style>

			<Title>Select Accounts</Title>
			<Style>titleLeftDisplay_Expand12</Style>
			<DataPerRow>1</DataPerRow>							
						
						<mba:forEach items="${ValueObject1}" var="accounts">
						<AccountNo><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>
						</AccountNo>
						<Style>titleLeftDisplay_Expands</Style>					
						<Value><mba:out value="${accounts.accountNumber}"/></Value>
						</mba:forEach>
			
		</Data>
	</USERCHOSENACCID_LOAN>

	-->
	<INITOR_ID>
		<Type>Custom</Type>
		<DataTypeName>SimpleAccordian</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Style2>Dashboard</Style2>
			<Header>Account Details</Header>

			<Headerinfo>Headerinfo</Headerinfo>
			<Content1>fbDateText_Layout</Content1>
			<Content2>FBheadlogout</Content2>
			<Content3>FBmainheader</Content3>
			<Content4>fbfinacleogo</Content4>

			<Icon1>alertson_normal.png</Icon1>
			<Link1>NA_DepChq</Link1>
			<Icon2>statistics_normal.png</Icon2>
			<Link2>NA_DepChq </Link2>
			<Icon3>sale_normal.png</Icon3>
			<Link3>NA_DepChq </Link3>
			<Icon4>favourite_normal.png</Icon4>
			<Link4>NA_DepChq</Link4>
			<Icon5>preferences_normal.png</Icon5>
			<Link5>NA_DepChq</Link5>

			<Himg1>More_icon.png</Himg1>
			<Hlink1>NA_DepChq</Hlink1>
						<Himg2>search.png</Himg2>
						<Hlink2>Search_Transactions</Hlink2>
			<Himg3>faq_btn.png</Himg3>
			<Hlink3>NA_DepChq</Hlink3>
			<EndFlag>EndHere</EndFlag>

			<mba:forEach items="${ValueObject1}" var="AccDetails" varStatus="rowCount">
						<mba:if test="${ACCIDX eq rowCount.index}">
						<Content><mba:out value="${rowCount.index+1}"/></Content>
						</mba:if>
						</mba:forEach>
						
			<Header>From</Header>
			<Style>Display_Act</Style>
			<Hint></Hint>
			<Style>Actext3</Style>

						<Header>Select Account</Header>
			<Style>titleLeftDisplay_Expand12</Style>
			<DataPerRow>1</DataPerRow>
						<mba:forEach items="${ValueObject1}" var="accounts">
						<AccountNo><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></AccountNo>
						<Style>titleLeftDisplay_Expands</Style>
						<Value><mba:out value="${accounts.accountNumber}"/></Value>
						</mba:forEach>
			
			
		</Data>
	</INITOR_ID>
	
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
<Combo1>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Account Balance :</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>					
					<mba:forEach items="${ValueObject1}" var="AccDetails" varStatus="RowCount">
					<mba:if test="${ACCIDX eq RowCount.index}">
					<Content><mba:out value="${AccDetails.accountBalance}"/></Content>	
					</mba:if>	
					<mba:if test="${ACCIDX eq null}">
					<Content><mba:out value="${AccDetails.accountBalance}"/></Content>	
					</mba:if>						
					</mba:forEach>					
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</Combo1>
	<Combo4>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				
					<INT_Display>
						<Type>Display</Type>
						<Content>Interest Rate</Content>
						<Style>Display_Loan</Style>
					</INT_Display>
				
			</List>



			<List>
			
					
					<INTEREST_RATE_VALUE_D>
					<Type>Display</Type>
					<Content><mba:out name="INTEREST_RATE_VALUE" object="cache" />%
					</Content>
					<Style>Display_Loan</Style>
					</INTEREST_RATE_VALUE_D>
				
			</List>


		</ComboList>
	</Combo4>

					<INTEREST_RATE_VALUE>
						<Type>HiddenDisplay</Type>						
						<Content><mba:out name="INTEREST_RATE_VALUE" object="cache" /></Content>											
					</INTEREST_RATE_VALUE>
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	


	<Combo5>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				
					<PURPOSE_Display>
						<Type>Display</Type>
						<Content>Purpose</Content>
						<Style>Display_Loan</Style>
					</PURPOSE_Display>
				
			</List>



			<List>			
					<PURPOSE>
						<Type>Text</Type>
						<Style>Loan_Text</Style>
						<Placeholder></Placeholder>
						<Size>20</Size>	
						
					</PURPOSE>				
			</List>


		</ComboList>
	</Combo5>


	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>



	<Text1>
		<Type>Display</Type>
		<Content>Repayment Options</Content>
		<Style>FDRenewalBigText</Style>
	</Text1>
	
	<Combo6>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				
					<PPM_Display>
						<Type>Display</Type>
						<Content>Principal Payment Mode</Content>
						<Style>Display_Loan</Style>
					</PPM_Display>
				
			</List>
			<List>
				<PRINCIPAL_PAY_MODE>
					<Type>RadioButton</Type>
					<DisplayStyle>C</DisplayStyle>
					<Rqd>True</Rqd>
					<Style>Loan_RadioButton</Style>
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
	</Combo6>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<PRIN_PAY_ACC>
		<Type>Custom</Type>
		<DataTypeName>SimpleAccordian</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Style2>Dashboard</Style2>
			<Name>General</Name>

			<Headerinfo>Headerinfo</Headerinfo>
			<Content1>fbDateText_Layout</Content1>
			<Content2>FBheadlogout</Content2>
			<Content3>FBmainheader</Content3>
			<Content4>fbfinacleogo</Content4>

			<Icon1>alertson_normal.png</Icon1>
			<Link1>NA_DepChq</Link1>
			<Icon2>statistics_normal.png</Icon2>
			<Link2>NA_DepChq </Link2>
			<Icon3>sale_normal.png</Icon3>
			<Link3>NA_DepChq </Link3>
			<Icon4>favourite_normal.png</Icon4>
			<Link4>NA_DepChq</Link4>
			<Icon5>preferences_normal.png</Icon5>
			<Link5>NA_DepChq</Link5>

			<Himg1>More_icon.png</Himg1>
			<Hlink1>NA_DepChq</Hlink1>

			<Himg3>faq_btn.png</Himg3>
			<Hlink3>NA_DepChq</Hlink3>
			<EndFlag>EndHere</EndFlag>

			<asd></asd>
			<TextView>Account No.</TextView>
			<Style>Display_Loan</Style>
			<Hint>Select Account</Hint>
			<Style>Loan_Text</Style>

			<Title>Select Accounts</Title>
			<Style>titleLeftDisplay_Expand12</Style>
			<DataPerRow>1</DataPerRow>
			<mba:forEach items="${ValueObject1}" var="accounts">
						<AccountNo><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>
						</AccountNo>
						<Style>titleLeftDisplay_Expands</Style>
						<Value><mba:out value="${accounts.accountNumber}"/></Value>
						</mba:forEach>
		</Data>
	</PRIN_PAY_ACC>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<Combo8>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				
					<IPM_Display>
						<Type>Display</Type>
						<Content>Interest Payment Mode</Content>
						<Style>Display_Loan</Style>
					</IPM_Display>
				
			</List>
			<List>
				<INTEREST_PAY_MODE>
					<Type>RadioButton</Type>
					<DisplayStyle>C</DisplayStyle>
					<Rqd>True</Rqd>
					<Style>Loan_RadioButton</Style>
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
	</Combo8>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<INT_PAY_ACC>
		<Type>Custom</Type>
		<DataTypeName>SimpleAccordian</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Style2>Dashboard</Style2>
			<Name>General</Name>

			<Headerinfo>Headerinfo</Headerinfo>
			<Content1>fbDateText_Layout</Content1>
			<Content2>FBheadlogout</Content2>
			<Content3>FBmainheader</Content3>
			<Content4>fbfinacleogo</Content4>

			<Icon1>alertson_normal.png</Icon1>
			<Link1>NA_DepChq</Link1>
			<Icon2>statistics_normal.png</Icon2>
			<Link2>NA_DepChq </Link2>
			<Icon3>sale_normal.png</Icon3>
			<Link3>NA_DepChq </Link3>
			<Icon4>favourite_normal.png</Icon4>
			<Link4>NA_DepChq</Link4>
			<Icon5>preferences_normal.png</Icon5>
			<Link5>NA_DepChq</Link5>

			<Himg1>More_icon.png</Himg1>
			<Hlink1>NA_DepChq</Hlink1>

			<Himg3>faq_btn.png</Himg3>
			<Hlink3>NA_DepChq</Hlink3>
			<EndFlag>EndHere</EndFlag>

			<asd></asd>
			<TextView>Account No.</TextView>
			<Style>Display_Loan</Style>
			<Hint>Select Account</Hint>
			<Style>Loan_Text</Style>

			<Title>Select Accounts</Title>
			<Style>titleLeftDisplay_Expand12</Style>
			<DataPerRow>1</DataPerRow>
			<mba:forEach items="${ValueObject1}" var="accounts">
						<AccountNo><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>
						</AccountNo>
						<Style>titleLeftDisplay_Expands</Style>					
						<Value><mba:out value="${accounts.accountNumber}"/></Value>
						</mba:forEach>
		</Data>
	</INT_PAY_ACC>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBRetailComboStyle</Style>
		<ComboList>

			<List>
				<Confirm>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Continue</Value>
					<Style>FB_myFBSubmit</Style>					
				</Confirm>
			</List>
		</ComboList>
	</ButtonCombo>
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
	
	<Back>
		               	<Type>Custom</Type>
						<DataTypeName>CustomBack</DataTypeName>
		              	<Data>
		                 <BackRqd>Y</BackRqd>
		              	</Data>        
    </Back>	
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	
	<mba:mbparam/>

</LoanAccount_Open>