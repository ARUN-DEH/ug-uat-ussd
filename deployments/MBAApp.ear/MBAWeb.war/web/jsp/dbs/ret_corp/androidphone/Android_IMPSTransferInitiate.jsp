<%--@ include file="CommonInclude.jsp" --%>
<%@ taglib prefix="mba"  uri="/mba.tld"  %>
<%@ include file="CommonInclude.jsp" %>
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
<mba:favorite/>

			<mba:Help/>
			<!--<Himg3>faq_btn.png</Himg3>
			<Hlink3>NoPageLink</Hlink3>-->

			<Endflg>EndHere</Endflg>
			<Flg>Y</Flg>

		</Data>
	</HeaderCustom>
<mba:set var="ACCIDX" value="${cm.cache['ACC_IDX']}"/>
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
									
									<Himg3>faq_btn.png</Himg3>
									<Hlink3>NA_DepChq</Hlink3>
									<EndFlag>EndHere</EndFlag>

									<mba:forEach items="${cm.cache['accountids']}" var="AccDetails" varStatus="rowCount">
									<mba:if test="${ACCIDX eq rowCount.index}">
									<Content><mba:out value="${rowCount.index}"/></Content>	
									</mba:if>
									</mba:forEach>
									<Header>From </Header>
									<Style>FBDisplay_Act</Style>
									<Hint></Hint>
									<Style>Actext3</Style>

									<Header>IMPS Registered Accounts</Header>
									<Style>titleLeftDisplay_Expand12</Style>
									<DataPerRow>1</DataPerRow>
									<mba:forEach items="${cm.cache['accountids']}" var="account">
									<AccountNo><mba:out value="${account.accountNickName}" entity="ACCOUNTID"/></AccountNo>
									<Style>titleLeftDisplay_Expands</Style>
									<URL>${account.accountNumber}</URL>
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
					<mba:forEach items="${cm.cache['accountids']}" var="AccDetails" varStatus="RowCount">
					<mba:if test="${ACCIDX eq RowCount.index + 1}">
					<Content><mba:out value="${AccDetails.accountBalance}"/></Content>	
					</mba:if>	
					<mba:if test="${ACCIDX eq 0}">
					<Content><mba:out value="${AccDetails.accountBalance}"/></Content>	
					</mba:if>						
					</mba:forEach>					
					<Style>FBret_disp22</Style>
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
									<Content>Beneficiary IFSC </Content>
									<Style>FBDisplay_Act</Style>
								</Display>
							</xxxx>
						</List>
						<List>


							<IFSCCode>
								<Type>Text</Type>
								<Value></Value>
								<PlaceHolder></PlaceHolder>
								<Style>Actext2</Style>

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
									<Content>Beneficiary Account</Content>
									<Style>FBDisplay_Act</Style>
								</Display>
							</xxxx>
						</List>
						<List>


							<BNF_ACCT_NUMBER>
								<Type>Text</Type>
								<Value></Value>
								<PlaceHolder></PlaceHolder>
								<Style>Actext2</Style>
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
									<Style>Actext2</Style>
								</ENTRY_AMT>
							</xxxx>
						</List>


						<List>
							<xxxx>
								<Number>
									<Type>Display</Type>
									<Content>INR</Content>
									<Style>Actext2</Style>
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
									<Content>Date </Content>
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
									<Content>Remarks </Content>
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
									<Style>Actext2</Style>
									<Size>25</Size>
								</Remarks>
							</xxxx>
						</List>
					</ComboList>
				</Combo1>
				<LineBreak>
					<Type>LineBreak</Type>
				</LineBreak>
