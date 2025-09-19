<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<FixedDeposit_Open>

	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Open Fixed Deposit</Name>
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
		<Style>fbSearchTransactiondiv2</Style>
		<Value>DivDataType</Value>
	</DivDataType>

	<Combo1>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content>Deposit Amount</Content>
						<Style>Display_ActDisplays1</Style>
					</Display>
				</xxxx>
			</List>



			<List>
				<xxxx>
					<AMOUNT>
						<Type>Number</Type>
						<PlaceHolder>0</PlaceHolder>
						<Size>10</Size>
						<Rqd>True</Rqd>
						<Style>Actext3</Style>
					</AMOUNT>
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
						<Content>Period</Content>
						<Style>Display_OpenFD</Style>
					</Display>
				</xxxx>
			</List>
			<List>

				<Combo1>
					<Type>Combo</Type>
					<Style>Display_Act_Date</Style>
					<ComboList>
						<List>
							<xxxx>
								<depositDurationMonths>
									<Type>Number</Type>
									<PlaceHolder>Months</PlaceHolder>
									<Size>2</Size>
									<Style>textOpenFD</Style>
								</depositDurationMonths>
							</xxxx>
						</List>
						<List>
							<xxxx>
								<End_DateImage>
									<Type>Display</Type>
									<Content></Content>
									<Style>Display_dummy</Style>
								</End_DateImage>
							</xxxx>
						</List>

						<List>
							<xxxx>
								<depositDurationDays>
									<Type>Number</Type>
									<PlaceHolder>Days</PlaceHolder>
									<Size>3</Size>
									<Style>textOpenFD</Style>
								</depositDurationDays>
							</xxxx>
						</List>

					</ComboList>
				</Combo1>
			</List>

		</ComboList>
	</Combo1>
	
	


	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<!--<Debit_Account>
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
			<Style>Display_ActDisplays1</Style>
			<Hint></Hint>
			<Style>Actext3</Style>

			<Title>Select Account</Title>
			<Style>titleLeftDisplay_Expand12</Style>
			<DataPerRow>1</DataPerRow>
			<mba:forEach items="${ValueObject1}" var="accounts">
			<AccountNo>
			<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>
			</AccountNo>
			<Style>titleLeftDisplay_Expands</Style>
			<Value><mba:out value="${accounts.accountNumber}"/></Value>
			</mba:forEach>
		</Data>
	</Debit_Account>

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
	
	<Combo1>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content>Date</Content>
						<Style>Display_ActDisplays1</Style>
					</Display>
				</xxxx>
			</List>


			<List>

				<xxxx>

					<DATE>
						<Type>Date</Type>
						<Placeholder></Placeholder>
						<Style>Actext3</Style>
					</DATE>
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
						<Content>Identification Number</Content>
						<Style>Display_ActDisplays1</Style>
					</Display>
				</xxxx>
			</List>



			<List>
				<xxxx>
					<IDNO>
						<Type>Text</Type>
						<Size>10</Size>
						<Placeholder>Amit</Placeholder>
						<Style>Actext3</Style>
					</IDNO>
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
						<Content>Branch</Content>
						<Style>Display_ActDisplays1</Style>
					</Display>
				</xxxx>
			</List>

			<List>
				<BRANCH>
					<Type>Options</Type>
					<TSize>100</TSize>

					<Style>FBOptionDisplay3</Style>
					<Options>
						<mba:forEach items="${ValueObject7}" var="branch" varStatus="position">
						<Option>
						<Content><mba:out value="${branch.branchName}" /></Content>
						<Value><mba:out value="${position.index}"/></Value>
						
						</Option>
				</mba:forEach>
					</Options>
				</BRANCH>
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
						<Content>Tax Operative</Content>
						<Style>Display_ActDisplays1</Style>
					</Display>
				</xxxx>
			</List>
			<List>
				<TaxOperative>
					<Type>RadioButton</Type>
					<DisplayStyle>C</DisplayStyle>
					<Rqd>True</Rqd>
					<Style>FBOptionDisplay3_radio</Style>
					<Options>
						
						<Option>
							<Content>No</Content>
							<Value>No</Value>
							<Checked>1</Checked>
						</Option>
                          <Option>
							<Content>Yes</Content>
							<Value>Yes</Value>
							<Checked>0</Checked>
						</Option>
					</Options>
				</TaxOperative>
			</List>
		</ComboList>
	</Combo1>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>



	<Text1>
		<Type>Display</Type>
		<Content>Renew/Redeem Instructions</Content>
		<Style>FDRenewalBigText</Style>
	</Text1>
	
	<Combo1>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content>Transfer Proceeds To</Content>
						<Style>Display_Act</Style>
					</Display>
				</xxxx>
			</List>
			<List>
				<TRANSFERTYPE>
					<Type>RadioButton</Type>
					<DisplayStyle>C</DisplayStyle>
					<Rqd>True</Rqd>
					<Style>FBOptionDisplay3_radio</Style>
					<Options>
						<Option>
							<Content>Account</Content>
							<Value>MyAcc</Value>
							<Checked>1</Checked>
						</Option>
						<Option>
							<Content>Cheque</Content>
							<Value>Cheque</Value>
							<Checked>0</Checked>
						</Option>

					</Options>
				</TRANSFERTYPE>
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
						<Content>Principle Maturity</Content>
						<Style>Display_Act</Style>
					</Display>
				</xxxx>
			</List>
			<List>
				<PrincipalMaturity>
					<Type>RadioButton</Type>
					<DisplayStyle>C</DisplayStyle>
					<Rqd>True</Rqd>
					<Style>FBOptionDisplay3_radio</Style>
					<Options>
						<Option>
							<Content>Renew</Content>
							<Value>Renew</Value>
							<Checked>1</Checked>
						</Option>
						<Option>
							<Content>Redeem</Content>
							<Value>Redeem</Value>
							<Checked>0</Checked>
						</Option>
                      </Options>
					</PrincipalMaturity>
				
			</List>
		</ComboList>
	</Combo1>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<Text1>
		<Type>Display</Type>
		<Content>Interest Instruction</Content>
		<Style>FDRenewalBigText</Style>
	</Text1>
	
	<BigCombo1>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<Combo1>
					<Type>Combo</Type>
					<Style>FDRenewalcombo1</Style>
					<ComboList>

						<List>
							<InstructType>
								<Type>RadioButton</Type>
								<DisplayStyle>OBO</DisplayStyle>
								<Style>FDRenewalCheckBox</Style>
								<Options>
									<Option>
										<Content>Renew</Content>
										<Value>RenInt</Value>

										<Checked>1</Checked>
									</Option>
									<Option>
										<Content>Redeem</Content>
										<Value>RedInt</Value>

										<Checked>0</Checked>
									</Option>
								</Options>
							</InstructType>
						</List>
					</ComboList>
				</Combo1>
			</List>
			<List>

				<Combo2>
					<Type>Combo</Type>
					<Style>FDRenewalcombo1</Style>
					<ComboList>
						<List>
							<Inflow>
								<Type>Options</Type>
								<Title></Title>
								<Style>FBOptionDisplay21</Style>
								<Options>
								<mba:forEach items="${ValueObject5}" var="inflow">
								<Option>
								<Content><mba:out value="${inflow.description}" /></Content>
								<Value><mba:out value="${inflow.code}"/></Value>
								</Option>
			                                       </mba:forEach>

								</Options>
							</Inflow>
						</List>
						<List>
							<Outflow>
								<Type>Options</Type>
								<Title></Title>
								<Style>FBOptionDisplay21</Style>
								<Options>
								<mba:forEach items="${ValueObject5}" var="inflow">
								<Option>
								<Content><mba:out value="${inflow.description}" /></Content>
								<Value><mba:out value="${inflow.code}"/></Value>
								</Option>
			                                       </mba:forEach>

								</Options>
							</Outflow>
						</List>

					</ComboList>

				</Combo2>
			</List>
		</ComboList>


	</BigCombo1>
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
				<NextRq>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Continue</Value>
					<Style>FB_myFBSubmit</Style>
					
				</NextRq>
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
<mba:mbparam/>
	<Back>
		               <Type>Custom</Type>
						<DataTypeName>CustomBack</DataTypeName>
		              <Data>
		                        <BackRqd>Y</BackRqd>
		              </Data>        
    </Back>
</FixedDeposit_Open>