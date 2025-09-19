<%@ include file="CommonInclude.jsp" %>
<Android_DematMenuRq>
	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Demat Account</Name>
			<HeadIndicator>Search Transactions</HeadIndicator>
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
	<mba:mbparam/>
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	
	<DematAccountDisplay>
		<Type>Display</Type>
		<Content>${DRPDWN_AccountNumber}</Content>
		<Style>footertext2_new</Style>
	</DematAccountDisplay>
	
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	<mba:menuAccess menuid="BASIC">
	<BillEnquiry>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<Value>Bill Enquiry Details</Value>
		<Style>footertext2</Style>
	</BillEnquiry>
	</mba:menuAccess>
	
	<mba:menuAccess menuid="BASIC">
	<TransactionStatus>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<Value>Transaction Status</Value>
		<Style>footertext2</Style>
	</TransactionStatus>
	</mba:menuAccess>
	<mba:menuAccess menuid="BASIC">

	<HoldingEnquiry>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<Value>Holding Enquiry</Value>
		<Style>footertext2</Style>
	</HoldingEnquiry>
	</mba:menuAccess>
	
	<mba:menuAccess menuid="BASIC">
	<ViewHolding>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<Value>View Holding</Value>
		<Style>footertext2</Style>
		<OnClick>Android_ViewHoldingSummary</OnClick>
	</ViewHolding>
	</mba:menuAccess>
	<mba:menuAccess menuid="BASIC">
	<ISINEnquiry>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<Value>ISIN Enquiry</Value>
		<Style>footertext2</Style>
	</ISINEnquiry>
	</mba:menuAccess>

	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
		
<Back>
               <Type>Custom</Type>
				<DataTypeName>CustomBack</DataTypeName>
              <Data>
                        <BackRqd>Y</BackRqd>
                      
              </Data>        
    </Back>	
</Android_DematMenuRq>