<ADD_IMPSBENEFICIARY>
		<Type>CheckBox</Type>
		<Options>
			<Option>
				<Content>Add to IMPS Beneficiary List</Content>
				<Value>Y</Value>
				<Checked>0</Checked>
			</Option>
		</Options>
	</ADD_IMPSBENEFICIARY>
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
									<Content>Nick Name </Content>
									<Style>FBDisplay_Act</Style>
								</Display>
							</xxxx>
						</List>
						<List>
							<xxxx>
								<NICK_NAME>
									<Type>Text</Type>
									<Value></Value>
									<PlaceHolder></PlaceHolder>
									<Style>MMID_Actext6</Style>
									<Size>25</Size>
								</NICK_NAME>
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
								<OnClick>Android_TransactionMenu</OnClick>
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
				<Selected>0</Selected>

				<DivDataType>
					<Type>DIVStart</Type>
					<Style>fbSearchTransactiondiv2</Style>
					<Value>DivDataType</Value>
				</DivDataType>

				<Combo1>
									<Type>Combo</Type>
									<Style>combo1Style_Act</Style>
									<ComboList>
									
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
													
													
													<Himg3>faq_btn.png</Himg3>
													<Hlink3>NA_DepChq</Hlink3>
													<EndFlag>EndHere</EndFlag>
				
													<mba:forEach items="${cm.cache['accountids']}" var="AccDetails" varStatus="rowCount">
													<mba:if test="${ACCIDX eq rowCount.index}">
													<Content><mba:out value="${rowCount.index}"/></Content>	
													</mba:if>
													</mba:forEach>
													<Header>From </Header>
													<Style>FBDisplay_Act</Style>
													<Hint></Hint>
													<Style>Actext3</Style>
				
													<Header>IMPS Registered Accounts</Header>
													<Style>titleLeftDisplay_Expand12</Style>
													<DataPerRow>1</DataPerRow>
													<mba:forEach items="${cm.cache['accountids']}" var="account">								
													<AccountNo><mba:out value="${account.accountNickName}" entity="ACCOUNTID"/></AccountNo>
													<Style>titleLeftDisplay_Expands</Style>
													<URL>${account.accountNumber }</URL>
													</mba:forEach>	
													
												</Data>
											</account>
									</ComboList>
								</Combo1>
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
					<mba:forEach items="${cm.cache['accountids']}" var="AccDetails" varStatus="RowCount">
					<mba:if test="${ACCIDX eq RowCount.index + 1}">
					<Content><mba:out value="${AccDetails.accountBalance}"/></Content>	
					</mba:if>	
					<mba:if test="${ACCIDX eq 0}">
					<Content><mba:out value="${AccDetails.accountBalance}"/></Content>	
					</mba:if>						
					</mba:forEach>					
					<Style>FBret_disp22</Style>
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
												<Display>
													<Type>Display</Type>
													<Content>Beneficiary MMID</Content>
													<Style>FBDisplay_Act</Style>
												</Display>
											<MMID>
												<Type>Number</Type>
												<Value></Value>
												<Rqd>True</Rqd>
												<Size>7</Size>
												<PlaceHolder></PlaceHolder>
												<Style>Actext2</Style>
											</MMID>
									</ComboList>
								</Combo1>
				
								<LineBreak>
									<Type>LineBreak</Type>
								</LineBreak>
				
								<Combo1>
									<Type>Combo</Type>
									<Style>combo1Style_Act</Style>
									<ComboList>
											<Display>
													<Type>Display</Type>
													<Content>Beneficiary Mobile </Content>
													<Style>FBDisplay_Act</Style>
												</Display>
					
											<MobileNumber>
												<Type>Number</Type>
												<Value></Value>
												<Size>10</Size>
												<Rqd>True</Rqd>
												<PlaceHolder></PlaceHolder>
												<Style>Actext2</Style>
											</MobileNumber>
										</ComboList>
								</Combo1>
				
								<LineBreak>
									<Type>LineBreak</Type>
								</LineBreak>
								<Combo1>
									<Type>Combo</Type>
									<Style>combo1Style_Act</Style>
									<ComboList>
												<Display>
													<Type>Display</Type>
													<Content>Amount</Content>
													<Style>FBDisplay_Act</Style>
												</Display>
										
												<ENTRY_AMT>
													<Type>Number</Type>
													<PlaceHolder>0.00</PlaceHolder>
													<Rqd>True</Rqd>
													<Size>16</Size>
													<Style>Actext2</Style>
												</ENTRY_AMT>
								
												<Number>
													<Type>Display</Type>
													<Content>INR</Content>
													<Style>MMID_Actext5</Style>
												</Number>
											
									</ComboList>
								</Combo1>
				
								<LineBreak>
									<Type>LineBreak</Type>
								</LineBreak>
				
								<Combo1>
									<Type>Combo</Type>
									<Style>combo1Style_Act</Style>
									<ComboList>
												<Display>
													<Type>Display</Type>
													<Content>Date </Content>
													<Style>FBDisplay_Act</Style>
												</Display>
											
											<Date>
												<Type>Display</Type>
												<Content>${fn:getCurDate(cm)}</Content>
												<Style>MMID_Actext4</Style>
											</Date>
									</ComboList>
								</Combo1>
								<LineBreak>
									<Type>LineBreak</Type>
								</LineBreak>
								<Combo1>
									<Type>Combo</Type>
									<Style>combo1Style_Act</Style>
									<ComboList>
												<Display>
													<Type>Display</Type>
													<Content>Remarks </Content>
													<Style>FBDisplay_Act</Style>
												</Display>
											
												<Remarks>
													<Type>Text</Type>
													<Value></Value>
													<Size>25</Size>
													<PlaceHolder></PlaceHolder>
													<Style>Actext2</Style>
												</Remarks>
									</ComboList>
								</Combo1>
								<LineBreak>
									<Type>LineBreak</Type>
								</LineBreak>
				<ADD_IMPSBENEFICIARY>
		<Type>CheckBox</Type>
		<Options>
			<Option>
				<Content>Add to IMPS Beneficiary List</Content>
				<Value>Y</Value>
				<Checked>0</Checked>
			</Option>
		</Options>
	</ADD_IMPSBENEFICIARY>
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
									<Content>Nick Name </Content>
									<Style>FBDisplay_Act</Style>
								</Display>
							</xxxx>
						</List>
						<List>
							<xxxx>
								<NICK_NAME>
									<Type>Text</Type>
									<Value></Value>
									<PlaceHolder></PlaceHolder>
									<Style>MMID_Actext6</Style>
									<Size>25</Size>
								</NICK_NAME>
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
											<CancelRqMMIDFT>
												<Type>Button</Type>
												<DisplayType>Button</DisplayType>
												<Value>Cancel</Value>
												<Style>FBcancel_button</Style>
												<OnClick>Android_TransactionMenu</OnClick>
											</CancelRqMMIDFT>
									
											<ContiueRqMMIDFT>
												<Type>Button</Type>
												<DisplayType>Submit</DisplayType>
												<Value>Continue</Value>
												<Style>FB_myFBSubmit</Style>
											</ContiueRqMMIDFT>
									</ComboList>
				</ButtonCombo>
				<DivDataType>
					<Type>DIVEnd</Type>
					<Value>DivDataType</Value>
				</DivDataType>
			</Segment>
			
			<Segment>
				<Title>Beneficiary</Title>
				<Selected>0</Selected>

				<DivDataType>
					<Type>DIVStart</Type>
					<Style>fbSearchTransactiondiv2</Style>
					<Value>DivDataType</Value>
				</DivDataType>

