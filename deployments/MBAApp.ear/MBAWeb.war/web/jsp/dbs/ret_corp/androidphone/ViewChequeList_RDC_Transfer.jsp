<%@ include file="CommonInclude.jsp" %>
<ViewChequeList_RDC_Transfer>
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
					<Value>Deposit Cheque</Value>
					<Style>segment_button</Style>
					<Target Action="Back"></Target>
				</BtnDepositCheck>
			</List>
			<List>
				<BtnViewDepositCheck>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>View Deposited Cheque</Value>
					<Style>segment_button</Style>
					<OnClick></OnClick>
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

	<Combo>
		<Type>Combo</Type>
		<Style>Jan_TableHead</Style>
		<ComboList>
			<List>
				<Price>
					<Type>Display</Type>
					<Content>Date</Content>
					<Style>HeadColumn11_new</Style>
				</Price>
			</List>
			<List>
				<Price>
					<Type>Display</Type>
					<Content>Reference No.</Content>
					<Style>HeadColumn11_new</Style>
				</Price>
			</List>
			<List>
				<Price>
					<Type>Display</Type>
					<Content>Amount</Content>
					<Style>HeadColumn11_new</Style>
				</Price>
			</List>
			<List>
				<Price>
					<Type>Display</Type>
					<Content>Status</Content>
					<Style>HeadColumn11_new</Style>
				</Price>
			</List>
		</ComboList>
	</Combo>

	<mba:forEach items="${RDC_CHEQUE_DETAILS}" var="tranCheques" varStatus="position">

		<Combo>
			<Type>Combo</Type>
			<Style>FBMail_RowStyle</Style>
			<ComboList>
				<List>
					<Price>
						<Type>HyperlinkDisplay</Type>
						<Content><mba:out value="${tranCheques.submitDate}" /></Content>
						<Style>Column11</Style>
						<URL>RDC_Check_Details&amp;DEPOSITED_CHQ_INDEX=${position.index}</URL>
					</Price>
				</List>
				<List>
					<Price>
						<Type>HyperlinkDisplay</Type>
						<Content><mba:out value="${tranCheques.transactionId}" /></Content>
						<Style>Column11</Style>
						<URL>RDC_Check_Details&amp;DEPOSITED_CHQ_INDEX=${position.index}</URL>
					</Price>
				</List>
				<List>
					<Price>
						<Type>HyperlinkDisplay</Type>
						<Content><mba:out value="${tranCheques.userEnteredAmount}" /></Content>
						<Style>Column11</Style>
						<URL>RDC_Check_Details&amp;DEPOSITED_CHQ_INDEX=${position.index}</URL>
					</Price>
				</List>
				<List>
					<Price>
						<Type>HyperlinkDisplay</Type>
						<Content><mba:out value="${tranCheques.transactionStatus}" /></Content>
						<Style>Column11</Style>
						<URL>RDC_Check_Details&amp;DEPOSITED_CHQ_INDEX=${position.index}</URL>
					</Price>
				</List>
				<List>
					<Image1>
						<Type>Image</Type>
						<ImgSrc>naarrowdown.png</ImgSrc>
						<AltText>Image</AltText>
						<DisplayStyle>IMG</DisplayStyle>
					</Image1>
				</List>
			</ComboList>
		</Combo>

	</mba:forEach>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam />
	
	<Back>
		<Type>Custom</Type>
		<DataTypeName>CustomBack</DataTypeName>
		<Data>
			<BackRqd>Y</BackRqd>
		</Data>
	</Back>
	
</ViewChequeList_RDC_Transfer>