<%@ include file="CommonInclude.jsp" %>

<Android_AdhocTransfers_BeneficiaryBankDetails>

	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Adhoc Transfer</Name>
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
			<!--<Himg3>faq_btn.png</Himg3>
			<Hlink3>NoPageLink</Hlink3>-->
			<mba:Help/>
			<Endflg>EndHere</Endflg>
			<Flg>Y</Flg>

		</Data>
	</HeaderCustom>

<!--
	<Image1>
		<Type>Image</Type>
		<ImgSrc>step2_normal.png</ImgSrc>
		<AltText>Image</AltText>
		<DisplayStyle>IMG</DisplayStyle>
		<Style>ar_StepsStyles</Style>
	</Image1>
-->
	<Display>
		<Type>Display</Type>
		<Content>Beneficiary Bank Details</Content>
		<Style>FBJAmount</Style>
	</Display>
	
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
						<Content>Bank</Content>
						<Style>Display_Act</Style>
					</Display>
				</xxxx>
			</List>
				<BankName>
				<Type>Options</Type>
				<Style>FBOptionDisplay3</Style>
					<Options>
						<Option>
							<Content>Select</Content>
							<Value>Select</Value>
							<Selected></Selected>
						</Option>
						<mba:forEach items="${ValueObject10}" var="bankDetailsArray" varStatus="position"> <%-- Modified By Swagath for CR34 [Ticket ID: 656195] [Routing Number Text Box] --%> <!-- 1024 recon -->
							<Option>
								<Content><mba:out value="${bankDetailsArray}"/></Content> <!-- 1024 recon -->
                                 <Value><mba:out value="${bankDetailsArray}"/></Value> <!-- 1024 recon -->
                                 <Selected><mba:if test="${position.index==0}">1</mba:if></Selected>
								</Option>
							</mba:forEach>
					</Options>
				</BankName>
			</ComboList>
	</Combo1>
	
	<%-- Added By Swagath for CR34 [Ticket ID: 656195] [Routing Number Text Box] Starts --%>	<!-- 1024 recon start -->
	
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
						<Content>Routing Number</Content>
						<Style>Display_Act</Style>
					</Display>
				</xxxx>
			</List>
			<List>
				<xxxx>
					<Routing_Num>
						<Type>Text</Type>
						<Value></Value>
						<Placeholder></Placeholder>
						<Size>32</Size>
						<Rqd>True</Rqd>
						<Style>Actext2</Style>
					</Routing_Num>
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

<%-- Added By Swagath for CR34 [Ticket ID: 656195] [Routing Number Text Box] Ends --%>	 <!-- 1024 recon end -->
	
	
	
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
						<Option>
							<Content>Select</Content>
							<Value>Select</Value>
							<Selected></Selected>
						</Option>
					   <mba:forEach items="${ValueObject4}" var="cocd" varStatus="position">
						<Option>
                             <Content><mba:out value="${cocd.description}"/></Content>
                             <Value><mba:out value="${cocd.code}"/></Value>
                            <Selected><mba:if test="${cocd.defaultValue==true}">1</mba:if></Selected>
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

				<Start_DateImage>
				<TXN_DATE>
					<Type>Date</Type>
					<PlaceHolder></PlaceHolder>
					<ValidationEnabled>False</ValidationEnabled>
					<Style>Actext2</Style>
				</TXN_DATE>
				</Start_DateImage>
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
						<Style>Actext2_last</Style>
					</REMARKS>
					</Cheques>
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

	<CheckBox1>
	<ADD_BENEFICIARY>
		<Type>CheckBox</Type>
		<Title></Title>
		<Style>ar_FBRememberCheckBox_left</Style>
		<Options>
			<Option>
				<Content>Add to Beneficiary List</Content>
				<Value>Y</Value>
				<Checked>1</Checked>
			</Option>
		</Options>
	</ADD_BENEFICIARY>
	</CheckBox1>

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
					<Style>FBcancel_button</Style>
					<OnClick>Android_TransactionMenu</OnClick>
				</CancelRq>

			</List>
			<List>
				<AdhocTransfersPaymentConfirmationDetailsRq>
						<Type>Button</Type>
						<DisplayType>Submit</DisplayType>
						<Value>Continue</Value>
						<Style>FB_myFBSubmit</Style>
					</AdhocTransfersPaymentConfirmationDetailsRq>
			</List>
		</ComboList>
	</ButtonCombo>
	<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	</DivDataType>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
	<Back>
               <Type>Custom</Type>
				<DataTypeName>CustomBack</DataTypeName>
              <Data>
                        <BackRqd>Y</BackRqd>
              </Data>        
    </Back>
</Android_AdhocTransfers_BeneficiaryBankDetails>
