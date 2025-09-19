<%@ include file="CommonInclude.jsp" %>
<Android_Demat_BillEnquiryDetailsRq>

	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Bill Enquiry Details</Name>
			<HeadIndicator>Transaction status</HeadIndicator>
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
	</HeaderCustom>

	
  <mba:forEach items="${BILL_DETAILS}" var="billDetails">
  <DivDataType>
		<Type>DIVStart</Type>
		<Style>FBTransactionDiv</Style>
		<Value>DivDataType</Value>
	</DivDataType>
	<Combo2>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Bill No</Content>
					<Style>FBret_disp1</Style>
				</Text>
			</List>
			<List>
				<scripname>
					<Type>Display</Type>
					<Content><mba:out value="${billDetails.billNo}"/></Content>
					<Style>FBret_disp2</Style>
				</scripname>
			</List>
		</ComboList>
	</Combo2>


	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>

	<Combo3>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Bill Date</Content>
					<Style>FBret_disp1</Style>
				</Text>
			</List>
			<List>
				<quantity>
					<Type>Display</Type>
					<Content><mba:out value="${billDetails.billDate}"/></Content>
					<Style>FBret_disp2</Style>
				</quantity>
			</List>
		</ComboList>
	</Combo3>

	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>

	<Combo4>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>From Date</Content>
					<Style>FBret_disp1</Style>
				</Text>
			</List>
			<List>
				<insDate>
					<Type>Display</Type>
					<Content><mba:out value="${billDetails.fromDate}"/></Content>
					<Style>FBret_disp2</Style>
				</insDate>
			</List>
		</ComboList>
	</Combo4>

	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>

	<Combo5>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>To Date</Content>
					<Style>FBret_disp1</Style>
				</Text>
			</List>
			<List>
				<status>
					<Type>Display</Type>
					<Content><mba:out value="${billDetails.toDate}"/></Content>
					<Style>FBret_disp2</Style>
				</status>
			</List>
		</ComboList>
	</Combo5>
	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>

	<Combo5>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Amount(INR)</Content>
					<Style>FBret_disp1</Style>
				</Text>
			</List>
			<List>
				<instype>
					<Type>Display</Type>
					<Content><mba:out value="${billDetails.amount}"/></Content>
					<Style>FBret_disp2</Style>
				</instype>
			</List>
		</ComboList>
	</Combo5>
	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
			<DivDataType>
				<Type>DIVEnd</Type>
				<Value>DivDataType</Value>
			</DivDataType>
</mba:forEach>	
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBRetailComboStyle</Style>
		<ComboList>
			<List>
				<ButtonOK>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>OK</Value>
					<Style>FBGobuttonAcc_blue</Style>
					<OnClick>Android_AccountHome</OnClick>
				</ButtonOK>
			</List>
		</ComboList>
	</ButtonCombo>
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam />
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
		
			<Back>
							<Type>Custom</Type>
							<DataTypeName>CustomBack</DataTypeName>
							<Data>
								<BackRqd>Y</BackRqd>
							</Data>
			</Back>
</Android_Demat_BillEnquiryDetailsRq>
