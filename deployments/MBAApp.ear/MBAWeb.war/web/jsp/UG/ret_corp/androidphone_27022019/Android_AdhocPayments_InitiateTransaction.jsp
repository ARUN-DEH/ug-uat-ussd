<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<Android_AdhocPayments_InitiateTransaction>

	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Header>Adhoc Bill Payment</Header>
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
			
			<!--<Himg3>faq_btn.png</Himg3>
			<Hlink3>NoPageLink</Hlink3>-->

			<Endflg>EndHere</Endflg>
			<Flg>Y</Flg>

		</Data>
<mba:set var="ACCIDX" value="${cm.cache['ACC_IDX']}"/>	
	<mba:if test="${empty ACCIDX }">
		<mba:set var="ACCIDX" value="0" />
	</mba:if>
	</HeaderCustom>


				<DivDataType>
					<Type>DIVStart</Type>
					<Style>fbSearchTransactiondiv2</Style>
					<Value>DivDataType</Value>
				</DivDataType>

				<Arrow>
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
						<EndFlag>EndHere</EndFlag>
						
						
						<mba:forEach items="${ValueObject1}" var="AccDetails" varStatus="rowCount">
						  <mba:if test="${ACCIDX eq rowCount.index}">  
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
				</Arrow>
				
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
									<Content>To</Content>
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
											<Number>
												<Type>Display</Type>
												<Content><mba:out name="ADHOC_BILLER" object="cache"/></Content>
												<Style>Display_Act</Style>
											</Number>
										</xxxx>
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
						</List>

					</ComboList>
				</Combo1>
				<LineBreak>
					<Type>LineBreak</Type>
				</LineBreak>
				
				<mba:forEach items="${ValueObject3}" var="billerFields" varStatus="rowCounter">
				<Combo1>
					<Type>Combo</Type>
					<Style>combo1Style_Act</Style>
					<ComboList>
						<List>
							<xxxx>
								<Display>
									<Type>Display</Type>
									<Content><mba:out value="${billerFields.key}"/></Content>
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
										
										   <Number>
										   <ConsumerCode${rowCounter.index}>
												<Type><mba:out value="${billerFields.value.tagType}"/></Type>
												<PlaceHolder></PlaceHolder>
												<Size><mba:out value="${billerFields.value.tagSize}"/></Size>
												<Style>Actext2</Style>
												<Rqd>True</Rqd>
											</ConsumerCode${rowCounter.index}>
											</Number>
											
										</xxxx>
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
						</List>

					</ComboList>
				</Combo1>

				<LineBreak>
					<Type>LineBreak</Type>
				</LineBreak>
				
				</mba:forEach>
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

							<Combo1>
								<Type>Combo</Type>
								<Style>Display_Act_Date</Style>
								<ComboList>
									<List>
										<xxxx>
											<Number>
											<ENTRY_AMT>
												<Type>Number</Type>
												<PlaceHolder>0.00</PlaceHolder>
												<Style>Actext2</Style>
												<Rqd>True</Rqd>
											</ENTRY_AMT>
											</Number>
										</xxxx>
									</List>
									<List>
										<xxxx>
											<End_DateImage>
												<Type>Display</Type>
												<Content>${ValueObject4}</Content>
												<Style>Display_Act</Style>
											</End_DateImage>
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
											<Start_DateImage>
											<TXN_DATE>
												<Type>Date</Type>
												<PlaceHolder></PlaceHolder>
												<ValidationEnabled>False</ValidationEnabled>
												<Style>Actext2</Style>
											</TXN_DATE>
											</Start_DateImage>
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
							<Text>
								<Type>Display</Type>
								<Content>Network Type</Content>
								<Style>Display_Act</Style>
							</Text>
						</List>
						<NETWORK_ID>
							<Type>Options</Type>
							<Style>FBOptionDisplay3</Style>
							<Options>
								<Option>
									<Content>Select</Content>
									<Value>Select</Value>
									<Selected></Selected>
								</Option>
								
								<mba:forEach items="${ValueObject5}" var="cocd" varStatus="position">
									<Option>
										<Content><mba:out value="${cocd.description}"/></Content>
		                                 <Value><mba:out value="${cocd.code}"/></Value>
		                                  <Selected><mba:if test="${position.index==0}">1</mba:if></Selected>
										</Option>
									</mba:forEach>
							</Options>
						</NETWORK_ID>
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
								<Cheques>
								<REMARKS>
									<Type>Text</Type>
									<Value></Value>
									<PlaceHolder></PlaceHolder>
									<Size>25</Size>
									<Style>Actext3</Style>
								</REMARKS>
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
							
							<CancelTransactionRq>
								<Type>Button</Type>
								<DisplayType>Button</DisplayType>
								<Value>Cancel</Value>
								<Style>FBcancel_button</Style>
								<OnClick>Android_PaymentMenu</OnClick>
							</CancelTransactionRq>
							
						</List>
						<List>
							
							<ConfirmTransactionRq>
								<Type>Button</Type>
								<DisplayType>Submit</DisplayType>
								<Value>Continue</Value>
								<Style>FB_myFBSubmit</Style>
							</ConfirmTransactionRq>								
							
						</List>
					</ComboList>
				</ButtonCombo>
				<DivDataType>
					<Type>DIVEnd</Type>
					<Value>DivDataType</Value>
				</DivDataType>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
	<UserType>
		<Type>HiddenDisplay</Type>
		<Content><mba:out name="USER_TYPE" object="cache" scope="session"/></Content>
		</UserType>
	<Back>
               <Type>Custom</Type>
				<DataTypeName>CustomBack</DataTypeName>
              <Data>
                        <BackRqd>Y</BackRqd>
              </Data>        
    </Back>
</Android_AdhocPayments_InitiateTransaction>
