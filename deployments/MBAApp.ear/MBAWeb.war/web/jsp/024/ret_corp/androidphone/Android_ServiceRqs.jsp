<%@ include file="CommonInclude.jsp" %>

<Android_ServiceRqs>

	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Requests</Name>
			<HeadIndicator>Requests</HeadIndicator>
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



			<Himg3>faq_btn.png</Himg3>
			<Hlink3>NoPageLink</Hlink3>

			<Endflg>EndHere</Endflg>
			<Flg>Y</Flg>

		</Data>
	</HeaderCustom>

<mba:menuAccess menuid="RINPMT,CINPMT,RMANB,CMANB">

	<Arrow>
		<Type>Button</Type>
		<DisplayType>Button</DisplayType>
		<Value>Account Statement</Value>
		<Style>footertext2</Style>
		<OnClick>Android_AccountStatement_main</OnClick>
	</Arrow>
</mba:menuAccess>

<mba:menuAccess menuid="RINPMT,CINPMT,RMANB,CMANB">
	<Arrow>
		<Type>Button</Type>
		<DisplayType>Button</DisplayType>
		<Value>Fixed Deposit Renewal</Value>
		<Style>footertext2</Style>
		<OnClick>FBSerRq_FDRenewal_main</OnClick>
	</Arrow>
</mba:menuAccess>
<mba:menuAccess menuid="RINPMT,CINPMT,RMANB,CMANB">
	<Arrow>
		<Type>Button</Type>
		<DisplayType>Button</DisplayType>
		<Value>Break Fixed Deposit</Value>
		<Style>footertext2</Style>
		<OnClick>FB_BreakFixedDeposit</OnClick>
	</Arrow>
</mba:menuAccess>	
<mba:menuAccess menuid="RINPMT,CINPMT,RMANB,CMANB">	
	<Arrow>
		<Type>Button</Type>
		<DisplayType>Button</DisplayType>
		<Value>Demand Draft</Value>
		<Style>footertext2</Style>
		<OnClick>FB_DemandDraft1</OnClick>
	</Arrow>
</mba:menuAccess>

<mba:menuAccess menuid="RINPMT,CINPMT,RMANB,CMANB">
	<Arrow>
		<Type>Button</Type>
		<DisplayType>Button</DisplayType>
		<Value>Link Credit Card</Value>
		<Style>footertext2</Style>
		<OnClick>FBSerRq_LinkCrCard_Main</OnClick>
	</Arrow>
</mba:menuAccess>	
<mba:menuAccess menuid="RINPMT,CINPMT,RMANB,CMANB">	
	<Arrow>
		<Type>Button</Type>
		<DisplayType>Button</DisplayType>
		<Value>Delink Credit Card</Value>
		<Style>footertext2</Style>
		<OnClick>FBSerRq_DelinkCrCard_Main</OnClick>
	</Arrow>
</mba:menuAccess>

<mba:menuAccess menuid="RINPMT,CINPMT,RMANB,CMANB">	
<Arrow>
		<Type>Button</Type>
		<DisplayType>Button</DisplayType>
		<Value>Status of Requests</Value>
		<Style>footertext2</Style>
		<OnClick>Android_Status_Req</OnClick>
	</Arrow>
</mba:menuAccess>


	<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	</DivDataType>

	<lb>
		<Type>LineBreak</Type>
	</lb>

	<lb>
		<Type>LineBreak</Type>
	</lb>
			<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
		<mba:mbparam/>
</Android_ServiceRqs>
