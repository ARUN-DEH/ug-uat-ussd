<%@ include file="CommonInclude.jsp" %>
<Android_EditRecurringPayment>
	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Header>View Payment Details</Header>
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

			<Himg1>More_icon.png</Himg1>
			<Hlink1>NoPageLink</Hlink1>
			<mba:Help/>
			<Endflg>EndHere</Endflg>
			<Flg>Y</Flg>

		</Data>
	</HeaderCustom>

	<DivDataType>
		<Type>DIVStart</Type>
		<Style>fbSearchTransactiondiv2</Style>
		<Value>DivDataType</Value>
	</DivDataType>
	
	<mba:set var="payment" value="${ValueObject4}"></mba:set>
	<mba:set var="selectedAccount" value="${ValueObject3}"></mba:set>
	<mba:set var="selectedBiller" value="${ValueObject9}"></mba:set>
	
	<DEBIT_ACCOUNT>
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

			<Himg3>faq_btn.png</Himg3>
			<Hlink3>NA_DepChq</Hlink3>
			<EndFlag>EndHere</EndFlag>

			<asd></asd>
			<Header>From</Header>
			<Style>Display_Act</Style>
			<Hint><mba:out value="${selectedAccount.accountNumber}" entity="ACCOUNTID"/></Hint>
			<Style>Actext3</Style>

			<Header>Select Account</Header>
			<Style>titleLeftDisplay_Expand12</Style>
			<DataPerRow>1</DataPerRow>

			<mba:forEach items="${ValueObject1}" var="account" varStatus="position">
<AccountNo><mba:out value="${account.accountNumber}" entity="ACCOUNTID"/></AccountNo>
<Style>titleLeftDisplay_Expands</Style>
<Value>${position.index}</Value>
</mba:forEach>

		</Data>
	</DEBIT_ACCOUNT>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<CREDIT_ACCOUNT>
		<Type>Custom</Type>
		<DataTypeName>SimpleAccordian</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Style2>Dashboard</Style2>
			<Header>Biller Details</Header>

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
			<Header>To</Header>
			<Style>Display_Act</Style>
			<Hint><mba:out value="${selectedBiller.billerNickName}"/></Hint>
			<Style>Actext3</Style>

			<Header>Select Biller</Header>
			<Style>titleLeftDisplay_Expand12</Style>
			<DataPerRow>1</DataPerRow>

			<mba:forEach items="${ValueObject2}" var="biller" varStatus="position" >
						 <AccountNo><mba:out value="${biller.billerNickName}"/></AccountNo>
						<Style>titleLeftDisplay_Expands</Style>
						<Value>${position.index}</Value>
						</mba:forEach>

		</Data>
	</CREDIT_ACCOUNT>
	
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<mba:set var="payment" value="${ValueObject4}"></mba:set>

	<Combo1>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content>Amount</Content>
						<Style>Display_Act</Style>
					</Display>
				</xxxx>
			</List>
			<List>
				<xxxx>
					<ENTRY_AMT>
						<Type>Number</Type>
						<Value><mba:out value="${payment.totalAmount}"/></Value>
						<Style>Actext2</Style>
						<Rqd>True</Rqd>
					</ENTRY_AMT>
				</xxxx>
			</List>
			<List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content></Content>
						<Style>Display_Act</Style>
					</Display>
				</xxxx>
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
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content>Currency</Content>
						<Style>Display_Act</Style>
					</Display>
				</xxxx>
			</List>
			<List>
				<TXN_CRN>
					<Type>Options</Type>
					<TSize>100</TSize>
					<Style>FBOptionDisplay2</Style>
					<Options>
						<mba:set var="currency" value="${payment.transactionCurrency}"></mba:set>
						<mba:forEach items="${ValueObject5}" var="cocd" >
						<Option>
							<Content><mba:out value="${cocd.description}"/></Content>
							<Value><mba:out value="${cocd.code}"/></Value>
							<mba:choose>
				<mba:when test="${cocd.code eq currency}">
							<Selected>1</Selected>
							</mba:when>
				</mba:choose>
							</Option>
