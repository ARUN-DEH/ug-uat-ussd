<%@ include file="CommonInclude.jsp" %>
<Android_ChequesMenu>
	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>

			<Header>Cheques</Header>
			<HeadIndicator>NotHead</HeadIndicator>
			<Dummy>Dummy</Dummy>
			<Dummy>Dummy</Dummy>
			<Dummy>Dummy</Dummy>
			<Dummy>Dummy</Dummy>
			<Dummy>Dummy</Dummy>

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

			<mba:Help />
			
			<Endflg>EndHere</Endflg>
			<Flg>N</Flg>
		</Data>
	</HeaderCustom>
	
	<mba:menuAccess menuid="RINPMT,CINPMT">
		<BtnStatusInquiry>
			<Type>Button</Type>
			<DisplayType>Button</DisplayType>
			<Value>Status Inquiry</Value>
			<Style>footertext2</Style>
			<OnClick>Android_Cheque_SearchCriteria&amp;menuId=CHQINQ</OnClick>
		</BtnStatusInquiry>
	</mba:menuAccess>

	<mba:menuAccess menuid="RSREQ,CSREQ">
		<BtnStopCheque>
			<Type>Button</Type>
			<DisplayType>Button</DisplayType>
			<Value>Stop Cheque</Value>
			<Style>footertext2</Style>
			<OnClick>Android_Stop_Cheques</OnClick>
		</BtnStopCheque>
	</mba:menuAccess>
	
	<mba:menuAccess menuid="RSREQ,CSREQ">
		<BtnChequeBookRequest>
			<Type>Button</Type>
			<DisplayType>Button</DisplayType>
			<Value>Cheque Book Request</Value>
			<Style>footertext2</Style>
			<OnClick>Android_NewChequeRequest&amp;menuId=CHBKRQ</OnClick>
		</BtnChequeBookRequest>
	</mba:menuAccess>

	<mba:menuAccess menuid="CMSDS">
		<BtnViewChequeImage>
			<Type>Button</Type>
			<DisplayType>Button</DisplayType>
			<Value>View Cheque Image</Value>
			<Style>footertext2</Style>
			<OnClick>ChequeImageInquiry</OnClick>
		</BtnViewChequeImage>
	</mba:menuAccess>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam />
	
	<Back>
		<Type>Custom</Type>
		<DataTypeName>CustomBack</DataTypeName>
		<Data>
			<BackRqd>Y</BackRqd>
			<ToastMessage>Back disabled</ToastMessage>
		</Data>
	</Back>

</Android_ChequesMenu>