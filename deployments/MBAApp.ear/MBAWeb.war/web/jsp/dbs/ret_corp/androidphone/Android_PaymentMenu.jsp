<%@include file="CommonInclude.jsp" %>
<Android_PaymentMenu>

	<HeaderCustom>

		<Type>Custom</Type>

		<DataTypeName>PageHead</DataTypeName>

		<Data>

			<Style1>FBHeadingLeft</Style1>

			<Header>Payments</Header>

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
			<Endflg>EndHere</Endflg>
			<mba:Help/>
			<Flg>N</Flg>


		</Data>

	</HeaderCustom>
	
	

	<mba:menuAccess menuid="RINPMT,CINPMT">
	<Arrow>
		<Type>Button</Type>
		<DisplayType>Button</DisplayType>
		<Value>Bill Payments</Value>
		<Style>footertext2</Style>
		<OnClick>Android_BillPmt&amp;menuId=BILPAY</OnClick>
	</Arrow>
	</mba:menuAccess>
	<mba:menuAccess menuid="RVSTXN,CVSTXN">
	<Arrow>
		<Type>Button</Type>
		<DisplayType>Button</DisplayType>
		<Value>View &amp; Pay Bills</Value>
		<Style>footertext2</Style>
		 <OnClick>Android_BillsPresentmentUrlRq&amp;menuId=PRTBPY</OnClick>
	</Arrow>
	</mba:menuAccess>

	<mba:menuAccess menuid="RINPMT,CINPMT,RMANB,CMANB">
	<Arrow>
		<Type>Button</Type>
		<DisplayType>Button</DisplayType>
		<Value>Adhoc Bill Payments</Value>
		<Style>footertext2</Style>
		<OnClick>Android_AdhocPayments_ListBillers&amp;menuId=ADBPAY</OnClick>
	</Arrow>
	</mba:menuAccess>
	
	<mba:menuAccess menuid="RVSTXN,RVRTXN,CVSTXN,CVRTXN">
		<abc>
		<Type>Custom</Type>
		<DataTypeName>Expand</DataTypeName>
		<Data>
			<Header>View Payment Details</Header>
			<Style>titleLeftDisplay_Expand12</Style>
			<DatePerRow>1</DatePerRow>
	
				<Header>Single/Recurring</Header>
			<Style>titleLeftDisplay_Expands</Style>
				<URL>AndroidSingleRecurringURLRq&amp;menuId=VSRPMT</URL>
	
			<Header>Incomplete/Complete</Header>
			<Style>titleLeftDisplay_Expands</Style>
			<URL>Android_IncompleteCompletePmtCriteria&amp;menuId=VICPMT</URL>
		</Data>
		</abc>
	</mba:menuAccess>

<!--
	<mba:menuAccess menuid="RMANB,CMANB">
	<Arrow>
		<Type>Button</Type>
		<DisplayType>Button</DisplayType>
		<Value>Incoming Payment Requests</Value>
		<Style>footertext2</Style>
		<OnClick>FBPayments_ViewPayDetailsList</OnClick>
	</Arrow>
	</mba:menuAccess>
-->
	
	<mba:menuAccess menuid="RMANB,CMANB">
	<Arrow>
		<Type>Button</Type>
		<DisplayType>Button</DisplayType>
		<Value>Manage Biller</Value>
		<Style>footertext2</Style>
		<OnClick>Android_RegBillersList&amp;menuId=MODBIL</OnClick>
	</Arrow>
	</mba:menuAccess>
	
	
	<mba:menuAccess menuid="IMPSPM">
	<Arrow>
		<Type>Button</Type>
		<DisplayType>Button</DisplayType>
		<Value>IMPS Merchant Payment</Value>
		<Style>footertext2</Style>
		<OnClick>IMPSMerchantPaymentEnterDetails&amp;menuId=IMPSPM</OnClick>
	</Arrow>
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

</Android_PaymentMenu>