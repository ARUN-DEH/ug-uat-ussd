<%@ include file="CommonInclude.jsp" %>
<ViewCreditCardTransfer>

	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>View Transfer Details</Name>
			<HeadIndicator>Search Transactions</HeadIndicator>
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

<mba:favorite/>


			<!-- <Himg3>faq_btn.png</Himg3> <Hlink3>NoPageLink</Hlink3> -->
			<mba:Help/>
			<Endflg>EndHere</Endflg>
			<Flg>Y</Flg>

		</Data>
	</HeaderCustom>

	<SegmentTag>
		<Type>SegmentControl</Type>
		<Style>FBretsegment</Style>
		<PageLevel>0</PageLevel>
		<Segments>
			<Segment>
				<Title>Single</Title>
				<Selected>1</Selected>

				<DivDataType>
					<Type>DIVStart</Type>
					<Style>fbSearchTransactiondiv</Style>
					<Value>DivDataType</Value>
				</DivDataType>

				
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
										<Header>From </Header>
										<Style>Display_Act</Style>
										<Hint></Hint>
										<Style>Actext3</Style>
										
										<Header>Select Account</Header>
										<Style>titleLeftDisplay_Expand12</Style>
										<DataPerRow>1</DataPerRow>

										<mba:forEach items="${ValueObject1}" var="accounts" varStatus="frmindex">
			           					<AccountNo><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></AccountNo>
			            				<Style>titleLeftDisplay_Expands</Style>
			           					<Value><mba:out value="${frmindex.index}"/></Value>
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
										<Name>Account Details</Name>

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
										<Header>To </Header>
										<Style>Display_Act</Style>
										<Hint></Hint>
										<Style>Actext3</Style>

										<Header>Select Credit Card</Header>
										<Style>titleLeftDisplay_Expand12</Style>
										<DataPerRow>1</DataPerRow>

										<mba:forEach items="${ValueObject4}" var="creditCard" varStatus="toindex">
			           					<AccountNo><mba:out value="${creditCard.cardNo}" entity="CREDITCARDNO" /></AccountNo>
			            				<Style>titleLeftDisplay_Expands</Style>
			           					<Value><mba:out value="${toindex.index}"/></Value>
			             				</mba:forEach>
									</Data>
								</CREDIT_ACCOUNT>
							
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
							<Combo1>
								<Type>Combo</Type>
								<Style>Display_Act_Date</Style>
								<ComboList>
									<List>

										<xxxx>
											<TXN_DATE_FROM>
												<Type>Date</Type>
												<PlaceHolder></PlaceHolder>								
												<Style>Actext2</Style>												
											</TXN_DATE_FROM>
										</xxxx>
									</List>
									

									<List>
										<xxxx>
											<TXN_DATE_TO>
												<Type>Date</Type>
												<PlaceHolder></PlaceHolder>								
												<Style>Actext2</Style>											
											</TXN_DATE_TO>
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

				<ButtonCombo>
					<Type>Combo</Type>
					<Style>FBRetailComboStyle</Style>
					<ComboList>


						<List>
							<CancelRq>
								<Type>Button</Type>
								<DisplayType>Button</DisplayType>
								<Value>Cancel</Value>
								<Style>FBcancel_button_grey</Style>
								<OnClick>Android_TransactionMenu</OnClick>
							</CancelRq>
						</List>
						<List>
							<SingleGoRq>
								<Type>Button</Type>
								<DisplayType>Submit</DisplayType>
								<Value>Go</Value>
								<Style>FBGobuttonAcc_blue</Style>								
							</SingleGoRq>
						</List>

					</ComboList>
				</ButtonCombo>
				
				<DivDataType>
					<Type>DIVEnd</Type>
					<Value>DivDataType</Value>
				</DivDataType>

			</Segment>
			<Segment>
				<Title>Recurring</Title>
				<Selected>2</Selected>

				<DivDataType>
					<Type>DIVStart</Type>
					<Style>fbSearchTransactiondiv</Style>
					<Value>DivDataType</Value>
				</DivDataType>

				
								<DEBIT_ACCOUNT>
									<Type>Custom</Type>
									<DataTypeName>SimpleAccordian</DataTypeName>
									<Data>
										<Style1>FBHeadingLeft</Style1>
										<Style2>Dashboard</Style2>
										<Name>Account Details</Name>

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
										<Header>From </Header>
										<Style>Display_Act</Style>
										<Hint></Hint>
										<Style>Actext3</Style>

										<Header>Select Account</Header>
										<Style>titleLeftDisplay_Expand12</Style>
										<DataPerRow>1</DataPerRow>

						<mba:forEach items="${ValueObject1}" var="accounts" varStatus = "frmindex">
			            <AccountNo><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></AccountNo>
			            <Style>titleLeftDisplay_Expands</Style>
			            <Value><mba:out value="${frmindex.index}"/></Value>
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
										<Name>Account Details</Name>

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
										<Hint></Hint>
										<Style>Actext3</Style>

										<Header>Select Credit Card</Header>
										<Style>titleLeftDisplay_Expand12</Style>
										<DataPerRow>1</DataPerRow>

										<mba:forEach items="${ValueObject4}" var="creditCard" varStatus="toindex">
			           					<AccountNo><mba:out value="${creditCard.cardNo}" entity="CREDITCARDNO" /></AccountNo>
			            				<Style>titleLeftDisplay_Expands</Style>
			           					<Value><mba:out value="${toindex.index}"/></Value>
			             				</mba:forEach>
									</Data>
								</CREDIT_ACCOUNT>
							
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
							<Combo1>
								<Type>Combo</Type>
								<Style>Display_Act_Date</Style>
								<ComboList>
									<List>

										<xxxx>
											<TXN_DATE_FROM>
												<Type>Date</Type>
												<PlaceHolder></PlaceHolder>								
												<Style>Actext2</Style>												
											</TXN_DATE_FROM>
										</xxxx>
									</List>
									

									<List>
										<xxxx>
											<TXN_DATE_TO>
												<Type>Date</Type>
												<PlaceHolder></PlaceHolder>								
												<Style>Actext2</Style>												
											</TXN_DATE_TO>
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

				<ButtonCombo>
					<Type>Combo</Type>
					<Style>FBRetailComboStyle</Style>
					<ComboList>


						<List>
							<CancelRq>
								<Type>Button</Type>
								<DisplayType>Button</DisplayType>
								<Value>Cancel</Value>
								<Style>FBcancel_button_grey</Style>
								<OnClick>Android_TransactionMenu</OnClick>
							</CancelRq>
						</List>
						<List>
							<RecGoRq>
								<Type>Button</Type>
								<DisplayType>Submit</DisplayType>
								<Value>Go</Value>
								<Style>FBGobuttonAcc_blue</Style>								
							</RecGoRq>
						</List>

					</ComboList>
				</ButtonCombo>
				
				<DivDataType>
					<Type>DIVEnd</Type>
					<Value>DivDataType</Value>
				</DivDataType>
			</Segment>

		</Segments>
	</SegmentTag>
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
		<Back>
			<Type>Custom</Type>
			<DataTypeName>CustomBack</DataTypeName>
			<Data>
				<BackRqd>Y</BackRqd>
			</Data>
	</Back>
</ViewCreditCardTransfer>