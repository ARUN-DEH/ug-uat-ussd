<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="cfn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<CreditCardPaymentInitiation>

	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Credit Card Payment</Name>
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
<mba:favorite/>

			<mba:Help />

			<Endflg>EndHere</Endflg>
			<Flg>Y</Flg>

		</Data>
	</HeaderCustom>

<mba:set var="ACCIDX" value="${cm.cache['ACC_IDX']}"/>	
	<mba:if test="${empty ACC_IDX}">
	
		<mba:set var="ACCIDX" value="0" />
	</mba:if>
	
	<mba:if test="${empty ACC_IDX_TYPE }">
		<mba:set var="ACCIDX_From" value="0" />
		<mba:set var="ACCIDX_To" value="0" />
	</mba:if>

	<mba:if test="${empty TO_INDEX }">
		<%cm.put("TO_INDEX","1"); %>
		<%//system.out.println("TO_INDEX-->"+cm.get("TO_INDEX")); %>
	</mba:if>
	
	
	<mba:if test="${empty FROM_INDEX }">
		<%cm.put("FROM_INDEX","1"); %>
		<%//system.out.println("FROM_INDEX-->"+cm.get("TO_INDEX")); %>
	</mba:if>
	

	<mba:if test="${cfn:contains(ACC_IDX_TYPE, 'From')}">
		<mba:set var="ACCIDX_From" value="${cm.cache['ACC_IDX']}" />
		<%cm.put("FROM_INDEX",cm.get("ACC_IDX")); %>
		<mba:set var="ACCIDX_To" value="${cm.cache['TO_INDEX']}" />
	</mba:if>
	
	<mba:if test="${cfn:contains(ACC_IDX_TYPE, 'To')}">
	<mba:set var="ACCIDX_From" value="${cm.cache['FROM_INDEX']}" />
		<mba:set var="ACCIDX_To" value="${cm.cache['ACC_IDX']}" />
		<%cm.put("TO_INDEX",cm.get("ACC_IDX")); %>
	</mba:if>
	
		<%//system.out.println("TXN_MODE-->"+cm.get("TXN_MODE")); %>
	
		<mba:set var="TXN_MODE" value="${cm.cache['TXN_MODE']}"/>
		<mba:if test = "${empty TXN_MODE}">
			<%cm.put("TXN_MODE","Self"); %>
			<%//system.out.println("Setting TXN_MODE"); %>
			<mba:set var="TXN_MODE" value="Self" />
		</mba:if>
	
		
		<SegmentTag>
		<Type>SegmentControl</Type>
		<Style>FBretsegment</Style>
		<PageLevel>0</PageLevel>
		<Segments>
			<Segment>
				<Title>Single Transfer</Title>
				<%//system.out.println("TXN_MODE-->"+cm.get("TXN_MODE")); %>
				<mba:if test = "${TXN_MODE == 'Self'}">
				<%//system.out.println("Setting <Selected>1</Selected>"); %>
				<Selected>1</Selected>
				</mba:if>
				<mba:if test = "${TXN_MODE == 'Rec'}">
				<Selected>2</Selected>
				</mba:if>

				<DivDataType>
					<Type>DIVStart</Type>
					<Style>fbSearchTransactiondiv2</Style>
					<Value>DivDataType</Value>
				</DivDataType>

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
						<Txn_Mode>Self</Txn_Mode>
						<EndFlag>EndHere</EndFlag>
						
						
						<mba:forEach items="${ValueObject1}" var="AccDetails" varStatus="rowCount">
						  <mba:if test="${ACCIDX_From eq rowCount.index}">  
						<Content><mba:out value="${rowCount.index +1 }"/></Content>	
						  </mba:if>  
						</mba:forEach>
						<Header>From</Header>
						<Style>Display_Act</Style>
						<Hint></Hint>
						<Style>Actext3</Style>

						<Header>Select Account</Header>
						<Style>titleLeftDisplay_Expand12</Style>
						<DataPerRow>1</DataPerRow>

						<mba:forEach items="${ValueObject1}" var="accounts" varStatus="position">
				       	    <AccountNo><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></AccountNo>
							<Style>titleLeftDisplay_Expands</Style>
							<Value><mba:out value="${position.index}"/></Value>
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
					<mba:if test="${ACCIDX_From eq RowCount.index}">
					<Content><mba:out value="${AccDetails.accountBalance}"/></Content>	
					</mba:if>	
					<mba:if test="${ACCIDX_From eq null}">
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

				<mba:choose>
					<mba:when test="${empty(CREDIT_ACCOUNT)}">
						<List>
							<TRAN_CP_ENTITY_ID>
								<Type>Custom</Type>
								<DataTypeName>SimpleAccordian</DataTypeName>
								<Data>
									<Style1>FBHeadingLeft</Style1>
									<Style2>Dashboard</Style2>
									<Name>Card Details</Name>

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

									<asd>NA</asd>

								        <Title>To</Title>
									<Style>Display_Act</Style>
									<Hint></Hint>
									<Style>Actext3</Style>
									<Title>Select Card</Title>
									<Style>titleLeftDisplay_Expand12</Style>
									<DataPerRow>1</DataPerRow>
									<mba:forEach items="${ValueObject4}" var="creditCard" varStatus="position">
										<Content><mba:out value="${creditCard.cardNo}" entity="CREDITCARDNO" /></Content>
										<Style>titleLeftDisplay_Expands</Style>
										<Value>${position.index}</Value>
									</mba:forEach>
								</Data>
							</TRAN_CP_ENTITY_ID>
						</List>
					</mba:when>

					<mba:otherwise>
						<Combo2>
							<Type>Combo</Type>
							<Style>combo1Style_Act</Style>
							<ComboList>
								<List>
									<Text>
										<Type>Display</Type>
									        <Content>To</Content>
									        <Style>Display_Act</Style>
									</Text>
								</List>
								<List>
									<Text>
										<Type>Display</Type>
										<Content><mba:out value="${ValueObject4[CREDIT_ACCOUNT].cardNo}" entity="CREDITCARDNO" /></Content>
										<Style>Display_Act1</Style>
									</Text>
								</List>
							</ComboList>
						</Combo2>
					</mba:otherwise>
				</mba:choose>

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
									<Content>Amount</Content>
									<Style>Display_Act</Style>
								</Display>
							</xxxx>
						</List>
						<List>
							<xxxx>
								<ENTRY_AMT>
									<Type>Number</Type>
									<Value>${ValueObject5.totalAmountDue}</Value>
									<Rqd>True</Rqd>
									<Size>16</Size>
									<Style>Actext3</Style>
								</ENTRY_AMT>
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
								<Style>FBOptionDisplay3</Style>
								<Options>
									<mba:forEach items="${CRN}" var="cocd">
										<Option>
											<Content>${cocd.description}</Content>
											<Value>${cocd.code}</Value>
											<Selected><mba:if test="${cocd.code == PRPM_DATA['HOME_CUR_CODE']}">1</mba:if></Selected>
										</Option>
									</mba:forEach>
								</Options>
							</TXN_CRN>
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
									<Style>Actext3</Style>
								</TXN_DATE>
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
									<Style>Actext3_Last</Style>
									<Size>25</Size>
								</REMARKS>
							</xxxx>
						</List>
					</ComboList>
				</Combo1>

				<LineBreak>
					<Type>LineBreak</Type>
				</LineBreak>

				<UserType>
					<Type>HiddenDisplay</Type>
					<Content><mba:out name="USER_TYPE" object="cache" scope="session" /></Content>
				</UserType>

				<CORP_TXN_TYPE>
					<Type>HiddenDisplay</Type>
					<Content>CCSNGPMT</Content>
				</CORP_TXN_TYPE>

				<mba:choose>
					<mba:when test="${not empty(CREDIT_ACCOUNT)}">
						<TRAN_CP_ENTITY_ID>
							<Type>HiddenDisplay</Type>
							<Content>${CREDIT_ACCOUNT}</Content>
						</TRAN_CP_ENTITY_ID>
					</mba:when>
				</mba:choose>

				<ButtonCombo>
					<Type>Combo</Type>
					<Style>FBRetailComboStyle</Style>
					<ComboList>
						<List>
							<BtnCancel>
								<Type>Button</Type>
								<DisplayType>Button</DisplayType>
								<Value>Cancel</Value>
								<Style>FBcancel_button</Style>
								<mba:choose>
									<mba:when test="${empty(CREDIT_ACCOUNT)}">
										<OnClick>Android_TransactionMenu</OnClick>
									</mba:when>
									<mba:otherwise>
										<OnClick>Android_AccountHome</OnClick>
									</mba:otherwise>
								</mba:choose>
							</BtnCancel>
						</List>
						<List>
							<BtnSngContinue>
								<Type>Button</Type>
								<DisplayType>Submit</DisplayType>
								<Value>Continue</Value>
								<Style>FB_myFBSubmit</Style>
							</BtnSngContinue>
						</List>
					</ComboList>
				</ButtonCombo>
				<DivDataType>
					<Type>DIVEnd</Type>
					<Value>DivDataType</Value>
				</DivDataType>
			</Segment>

			<Segment>
				<Title>Recurring Transfer</Title>
				<mba:if test = "${TXN_MODE == 'Rec'}">
				<Selected>1</Selected>
				</mba:if>
				<mba:if test = "${TXN_MODE == 'Self'}">
				<Selected>2</Selected>
				</mba:if>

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
						
						<Himg3>faq_btn.png</Himg3>
						<Hlink3>NA_DepChq</Hlink3>
						<Txn_Mode>Rec</Txn_Mode>
						<EndFlag>EndHere</EndFlag>

						<mba:forEach items="${ValueObject1}" var="AccDetails" varStatus="rowCount">
						<mba:if test="${ACCIDX_From eq rowCount.index}">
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
                         <mba:forEach items="${ValueObject1}" var="accounts" varStatus="position">
				       	     <AccountNo><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></AccountNo>
							 <Style>titleLeftDisplay_Expands</Style>
							 <Value><mba:out value="${position.index}"/></Value>
						</mba:forEach>
					</Data>
				</INITOR_ID>
