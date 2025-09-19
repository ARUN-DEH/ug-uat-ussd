<%@ include file="CommonInclude.jsp" %>
<ViewRDChequeDetails>

	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>View Deposit Cheque</Name>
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

			<mba:favorite />
			<mba:Help />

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
					<Value>Deposit Check</Value>
					<Style>segment_button</Style>
					<OnClick>Android_Initiate_RDC_Transfer&amp;menuId=SLFT</OnClick>
				</BtnDepositCheck>
			</List>
			<List>
				<BtnViewDepositCheck>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>View Deposited Check</Value>
					<Style>segment_button</Style>
					<OnClick>ViewChequeList_RDC_Transfer</OnClick>
				</BtnViewDepositCheck>
			</List>
		</ComboList>
	</SubMenuCombo>
	
	<LineBreak>
		<Type>Line</Type>
		<Style>right_tab</Style>
	</LineBreak>
	
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<DivDataType>
		<Type>DIVStart</Type>		
		<Style>akhil_fbSearchTransactiondiv1</Style>
		<Value>DivDataType</Value>
	</DivDataType>

	<Text>
		<Type>Display</Type>
		<Content>Reference No.</Content>
		<Style>FBret_disp11</Style>
	</Text>

	<Text>
		<Type>Display</Type>
		<Content>${SELECTED_CHEQUE.transactionId}</Content>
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
		<Content>${SELECTED_CHEQUE.userEnteredAmount}</Content>
		<Style>FBret_disp11</Style>
	</Text>

	<Line>
		<Type>Line</Type>
	</Line>

	<Text>
		<Type>Display</Type>
		<Content>Deposited On</Content>
		<Style>FBret_disp11</Style>
	</Text>

	<Text>
		<Type>Display</Type>
		<Content>${SELECTED_CHEQUE.submitDate} ${SELECTED_CHEQUE.submitTime}</Content>
		<Style>FBret_disp11</Style>
	</Text>

	<Line>
		<Type>Line</Type>
	</Line>
	
	<Text>
		<Type>Display</Type>
		<Content>Deposited To</Content>
		<Style>FBret_disp11</Style>
	</Text>

	<Text>
		<Type>Display</Type>
		<Content>${SELECTED_CHEQUE.userAccountNumber}</Content>
		<Style>FBret_disp11</Style>
	</Text>

	<Line>
		<Type>Line</Type>
	</Line>

	<Text>
		<Type>Display</Type>
		<Content>Status</Content>
		<Style>FBret_disp11</Style>
	</Text>

	<Text>
		<Type>Display</Type>
		<Content>${SELECTED_CHEQUE.transactionStatus}</Content>
		<Style>FBret_disp11</Style>
	</Text>

	<Line>
		<Type>Line</Type>
	</Line>
	
	<Line>
		<Type>LineBreak</Type>
	</Line>
	
	<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	</DivDataType>

	<Text>
		<Type>Display</Type>
		<Content>View Cheque Images</Content>
		<Style>FBret_disp11</Style>
	</Text>
	
	<Combo1>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Front Face</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Back Face</Content>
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
				<Image1>
					<Type>ImageLink</Type>
					<ImgSrc>${IMG_URL};jsessionid=${SESSION_KEY}?CMS_DOC_NAME=${CHQ_FRONT_IMG}</ImgSrc>
					<AltText></AltText>
					<OnClick>ChequeImage</OnClick>
					<DisplayStyle>IMG</DisplayStyle>
					<UMEEnabled>True</UMEEnabled>
					<EnableCache>True</EnableCache>
					<ScaleFactor>.2</ScaleFactor>
					<Style>clsStyle</Style>
					<BlockStyle>clsBlockStyle</BlockStyle>
				</Image1>
			</List>
			<List>
				<Image1>
					<Type>ImageLink</Type>
					<ImgSrc>${IMG_URL};jsessionid=${SESSION_KEY}?CMS_DOC_NAME=${CHQ_BACK_IMG}</ImgSrc>
					<AltText></AltText>
					<OnClick>ChequeImage</OnClick>
					<DisplayStyle>IMG</DisplayStyle>
					<UMEEnabled>True</UMEEnabled>
					<EnableCache>True</EnableCache>
					<ScaleFactor>.2</ScaleFactor>
					<Style>clsStyle</Style>
					<BlockStyle>clsBlockStyle</BlockStyle>
				</Image1>
			</List>
		</ComboList>
	</Combo1>

	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam />
	
	<Back>
		<Type>Custom</Type>
		<DataTypeName>CustomBack</DataTypeName>
		<Data>
			<BackRqd>Y</BackRqd>
		</Data>
	</Back>
</ViewRDChequeDetails>