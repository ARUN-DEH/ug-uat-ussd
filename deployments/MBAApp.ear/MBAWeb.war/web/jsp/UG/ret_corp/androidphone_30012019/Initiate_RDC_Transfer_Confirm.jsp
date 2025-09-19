<%@ include file="CommonInclude.jsp" %>
<Initiate_RDC_Transfer_Confirm>
	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>

			<Name>Deposit Cheque</Name>
			<HeadIndicator>NotHead</HeadIndicator>
			<Head_Image>xxx xxx 7590 INR</Head_Image>
			<Head_Content1>Steve</Head_Content1>
			<Head_Content2>27th June 2012 |15:45:54</Head_Content2>
			<Head_Content3>xxx xxx 7590 INR</Head_Content3>
			<dummy>dummy</dummy>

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
					<OnClick>Android_Initiate_RDC_Transfer&amp;menuId=SLFT</OnClick>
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

	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	
	<DivDataType>
		<Type>DIVStart</Type>		
		<Style>akhil_fbSearchTransactiondiv1</Style>
		<Value>DivDataType</Value>
	</DivDataType>
	
	<Text>
		<Type>Display</Type>
		<Content>Confirmation</Content>
		<Style>horizantal_full</Style>
	</Text>
	
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	
	<Text>
		<Type>Display</Type>
		<Content>Deposit To</Content>
		<Style>FBret_disp11</Style>
	</Text>

	<Text>
		<Type>Display</Type>
			<Content><mba:out value="${ValueObject1[CREDIT_ACCOUNT].accountNumber}" entity="ACCOUNTID" /> - ${ValueObject1[CREDIT_ACCOUNT].accountNickName}</Content>
		<Style>FBret_disp11</Style>
	</Text>
	
	<Line>
		<Type>Line</Type>
	</Line>

	<Text>
		<Type>Display</Type>
		<Content>Amount</Content>
		<Style>FBret_disp11</Style>
	</Text>
	
	<Text>
		<Type>Display</Type>
		<Content>${TXN_CRN} ${ENTRY_AMT}</Content>
		<Style>FBret_disp11</Style>
	</Text>

	<Line>
		<Type>Line</Type>
	</Line>
	
	<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	</DivDataType>

	<mba:authorization />
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>

	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>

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
						<mba:when test="${BUILD_TYPE eq 'OTP'}">
							<OnClick>UserHomeTabPage</OnClick>
						</mba:when>
            			<mba:otherwise>
            				<OnClick>UserHomeTabPagePWD</OnClick>
            			</mba:otherwise>
           	 		</mba:choose>
				</BtnCancel>
			</List>
			<List>
                 <BtnSubmit>
							<Type>Button</Type>
							<DisplayType>Submit</DisplayType>
							<Value>Submit</Value>
							<Style>FB_myFBSubmit</Style>
				</BtnSubmit>
				
			</List>
		</ComboList>
	</ButtonCombo>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam />
	
	<Back>
		<Type>Custom</Type>
		<DataTypeName>CustomBack</DataTypeName>
		<Data>
			<BackRqd>Y</BackRqd>
		</Data>
	</Back>
</Initiate_RDC_Transfer_Confirm>