</mba:forEach>
					</Options>
				</TXN_CRN>
			</List>
			<List>
				<xxxx>
					<End_DateImage>
						<Type>Display</Type>
						<Content></Content>
						<Style>Display_Act</Style>
					</End_DateImage>
				</xxxx>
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
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content>Date</Content>
						<Style>Display_Act</Style>
					</Display>
				</xxxx>
			</List>

			<List>
				<xxxx>
					<TXN_DATE>
						<Type>Date</Type>
						<DefDay><mba:out name="DATE_DAY" object="cache" /></DefDay>
            			<DefMonth><mba:out name="DATE_MONTH" object="cache" /></DefMonth>
            			<DefYear><mba:out name="DATE_YEAR" object="cache" /></DefYear>
						<Style>Actext2</Style>
						<ValidationEnabled>False</ValidationEnabled>
					</TXN_DATE>
				</xxxx>
			</List>

			<List>
				<xxxx>
					<End_DateImage>
						<Type>Display</Type>
						<PlaceHolder></PlaceHolder>
						<Size></Size>
						<Style>Actext2txt</Style>
					</End_DateImage>
				</xxxx>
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
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content>Frequency</Content>
						<Style>Display_Act</Style>
					</Display>
				</xxxx>
			</List>
			<List>
				<REC_FREQ>
					<Type>Options</Type>
					<TSize>100</TSize>
					<Style>FBOptionDisplay2</Style>
					<Options>
						<mba:set var="frequency" value="${payment.recurringFrequency}"></mba:set>
						<mba:forEach items="${ValueObject6}" var="cocd" >
						<Option>
							<Content><mba:out value="${cocd.description}"/></Content>
							<Value><mba:out value="${cocd.code}"/></Value>
							<mba:choose>
				<mba:when test="${cocd.description eq frequency}">
							<Selected>1</Selected>
							</mba:when>
				</mba:choose>
							</Option>
</mba:forEach>
					</Options>
				</REC_FREQ>
			</List>
			<List>
				<xxxx>
					<End_DateImage>
						<Type>Display</Type>
						<Content></Content>
						<Style>Display_Act</Style>
					</End_DateImage>
				</xxxx>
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
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content>Installments</Content>
						<Style>Display_Act</Style>
					</Display>
				</xxxx>
			</List>
			<List>
				<xxxx>
					<REC_INSTLMNT>
						<Type>Number</Type>
						<Value><mba:out value="${payment.noOfInstallments}"/></Value>
						<Style>Actext2</Style>
						<Rqd>True</Rqd>
						<Size>5</Size>
					</REC_INSTLMNT>
				</xxxx>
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
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content>No. Of Days</Content>
						<Style>Display_Act</Style>
					</Display>
				</xxxx>
			</List>
			<List>
				<xxxx>
					<REC_NDAYS>
						<Type>Number</Type>
						<mba:set var="frequency" value="Every N Days"></mba:set>
	
	<mba:choose>
				<mba:when test="${payment.recurringFrequency eq frequency}">
						<Value><mba:out value="${payment.noOfDays}"/></Value>
						</mba:when>
						 <mba:otherwise>
						 <Value></Value>
						 </mba:otherwise>
				</mba:choose>
				<Size>5</Size>
						<Style>Actext2</Style>
					</REC_NDAYS>
				</xxxx>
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
							<xxxx>
								<Display>
									<Type>Display</Type>
									<Content>Holiday</Content>
									<Style>Display_Act</Style>
								</Display>
							</xxxx>
						</List>
						<List>
							<HOL_CRIT>
								<Type>RadioButton</Type>
								<DisplayStyle>C</DisplayStyle>
								<Style>FBOptionDisplay3_radio</Style>
								<Options>
									<mba:set var="holCrit" value="${ValueObject8}"></mba:set>
								  <mba:forEach items="${ValueObject7}" var="cocd">
									<Option>
		                                 <Content><mba:out value="${cocd.description}"/></Content>
		                                 <Value><mba:out value="${cocd.code}"/></Value>
		                                 <mba:choose>
		                                <mba:when test="${cocd.code eq holCrit}">
		                                 <Checked>1</Checked>
		                                 </mba:when>
		                                 </mba:choose>
		                                 
									</Option>
									</mba:forEach>
								</Options>
							</HOL_CRIT>
												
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
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content>Remarks</Content>
						<Style>Display_Act</Style>
					</Display>
				</xxxx>
			</List>
			<List>
				<xxxx>
					<REMARKS>
						<Type>Text</Type>
						<Value></Value>
						<Style>Actext3</Style>
						<Size>25</Size>
					</REMARKS>
				</xxxx>
			</List>
		</ComboList>
	</Combo1>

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
				<ButtonCancel>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Cancel</Value>
					<Style>FBcancel_button</Style>
					<OnClick>Android_PaymentMenuUrlRqs</OnClick>
				</ButtonCancel>
			</List>
			<List>
				<ButtonContinue>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Continue</Value>
					<Style>FB_myFBSubmit</Style>
				</ButtonContinue>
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
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam />
<Back>
               <Type>Custom</Type>
				<DataTypeName>CustomBack</DataTypeName>
              <Data>
                        <BackRqd>Y</BackRqd>
                      
              </Data>        
    </Back>	
</Android_EditRecurringPayment>