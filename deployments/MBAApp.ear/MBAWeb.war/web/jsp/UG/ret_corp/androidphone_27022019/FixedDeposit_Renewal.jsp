<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<FixedDeposit_Renewal>

	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Renew Fixed Deposit</Name>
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

			<!--
				<Himg1>More_icon.png</Himg1> <Hlink1>NoPageLink</Hlink1>


				<Himg3>faq_btn.png</Himg3> <Hlink3>NoPageLink</Hlink3>
			-->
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

	<Deposit_Account>
						<Type>Custom</Type>
						<DataTypeName>SimpleAccordian</DataTypeName>
						<Data>
							<Style1>FBHeadingLeft</Style1>
							<Style2>Dashboard</Style2>
							<Name>Break Fixed Deposit</Name>
	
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
							<!--<Himg2>search.png</Himg2>
							<Hlink2>Search_Transactions</Hlink2>
							--><Himg3>faq_btn.png</Himg3>
							<Hlink3>NA_DepChq</Hlink3>
							<EndFlag>EndHere</EndFlag>
	
							<asd></asd>
							<Title>Deposit account</Title>
							<Style>Display_Act</Style>
							<Hint></Hint>
							<Style>Actext3</Style>
	
							<Title>Select Accounts</Title>
							<Style>titleLeftDisplay_Expand12</Style>
							<DataPerRow>1</DataPerRow>						
							<mba:forEach items="${ValueObject2}" var="accounts">
							<AccountNo>
							<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>
							</AccountNo>
							<Style>titleLeftDisplay_Expands</Style>
							<Value><mba:out value="${accounts.accountNumber}"/></Value>
							</mba:forEach> 
							
						</Data>
				</Deposit_Account>
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>


	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<Text1>
		<Type>Display</Type>
		<Content>Renewal Instructions</Content>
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
						<Content>Type</Content>
						<Style>Display_Act</Style>
					</Display>
				</xxxx>
			</List>

			<List>
				<RENEWAL>
					<Type>Options</Type>
					<TSize>100</TSize>
					<Style>FBOptionDisplay3</Style>
					<Options>
						<!-- <Option>
						<Content>Select</Content>
						</Option> -->
											
						<mba:forEach items="${ValueObject4}" var="Renewal">
						<Option>
						<Content><mba:out value="${Renewal.description}"/></Content>
						<Value><mba:out value="${Renewal.code}"/></Value>
						</Option>
			                       </mba:forEach>
					</Options>
				</RENEWAL>
			</List>
		</ComboList>
	</Combo1>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
				<!--<Combo1>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content>Redeem Account No.</Content>
						<Style>Display_Act</Style>
					</Display>
				</xxxx>
			</List>

			<List>
				<Redeem_Account>
					<Type>Options</Type>
					<TSize>100</TSize>
					<Style>FBOptionDisplay3</Style>
					<Options>
						 <Option>
						<Content>Select</Content>
						  <Value>-1</Value>  
						</Option> 
											
						<mba:forEach items="${ValueObject1}" var="accounts">
						<Option>
						<Content><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></Content>
						<Value><mba:out value="${accounts.accountNumber}"/></Value>
						</Option>
			                       </mba:forEach>
					</Options>
				</Redeem_Account>
			</List>
		</ComboList>
	</Combo1>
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
						<Content>Period</Content>
						<Style>Display_rech_105</Style>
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
									<Value></Value>
									<PlaceHolder>Months</PlaceHolder>
									<Size>2</Size>
									<Style>textFDRenewal</Style>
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
									<Value></Value>
									<Size>3</Size>
									<PlaceHolder>Days</PlaceHolder>
									<Style>textFDRenewal</Style>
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
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>


	<Text1>
		<Type>Display</Type>
		<Content>Interest Instructions</Content>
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
										<Content>Reinvest</Content>
										<Value>CalculateInflow</Value>

										<Checked>1</Checked>
									</Option>
									<Option>
										<Content>Redeem</Content>
										<Value>CalculateOutflow</Value>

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
								<!-- <Option>
								<Content>Select</Content>
								<Value>-1</Value>
								</Option> -->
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
									<!-- <Option>
									<Content>Select</Content>
									<Value>-1</Value>
									</Option> -->
									<mba:forEach items="${ValueObject6}" var="outflow">
									<Option>
									<Content><mba:out value="${outflow.description}" /></Content>
									<Value><mba:out value="${outflow.code}"/></Value>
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


         <RequestId>
		<Type>HiddenDisplay</Type>
		<Content>FDR</Content>
	</RequestId>



	<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	</DivDataType>

	<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBRetailComboStyle</Style>
		<ComboList>

			<!--<List>
				<Button>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Cancel</Value>
					<Style>FBcancel_button</Style>
					<OnClick>FB_ServiceRequest_NewList</OnClick>
				</Button>
			</List>-->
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


	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
						
	                  <mba:mbparam/>
	
	<Back>
		<Type>Custom</Type>
		<DataTypeName>CustomBack</DataTypeName>
		<Data>
			<BackRqd>Y</BackRqd>
		</Data>
	</Back>

</FixedDeposit_Renewal>