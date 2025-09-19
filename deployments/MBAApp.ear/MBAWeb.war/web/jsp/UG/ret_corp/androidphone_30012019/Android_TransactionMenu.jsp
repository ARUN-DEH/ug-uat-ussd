<%@ include file="CommonInclude.jsp" %>
<Android_TransactionMenu>
	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			
			<Header>Transfers</Header>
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
			
			<!--<Himg3>faq_btn.png</Himg3>
			<Hlink3>NoPageLink</Hlink3>-->
			
			<mba:Help/>
			<Endflg>EndHere</Endflg>
            <Flg>N</Flg>
		</Data>
	</HeaderCustom>	
	
    <mba:menuAccess menuid="RINFT,CINFT">

    <TransferRq>

<Type>Custom</Type>

<DataTypeName>Expand</DataTypeName>

<Data>

<Header>Account Transfer</Header>

<Style>titleLeftDisplay_Expand12</Style>

<DatePerRow>1</DatePerRow>


<Header>Self</Header>

<Style>titleLeftDisplay_Expands</Style>


<URL>Android_InitiateSelfFundsTransfer&amp;menuId=SLFT</URL>


<Header>Beneficiary</Header>

<Style>titleLeftDisplay_Expands</Style>


<URL>Android_InitiateBeneficiaryTransfer&amp;menuId=TPFT</URL>
<Header>Credit Cards</Header>

<Style>titleLeftDisplay_Expands</Style>


<URL>CreditCardPaymentInitiation&amp;menuId=CCPY</URL>

</Data>
	</TransferRq>
	  </mba:menuAccess>
	
	<mba:menuAccess menuid="RINPMT,CINPMT">
	<AdhocTransferRq>
		<Type>Button</Type>
		<DisplayType>Button</DisplayType>
		<Value>Adhoc Transfer</Value>
		<Style>footertext2</Style>
		<OnClick>Android_AdhocTransfers_BeneficiaryDetails&amp;menuId=ADPAY</OnClick>
	</AdhocTransferRq>
	 </mba:menuAccess>

      <mba:menuAccess menuid="RVSTXN,CVSTXN,RVRTXN,CVRTXN,RVCTXN,CVCTXN,RVITXN,CVITXN">
	<TransferRq>
	<Type>Custom</Type>
	<DataTypeName>Expand</DataTypeName>
	<Data>
		<Title>View Transfer Details</Title>
		<Style>titleLeftDisplay_Expand12</Style>
		<DatePerRow>1</DatePerRow>


				<Header>To Self (Scheduled)</Header>
				<Style>titleLeftDisplay_Expands</Style>
				<URL>Android_ViewSelfTransfer&amp;menuId=VSCHFT</URL>
				
				<Header>To Other (Scheduled)</Header>
				<Style>titleLeftDisplay_Expands</Style>
				<URL>Android_ViewOtherTransfer&amp;menuId=VOSCFT</URL>
				<Header>To Credit Card (Scheduled)</Header>
				<Style>titleLeftDisplay_Expands</Style>
				<URL>ViewCreditCardTransfer&amp;menuId=VCCFT</URL>

		<Header>Incomplete/Complete</Header>
		<Style>titleLeftDisplay_Expands</Style>
		<URL>Android_IncompleteCompleteTxnCriteria&amp;menuId=VTXCRT</URL>
	</Data>
	</TransferRq>
	</mba:menuAccess>

	
	
	<mba:menuAccess menuid="BASIC">
		<MMIDLink>
			<Type>Button</Type>
			<DisplayType>Button</DisplayType>
			<Value>Register/View MMID</Value>
			<Style>footertext2</Style>
			<OnClick>Android_ViewMMID_Menu&amp;menuId=RGMMID</OnClick>
		</MMIDLink>
	</mba:menuAccess>
	<mba:menuAccess menuid="BASIC">
		<MMIDLink>
			<Type>Button</Type>
			<DisplayType>Button</DisplayType>
			<Value>IMPS Transfer</Value>
			<Style>footertext2</Style>
			<OnClick>Android_IMPSTransferInitiate&amp;menuId=IMPSFT</OnClick>
		</MMIDLink>
	</mba:menuAccess>
	
	<mba:menuAccess menuid="RMANCP,CMANCP">
	<ManageRq>
		<Type>Button</Type>
		<DisplayType>Button</DisplayType>
		<Value>Manage Beneficiary</Value>
		<Style>footertext2</Style>
		<OnClick>Android_RegisteredBeneficiaryList&amp;menuId=MANCP</OnClick>
	</ManageRq>
	</mba:menuAccess>
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
		<Back>
			<Type>Custom</Type>
			<DataTypeName>CustomBack</DataTypeName>
			<Data>
				<BackRqd>N</BackRqd>
				<ToastMessage>Back disabled</ToastMessage>
	
			</Data>
		</Back>

</Android_TransactionMenu>