<LineBreak>
					<Type>LineBreak</Type>
				</LineBreak>


		<%-- <Combo1>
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
	</Combo1> --%>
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
	
	
				<LineBreak>
					<Type>LineBreak</Type>
				</LineBreak>

				<mba:choose>
					<mba:when test="${empty(CREDIT_ACCOUNT)}">
						<List>
							<TRAN_CP_ENTITY_ID>
								<Type>Custom</Type>
								<DataTypeName>SimpleAccordian</DataTypeName>
								<Data>
									<Style1>FBHeadingLeft</Style1>
									<Style2>Dashboard</Style2>
									<Name>Card Details</Name>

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

									<asd>NA</asd>

								        <Title>To</Title>
									<Style>Display_Act</Style>
									<Hint></Hint>
									<Style>Actext3</Style>
									<Title>Select Card</Title>
									<Style>titleLeftDisplay_Expand12</Style>
									<DataPerRow>1</DataPerRow>
									<mba:forEach items="${ValueObject4}" var="creditCard" varStatus="position">
										<Content><mba:out value="${creditCard.cardNo}" entity="CREDITCARDNO" /></Content>
										<Style>titleLeftDisplay_Expands</Style>
										<Value>${position.index}</Value>
									</mba:forEach>
								</Data>
							</TRAN_CP_ENTITY_ID>
						</List>
					</mba:when>

					<mba:otherwise>
						<Combo2>
							<Type>Combo</Type>
							<Style>combo1Style_Act</Style>
							<ComboList>
								<List>
									<Text>
										<Type>Display</Type>
									        <Content>To</Content>
										<Style>Display_Act</Style>
									</Text>
								</List>
								<List>
									<Text>
										<Type>Display</Type>
										<Content><mba:out value="${ValueObject4[CREDIT_ACCOUNT].cardNo}" entity="CREDITCARDNO" /></Content>
										<Style>Display_Act1</Style>
									</Text>
								</List>
							</ComboList>
						</Combo2>
					</mba:otherwise>
				</mba:choose>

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
									<Content>Amount</Content>
									<Style>Display_Act</Style>
								</Display>
							</xxxx>
						</List>
						<List>
							<xxxx>
								<ENTRY_AMT>
									<Type>Number</Type>
									<Value>${ValueObject5.totalAmountDue}</Value>
									<Rqd>True</Rqd>
									<Size>16</Size>
									<Style>Actext3</Style>
								</ENTRY_AMT>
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
								<Style>FBOptionDisplay3</Style>
								<Options>
									<mba:forEach items="${CRN}" var="cocd">
										<Option>
											<Content>${cocd.description}</Content>
											<Value>${cocd.code}</Value>
											<Selected><mba:if test="${cocd.code == PRPM_DATA['HOME_CUR_CODE']}">1</mba:if></Selected>
										</Option>
									</mba:forEach>
								</Options>
							</TXN_CRN>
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
								<Style>FBOptionDisplay3</Style>
								<Options>
									<mba:forEach items="${DDMF}" var="cocd" varStatus="position">
										<Option>
											<Content>${cocd.description}</Content>
											<Value>${cocd.code}</Value>
											<Selected><mba:if test="${position.index == '0'}">1</mba:if></Selected>
										</Option>
									</mba:forEach>
								</Options>
							</REC_FREQ>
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
									<Content>No. of Days</Content>
									<Style>Display_Act</Style>
								</Display>
							</xxxx>
						</List>

						<List>
							<FREQ_IN_DAYS>
								<Type>Number</Type>
								<Value></Value>
								<PlaceHolder>Enter if the Frequency is Every 'N' Days</PlaceHolder>
								<Style>Actext3</Style>
								<Size>5</Size>
							</FREQ_IN_DAYS>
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
									<PlaceHolder></PlaceHolder>
									<Style>Actext3</Style>
								</TXN_DATE>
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
									<Content>Installment</Content>
									<Style>Display_Act</Style>
								</Display>
							</xxxx>
						</List>
						<List>
							<TOT_NO_INST>
								<Type>Number</Type>
								<Value></Value>
								<Rqd>True</Rqd>
								<PlaceHolder></PlaceHolder>
								<Style>Actext3</Style>
								<Size>5</Size>
							</TOT_NO_INST>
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
							<HOLIDAY_CRITERIA>
								<Type>RadioButton</Type>
								<DisplayStyle>C</DisplayStyle>
								<Style>FBOptionDisplay3_radio</Style>
								<Options>
									<mba:forEach items="${HOL}" var="cocd" varStatus="position">
										<Option>
											<Content>${cocd.description}</Content>
											<Value>${cocd.code}</Value>
											<mba:choose>
												<mba:when test="${position.index eq '0'}">
													<Checked>1</Checked>
												</mba:when>
											</mba:choose>
										</Option>
									</mba:forEach>
								</Options>
							</HOLIDAY_CRITERIA>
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
									<PlaceHolder>Transaction Remarks</PlaceHolder>
									<Style>Actext3_Last</Style>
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

				<UserType>
					<Type>HiddenDisplay</Type>
					<Content><mba:out name="USER_TYPE" object="cache" scope="session" /></Content>
				</UserType>

				<CORP_TXN_TYPE>
					<Type>HiddenDisplay</Type>
					<Content>CCRECPMT</Content>
				</CORP_TXN_TYPE>

				<mba:choose>
					<mba:when test="${not empty(CREDIT_ACCOUNT)}">
						<TRAN_CP_ENTITY_ID>
							<Type>HiddenDisplay</Type>
							<Content>${CREDIT_ACCOUNT}</Content>
						</TRAN_CP_ENTITY_ID>
					</mba:when>
				</mba:choose>

				<ButtonCombo>
					<Type>Combo</Type>
					<Style>FBRetailComboStyle</Style>
					<ComboList>
						<List>
							<BtnCancel>
								<Type>Button</Type>
								<DisplayType>Button</DisplayType>
								<Value>Cancel</Value>
								<Style>FBcancel_button</Style>
								<mba:choose>
									<mba:when test="${empty(CREDIT_ACCOUNT)}">
										<OnClick>Android_TransactionMenu</OnClick>
									</mba:when>
									<mba:otherwise>
										<OnClick>Android_AccountHome</OnClick>
									</mba:otherwise>
								</mba:choose>
							</BtnCancel>
						</List>
						<List>
							<BtnRecContinue>
								<Type>Button</Type>
								<DisplayType>Submit</DisplayType>
								<Value>Continue</Value>
								<Style>FB_myFBSubmit</Style>
							</BtnRecContinue>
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

	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam />

	<Back>
		<Type>Custom</Type>
		<DataTypeName>CustomBack</DataTypeName>
		<Data><BackRqd>Y</BackRqd></Data>
	</Back>
</CreditCardPaymentInitiation>
