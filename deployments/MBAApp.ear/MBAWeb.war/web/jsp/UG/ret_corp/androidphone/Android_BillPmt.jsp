<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<Android_BillPmt>

	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Header>Bill Payments</Header>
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


			<Icon5>preferences_normal.png</Icon5>
			<Link5>NoPageLink</Link5>

			<Himg1>More_icon.png</Himg1>
			<Hlink1>NoPageLink</Hlink1>


			<!--<Himg3>faq_btn.png</Himg3>
			<Hlink3>NoPageLink</Hlink3>-->
			<mba:favorite/>
			<mba:Help/>

			<Endflg>EndHere</Endflg>
			<Flg>Y</Flg>

		</Data>
	</HeaderCustom>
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
	

	<mba:if test="${ACC_IDX_TYPE == 'From'}">
		<mba:set var="ACCIDX_From" value="${cm.cache['ACC_IDX']}" />
		<%cm.put("FROM_INDEX",cm.get("ACC_IDX")); %>
		<mba:set var="ACCIDX_To" value="${cm.cache['TO_INDEX']}" />
	</mba:if>
	
	<mba:if test="${ACC_IDX_TYPE == 'To'}">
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
				</DEBIT_ACCOUNT>
				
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

						<asd>NA</asd>
				        <Header>To </Header>
						<Style>Display_Act</Style>
						<Hint></Hint>
						<Style>Actext3</Style>

						<Header>Select Biller</Header>
						<Style>titleLeftDisplay_Expand12</Style>
						<DataPerRow>1</DataPerRow>

						<mba:forEach items="${ValueObject2}" var="biller" varStatus="position">
							<AccountNo>
								<mba:out value="${biller.billerNickName}" />
							</AccountNo>
							<Style>titleLeftDisplay_Expands</Style>
							<!--  <Value><mba:out value="${position.index}"/></Value>--> <!-- 1024 recon -->
							<Value>${biller.index}</Value>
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
									<Content>Amount</Content>
									<Style>Display_Act</Style>
								</Display>
							</xxxx>
						</List>

						<List>
							<xxxx>
								<ENTRY_AMT>
									<Type>Number</Type>
									<Value></Value>
									<Size>16</Size>
									<Rqd>True</Rqd>
									<Style>Actext2</Style>
									<PlaceHolder>0.00</PlaceHolder>

								</ENTRY_AMT>
							</xxxx>
						</List>

						<List>
							<xxxx>
								<End_DateImage>

									<Type>Display</Type>
									<PlaceHolder></PlaceHolder>
									<Size></Size>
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
									<Content>Currency</Content>
									<Style>Display_Act</Style>
								</Display>
							</xxxx>
						</List>
						<List>
							<TXN_CRN>
								<Type>Options</Type>													
								<Style>FBOptionDisplay2</Style>
								<Options>									
									<mba:forEach items="${ValueObject3}" var="cocd">
										<Option>
											<Content>
												<mba:out value="${cocd.description}" />
											</Content>
											<Value><mba:out value="${cocd.code}" /></Value>
										</Option>
									</mba:forEach>
								</Options>
							</TXN_CRN>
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
									<Style>Actext2</Style>									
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
									<PlaceHolder></PlaceHolder>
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

				<ButtonCombo>
					<Type>Combo</Type>
					<Style>FBRetailComboStyle</Style>
					<ComboList>


						<List>
							<TransferRq>
								<Type>Button</Type>
								<DisplayType>Button</DisplayType>
								<Value>Cancel</Value>
								<Style>FBcancel_button</Style>
								<OnClick>Android_PaymentMenu</OnClick>
							</TransferRq>
						</List>

						<List>
							<SinglePmtRq>
								<Type>Button</Type>
								<DisplayType>Submit</DisplayType>
								<Value>Confirm</Value>
								<Style>FB_myFBSubmit</Style>
							</SinglePmtRq>
						</List>

					</ComboList>
				</ButtonCombo>
				<DivDataType>
					<Type>DIVEnd</Type>
					<Value>DivDataType</Value>
				</DivDataType>
				<CORP_TXN_TYPE>
				<Type>HiddenDisplay</Type>
				<Content>SCHOPAY</Content>
				</CORP_TXN_TYPE>
			</Segment> 

		 	  <Segment>
				<Title>Recurring Transfer</Title>
				<mba:if test = "${TXN_MODE == 'Rec'}">
				<Selected>1</Selected>
				</mba:if>
				<mba:if test = "${TXN_MODE == 'Self'}">
				<Selected>2</Selected>
				</mba:if>
				
				<DivDataType>
					<Type>DIVStart</Type>
					<Style>fbSearchTransactiondiv2</Style>
					<Value>DivDataType</Value>
				</DivDataType>
				
				<%-- <DEBIT_ACCOUNT>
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

						<mba:forEach items="${ValueObject1}" var="AccDetails" varStatus="rowCount">
						<mba:if test="${ACCIDX eq rowCount.index}">
						<Content><mba:out value="${rowCount.index}"/></Content>	
						</mba:if>
						</mba:forEach>
						<Header>From </Header>
						<Style>Display_Act</Style>
						<Hint></Hint>
						<Style>Actext3</Style>

						<Title>Select Account</Title>
						<Style>titleLeftDisplay_Expand12</Style>
						<DataPerRow>1</DataPerRow>

						<mba:forEach items="${ValueObject1}" var="accounts" varStatus="position">
							<AccountNo>
								<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>
							</AccountNo>
							<Style>titleLeftDisplay_Expands</Style>
						<!-- 	<Value><mba:out value="${position.index}"/></Value> -->
							<Value><mba:out value="${accounts.accountNumber}" />|<mba:out value="${accounts.accountType}" />|<mba:out value="${accounts.bankCode}" />|<mba:out value="${accounts.branchCode}" />|<mba:out value="${accounts.currencyCode}" />|<mba:out value="${accounts.accountNickName}" /></Value>
						</mba:forEach>
					</Data>
				</DEBIT_ACCOUNT> --%>
				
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
				</DEBIT_ACCOUNT>
				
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

						<asd>NA</asd>
						<Header>To </Header>
						<Style>Display_Act</Style>
						<Hint></Hint>
						<Style>Actext3</Style>

						<Header>Select Biller</Header>
						<Style>titleLeftDisplay_Expand12</Style>
						<DataPerRow>1</DataPerRow>

						<mba:forEach items="${ValueObject2}" var="biller" varStatus="position">
							<AccountNo>
								<mba:out value="${biller.billerNickName}" />
							</AccountNo>
							<Style>titleLeftDisplay_Expands</Style>
							<!--  <Value><mba:out value="${position.index}"/></Value> --> <!-- 1024 recon -->
							<Value>${biller.index}</Value>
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
									<Content>Amount</Content>
									<Style>Display_Act</Style>
								</Display>
							</xxxx>
						</List>

						<List>
							<xxxx>
								<ENTRY_AMT>
									<Type>Number</Type>
									<Value></Value>
									<Size>16</Size>
									<Rqd>True</Rqd>
									<Style>Actext2</Style>
									<PlaceHolder>0.00</PlaceHolder>

								</ENTRY_AMT>
							</xxxx>
						</List>

						<List>
							<xxxx>
								<End_DateImage>

									<Type>Display</Type>
									<PlaceHolder></PlaceHolder>
									<Size></Size>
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
									<Content>Currency</Content>
									<Style>Display_Act</Style>
								</Display>
							</xxxx>
						</List>
						<List>
							<TXN_CRN>
								<Type>Options</Type>								
								<Style>FBOptionDisplay2</Style>
								<Options>
									
									<mba:forEach items="${ValueObject3}" var="cocd">
										<Option>
											<Content>
												<mba:out value="${cocd.description}" />
											</Content>
											<Value><mba:out value="${cocd.code}" /></Value>
										</Option>
									</mba:forEach>
								</Options>
							</TXN_CRN>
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
									<Content>Frequency</Content>
									<Style>Display_Act</Style>
								</Display>
							</xxxx>
						</List>

						<List>
							<REC_FREQ>
								<Type>Options</Type>								
								<Style>FBOptionDisplay3</Style>
								<Options>
									
									<mba:forEach items="${ValueObject5}" var="cocd">
										<Option>
											<Content>
												<mba:out value="${cocd.description}" />
											</Content>
											<Value><mba:out value="${cocd.code}" /></Value>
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
							<xxxx>
								<REC_NDAYS>
									<Type>Number</Type>
									<Value></Value>
									<Size>5</Size>
									<PlaceHolder>Enter if the Frequency is Every 'N' Days</PlaceHolder>
									<Style>Actext2</Style>

								</REC_NDAYS>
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
									<Style>Actext2</Style>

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
									<Content>Holiday</Content>
									<Style>Display_Act</Style>
								</Display>
							</xxxx>
						</List>
						<List>
							<HOL_CRIT>
							<Type>RadioButton</Type>
							<DisplayStyle>C</DisplayStyle>
							 	<Rqd></Rqd>
							<Style>FBOptionDisplay3_radio</Style>
							<Options>
								<mba:set var="firstIndex" value="0"></mba:set>
								<mba:forEach items="${ValueObject4}" var="cocd" varStatus="position" >
							<Option>
								<Content><mba:out value="${cocd.description}"/></Content>
								<Value><mba:out value="${cocd.code}"/></Value>
								<mba:choose>
								<mba:when test="${position.index eq firstIndex}">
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
									<Content>Installments</Content>
									<Style>Display_Act</Style>
								</Display>
							</xxxx>
						</List>
						<List>
							<xxxx>
								<REC_INSTLMNT>
									<Type>Number</Type>
									<Value></Value>
									<Size>5</Size>
									<Rqd>True</Rqd>
									<PlaceHolder></PlaceHolder>
									<Style>Actext3</Style>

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
									<PlaceHolder></PlaceHolder>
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
							<TransferRq>
								<Type>Button</Type>
								<DisplayType>Button</DisplayType>
								<Value>Cancel</Value>
								<Style>FBcancel_button</Style>
								<OnClick>Android_PaymentMenu</OnClick>
							</TransferRq>
						</List>

						<List>
							<RecurringPmtRq>
								<Type>Button</Type>
								<DisplayType>Submit</DisplayType>
								<Value>Confirm</Value>
								<Style>FB_myFBSubmit</Style>
							</RecurringPmtRq>
						</List>

					</ComboList>
				</ButtonCombo>
				<DivDataType>
					<Type>DIVEnd</Type>
					<Value>DivDataType</Value>
				</DivDataType>
				<CORP_TXN_TYPE>
					<Type>HiddenDisplay</Type>
					<Content>SCHRPAY</Content>
				</CORP_TXN_TYPE>
			</Segment>

		</Segments>
	</SegmentTag>
<UserType>
		<Type>HiddenDisplay</Type>
		<Content><mba:out name="USER_TYPE" object="cache" scope="session"/></Content>
		</UserType>

	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>
	<Back>
               <Type>Custom</Type>
				<DataTypeName>CustomBack</DataTypeName>
              <Data>
                        <BackRqd>Y</BackRqd>
              </Data>        
    </Back>
</Android_BillPmt>