<mba:choose>
			<mba:when test="${empty(ValueObject3)}">
			<Text>
				<Type>CenterDisplay</Type>
				<Content>No IMPS Beneficiaries registered</Content>
			</Text>
		</mba:when>

		<mba:otherwise>

				<Combo1>
									<Type>Combo</Type>
									<Style>combo1Style_Act</Style>
									<ComboList>
									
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
													
													
													<Himg3>faq_btn.png</Himg3>
													<Hlink3>NA_DepChq</Hlink3>
													<EndFlag>EndHere</EndFlag>
				
													<asd></asd>
													<Header>From </Header>
													<Style>FBDisplay_Act</Style>
													<Hint></Hint>
													<Style>Actext3</Style>
				
													<Header>IMPS Registered Accounts</Header>
													<Style>titleLeftDisplay_Expand12</Style>
													<DataPerRow>1</DataPerRow>
													<mba:forEach items="${cm.cache['accountids']}" var="account" varStatus="position">								
													<AccountNo><mba:out value="${account.accountNickName}" entity="ACCOUNTID"/></AccountNo>
													<Style>titleLeftDisplay_Expands</Style>
													<URL>${account.accountNumber }</URL>
													</mba:forEach>	
													
												</Data>
											</account>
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
									<Content>Nick Name</Content>
									<Style>Display_Act</Style>
								</Display>
							</xxxx>
						</List>
						<List>
							<BENF_NICKNAME>
								<Type>Options</Type>
								<TSize>100</TSize>
								<Style>FBOptionDisplay2</Style>
								<Options>
									<mba:forEach items="${ValueObject3}" var="impsBeneficiary" varStatus="position">
										<Option>
											 <Content><mba:out value="${impsBeneficiary.benNickName}" /></Content>
							<Value><mba:out value="${position.index}"/></Value>
										</Option>
									</mba:forEach>
								</Options>
							</BENF_NICKNAME>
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
												<Display>
													<Type>Display</Type>
													<Content>Amount</Content>
													<Style>FBDisplay_Act</Style>
												</Display>
										
												<ENTRY_AMT>
													<Type>Number</Type>
													<PlaceHolder>0.00</PlaceHolder>
													<Rqd>True</Rqd>
													<Size>16</Size>
													<Style>Actext2</Style>
												</ENTRY_AMT>
								
												<Number>
													<Type>Display</Type>
													<Content>INR</Content>
													<Style>MMID_Actext5</Style>
												</Number>
											
									</ComboList>
								</Combo1>
				
								<LineBreak>
									<Type>LineBreak</Type>
								</LineBreak>
				
								
								<Combo1>
									<Type>Combo</Type>
									<Style>combo1Style_Act</Style>
									<ComboList>
												<Display>
													<Type>Display</Type>
													<Content>Remarks </Content>
													<Style>FBDisplay_Act</Style>
												</Display>
											
												<Remarks>
													<Type>Text</Type>
													<Value></Value>
													<Size>25</Size>
													<PlaceHolder></PlaceHolder>
													<Style>MMID_Actext6</Style>
												</Remarks>
									</ComboList>
								</Combo1>
								<LineBreak>
									<Type>LineBreak</Type>
								</LineBreak>
				
								<ButtonCombo>
									<Type>Combo</Type>
									<Style>FBRetailComboStyle</Style>
									<ComboList>
											<CancelRqMMIDFT>
												<Type>Button</Type>
												<DisplayType>Button</DisplayType>
												<Value>Cancel</Value>
												<Style>FBcancel_button</Style>
												<OnClick>Android_TransactionMenu</OnClick>
											</CancelRqMMIDFT>
									
											<BtnIMPSBenfFT>
												<Type>Button</Type>
												<DisplayType>Submit</DisplayType>
												<Value>Continue</Value>
												<Style>FB_myFBSubmit</Style>
											</BtnIMPSBenfFT>
									</ComboList>
				</ButtonCombo>
				 </mba:otherwise>
      </mba:choose>
				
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