<%@ include file="CommonInclude.jsp" %>
<Android_Initiate_RDC_Transfer>

	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Remote Deposit</Name>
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
			<mba:Help/>
			<Endflg>EndHere</Endflg>
			<Flg>Y</Flg>

		</Data>
	</HeaderCustom>

	<SubMenuCombo>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<BtnDepositCheck>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Deposit Cheque</Value>
					<Style>segment_button</Style>
					<OnClick></OnClick>
				</BtnDepositCheck>
			</List>
			<List>
				<BtnViewDepositCheck>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>View Deposited Cheque</Value>
					<Style>segment_button</Style>
					<OnClick>ViewChequeList_RDC_Transfer</OnClick>
				</BtnViewDepositCheck>
			</List>
		</ComboList>
	</SubMenuCombo>
	
	<LineBreak>
		<Type>Line</Type>
		<Style>left_tab</Style>
	</LineBreak>
	
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<mba:choose>
	<mba:when test="${empty(ERROR_MESSAGE)}">
	
	<DisplayText>
		<Type>Display</Type>
		<Content>Deposit To</Content>
		<Style>horizantal_full</Style>
	</DisplayText>
	
	<CREDIT_ACCOUNT>
		<Type>Options</Type>
		<Style>horizantal_full</Style>
		<Options>
			<mba:forEach items="${ValueObject1}" var="accounts" varStatus="position">
				<Option>
					<Content><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/> - ${accounts.accountNickName}</Content>
					<Value>${position.index}</Value>
					<Selected><mba:if test="${position.index == '0'}">1</mba:if></Selected>
				</Option>
			</mba:forEach>
		</Options>
	</CREDIT_ACCOUNT>
	
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<Combo1>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Display>
					<Type>Display</Type>
					<Content>Currency</Content>
					<Style>rdc_currency_dropdown</Style>
				</Display>
			</List>
			<List>
				<Display>
					<Type>Display</Type>
					<Content>Amount</Content>
					<Style>horizantal_half</Style>
				</Display>
			</List>
		</ComboList>
	</Combo1>
	
	<Combo1>
		<Type>Combo</Type>
		<Style>rdc_currency_dropdown</Style>
		<ComboList>
			<List>
				<TXN_CRN>
					<Type>Options</Type>
					<TSize>100</TSize>
					<Style>FBOptionDisplay2</Style>
					<Options>
					<mba:forEach items="${CRN}" var="cocd" >
					<Option>
					<Content><mba:out value="${cocd.description}"/></Content>
					<Value><mba:out value="${cocd.code}"/></Value>
					<Selected><mba:if test="${cocd.code == PRPM_DATA['HOME_CUR_CODE']}">1</mba:if></Selected>
					</Option>
					</mba:forEach>
					</Options>
				</TXN_CRN>
			</List>
			<List>
				<xxxx>
					<ENTRY_AMT>
								<Type>Number</Type>
								<Value></Value>
								<Rqd>True</Rqd>
								<Size>16</Size>
								<PlaceHolder>0.0</PlaceHolder>
								<Style>horizantal_half</Style>
								</ENTRY_AMT>
				</xxxx>
			</List>
		</ComboList>
	</Combo1>
	
				<LineBreak>
					<Type>LineBreak</Type>
				</LineBreak>
				
				<Display>
									<Type>Display</Type>
									<Content>Capture Check Images</Content>
									<Style>horizantal_full</Style>
								</Display>
								
								<LineBreak>
					<Type>Line</Type>
				</LineBreak>
				<LineBreak>
					<Type>LineBreak</Type>
				</LineBreak>


	<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBRetailComboStyle_lowMargin_MDRC</Style>
		<ComboList>
			<TransferRq1>
				<Type>Button</Type>
				<DisplayType>Button</DisplayType>
				<Style>button_cheque_image</Style>
				<Value>Front of Cheque</Value>
				<OnClick>Android_TransactionMenu</OnClick>
			</TransferRq1>
			<TransferRq2>
				<Type>Button</Type>
				<Style>button_cheque_image</Style>
				<DisplayType>Button</DisplayType>
				<Value>Back of Cheque</Value>
				<OnClick>Android_RDC_Cheque_Capture</OnClick>
			</TransferRq2>
		</ComboList>
	</ButtonCombo>
			
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<Combo1>
		<Type>Combo</Type>
		<Style>FBRetailComboStyle_lowMargin_MDRC</Style>
			<ComboList>
			<List>
				<Front_Image>
					<Type>Image</Type>
					<ImgSrc></ImgSrc>
					<AltText>any description of the image</AltText>
					<DisplayStyle>IMG</DisplayStyle>
					<UMEEnabled>Fa</UMEEnabled>
					<EnableCache>True</EnableCache>						
					<Width>25</Width>
					<Height>25</Height> 
					<Style>cheque_image</Style>
					
				</Front_Image>
			</List>
			<List>
				<Back_Image>
					<Type>Image</Type>
					<ImgSrc></ImgSrc>
					<AltText>any description of the image</AltText>							
					<DisplayStyle>IMG</DisplayStyle>
					<UMEEnabled>True</UMEEnabled>
					<EnableCache>True</EnableCache>
					<Width>25</Width>
					<Height>25</Height> 
					<Style>cheque_image</Style>
				</Back_Image>
			</List>
			</ComboList>
	</Combo1>
	
	<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBRetailComboStyle</Style>
		<ComboList>
					<BtnCancel>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Cancel</Value>
					<Style>FBcancel_button</Style>
					<mba:choose>
						<mba:when test="${BUILD_TYPE eq 'OTP'}">
							<OnClick>UserHomeTabPage</OnClick>
						</mba:when>
            			<mba:otherwise>
            				<OnClick>UserHomeTabPagePWD</OnClick>
            			</mba:otherwise>
           	 		</mba:choose>
				</BtnCancel>
	
							<BtnContinue>
							<Type>Button</Type>
							<DisplayType>Submit</DisplayType>
							<Value>Continue</Value>
							<Style>FB_myFBSubmit</Style>
							</BtnContinue>
							</ComboList>
	</ButtonCombo>
				
				<DivDataType>
					<Type>DIVEnd</Type>
					<Value>DivDataType</Value>
				</DivDataType>
				</mba:when>
				<mba:otherwise>
				<Display>
									<Type>CenterDisplay</Type>
									<Content>${ERROR_MESSAGE}</Content>
								</Display>
				</mba:otherwise>
				</mba:choose>

	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	
	<mba:fpmtc property="IMG_URL" fileName="mBanking.properties"/>
	
	<mba:mbparam/>
	
		<Back>
			<Type>Custom</Type>
			<DataTypeName>CustomBack</DataTypeName>
			<Data>
				<BackRqd>Y</BackRqd>
			</Data>
	</Back>
</Android_Initiate_RDC_Transfer>