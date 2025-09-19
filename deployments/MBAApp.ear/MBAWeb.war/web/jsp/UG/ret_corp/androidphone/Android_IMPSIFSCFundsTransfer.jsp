<%--@ include file="CommonInclude.jsp" --%>
<%@ taglib prefix="mba"  uri="/mba.tld"  %>
<%@ taglib prefix="fn"  uri="/mbafns.tld"  %>
<%@ page buffer="128kb" %>

<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>

<Android_IMPSTransferInitiate>

	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Header>IMPS Transfer</Header>
			<HeadIndicator>Transfers</HeadIndicator>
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


			<Himg3>faq_btn.png</Himg3>
			<Hlink3>NoPageLink</Hlink3>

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
				<Title>IFSC and Account</Title>
				<Selected>1</Selected>

				<DivDataType>
					<Type>DIVStart</Type>
					<Style>fbSearchTransactiondiv2</Style>
					<Value>DivDataType</Value>
				</DivDataType>

				<Combo1>
					<Type>Combo</Type>
					<Style>combo1Style_Act</Style>
					<ComboList>
						<!--
							<List> <xxxx> <Display> <Type>Display</Type> <Content>From
							:</Content> <Style>FBDisplay_Act</Style> </Display> </xxxx>
							</List>
						-->
						<List>
							
							<account>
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
									<!--
										<Himg2>search.png</Himg2> <Hlink2>Search_Transactions</Hlink2>
									-->
									<Himg3>faq_btn.png</Himg3>
									<Hlink3>NA_DepChq</Hlink3>
									<EndFlag>EndHere</EndFlag>

									<asd></asd>
									<Header>From :</Header>
									<Style>FBDisplay_Act</Style>
									<Hint>Select Account</Hint>
									<Style>Actext3</Style>

									<Header>Select Account</Header>
									<Style>titleLeftDisplay_Expand12</Style>
									<DataPerRow>1</DataPerRow>
									<mba:forEach items="${cm.cache['accountids']}" var="account">
									
									<AccountNo>${account.accountNickName }</AccountNo>
									<Style>titleLeftDisplay_Expands</Style>
									<URL>${account.accountNumber }</URL>
									</mba:forEach>			
									
									
								</Data>
							</account>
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
									<Content>Beneficiary IFSC :</Content>
									<Style>FBDisplay_Act</Style>
								</Display>
							</xxxx>
						</List>
						<List>


							<IFSCCode>
								<Type>Text</Type>
								<Value></Value>
								<PlaceHolder></PlaceHolder>
								<Style>MMID_Actext6</Style>

							</IFSCCode>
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
									<Content>Beneficiary Account:</Content>
									<Style>FBDisplay_Act</Style>
								</Display>
							</xxxx>
						</List>
						<List>


							<BNF_ACCT_NUMBER>
								<Type>Text</Type>
								<Value></Value>
								<PlaceHolder></PlaceHolder>
								<Style>MMID_Actext6</Style>

							</BNF_ACCT_NUMBER>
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
									<Content>Amount:</Content>
									<Style>FBDisplay_Act</Style>
								</Display>
							</xxxx>
						</List>
						<List>
							<xxxx>
								<ENTRY_AMT>
									<Type>Number</Type>
									<PlaceHolder>0.00</PlaceHolder>
									<Style>MMID_Actext3</Style>
								</ENTRY_AMT>
							</xxxx>
						</List>


						<List>
							<xxxx>
								<Number>
									<Type>Display</Type>
									<Content>INR</Content>
									<Style>MMID_Actext5</Style>
								</Number>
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
									<Content>Date :</Content>
									<Style>FBDisplay_Act</Style>
								</Display>
							</xxxx>
						</List>
						<List>

							<Text>
								<Type>Display</Type>
								<Content>${fn:getCurDate(cm) }</Content>
								<Style>MMID_Actext4</Style>
							</Text>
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
									<Content>Remarks :</Content>
									<Style>FBDisplay_Act</Style>
								</Display>
							</xxxx>
						</List>
						<List>
							<xxxx>
								<Remarks>
									<Type>Text</Type>
									<Value></Value>
									<PlaceHolder></PlaceHolder>
									<Style>MMID_Actext6</Style>

								</Remarks>
							</xxxx>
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
							<ButtonConfirm>

								<Type>Button</Type>
								<DisplayType>Button</DisplayType>
								<Value>Cancel</Value>
								<Style>FBcancel_button</Style>
								<OnClick>FBImpsTransfer</OnClick>
							</ButtonConfirm>
						</List>
						<List>
							<continue>

								<Type>Button</Type>
								<DisplayType>Submit</DisplayType>
								<Value>Continue</Value>
								<Style>FB_myFBSubmit</Style>
								<OnClick>FBPasswordIFSC</OnClick>
							</continue>
						</List>
					</ComboList>
				</ButtonCombo>
				<DivDataType>
					<Type>DIVEnd</Type>
					<Value>DivDataType</Value>
				</DivDataType>
			</Segment>


			<Segment>
				<Title>MMID and Mobile</Title>
				<Selected>2</Selected>

				<DivDataType>
					<Type>DIVStart</Type>
					<Style>fbSearchTransactiondiv2</Style>
					<Value>DivDataType</Value>
				</DivDataType>

				<Combo1>
					<Type>Combo</Type>
					<Style>combo1Style_Act</Style>
					<ComboList>
						<!--
							<List> <xxxx> <Display> <Type>Display</Type> <Content>From
							:</Content> <Style>Display_Act</Style> </Display> </xxxx> </List>
						-->
						<List>
							<Arrow>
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
									<!--
										<Himg2>search.png</Himg2> <Hlink2>Search_Transactions</Hlink2>
									-->
									<Himg3>faq_btn.png</Himg3>
									<Hlink3>NA_DepChq</Hlink3>
									<EndFlag>EndHere</EndFlag>

									<asd></asd>
									<Header>From :</Header>
									<Style>FBDisplay_Act</Style>
									<Header>Select Account</Header>
									<Style>Actext3</Style>

									<Header>Select Account</Header>
									<Style>titleLeftDisplay_Expand12</Style>
									<DataPerRow>1</DataPerRow>
									<%--
									<mba:forEach items="${cm.cache['accountids']}" var="account2">
									
									<AccountNo>${account2.accountId }</AccountNo>
									<Style>titleLeftDisplay_Expands</Style>
									<URL>${account2.accountValue }</URL>
									</mba:forEach>
									 --%>
									<AccountNo>1</AccountNo>
									<Style>titleLeftDisplay_Expands</Style>
									<URL>1</URL>
									
								</Data>
							</Arrow>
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
									<Content>Beneficiary MMID:</Content>
									<Style>FBDisplay_Act</Style>
								</Display>
							</xxxx>
						</List>
						<List>


							<Cheques>
								<Type>Number</Type>
								<Value></Value>
								<PlaceHolder></PlaceHolder>
								<Style>MMID_Actext6</Style>

							</Cheques>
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
									<Content>Beneficiary Mobile :</Content>
									<Style>FBDisplay_Act</Style>
								</Display>
							</xxxx>
						</List>
						<List>


							<Cheques>
								<Type>Number</Type>
								<Value></Value>
								<PlaceHolder></PlaceHolder>
								<Style>MMID_Actext6</Style>

							</Cheques>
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
									<Content>Amount:</Content>
									<Style>FBDisplay_Act</Style>
								</Display>
							</xxxx>
						</List>
						<List>
							<xxxx>
								<Number>
									<Type>Number</Type>
									<PlaceHolder>0.00</PlaceHolder>
									<Style>MMID_Actext3</Style>
								</Number>
							</xxxx>
						</List>

						<List>
							<xxxx>
								<Number>
									<Type>Display</Type>
									<Content>INR</Content>
									<Style>MMID_Actext5</Style>
								</Number>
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
									<Content>Date :</Content>
									<Style>FBDisplay_Act</Style>
								</Display>
							</xxxx>
						</List>
						<List>

							<Text>
								<Type>Display</Type>
								<Content>17/04/2012</Content>
								<Style>MMID_Actext4</Style>
							</Text>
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
									<Content>Remarks :</Content>
									<Style>FBDisplay_Act</Style>
								</Display>
							</xxxx>
						</List>
						<List>
							<xxxx>
								<Cheques>
									<Type>Text</Type>
									<Value></Value>
									<PlaceHolder></PlaceHolder>
									<Style>MMID_Actext6</Style>

								</Cheques>
							</xxxx>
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
							<Cancel>
								<Type>Button</Type>
								<DisplayType>Button</DisplayType>
								<Value>Cancel</Value>
								<Style>FBcancel_button</Style>
								<OnClick>FBImpsTransfer</OnClick>
							</Cancel>
						</List>
						<List>
							<ButtonConfirm>
								<Type>Button</Type>
								<DisplayType>Button</DisplayType>
								<Value>Continue</Value>
								<Style>FB_myFBSubmit</Style>
								<OnClick>FBPasswordMMID</OnClick>

							</ButtonConfirm>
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

</Android_IMPSTransferInitiate> 