<%@ include file="CommonInclude.jsp" %>
<Android_SuccessEditTransfer>
	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Success Edit Transfer</Name>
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
			<Flg>Y</Flg>

		</Data>
	</HeaderCustom>

	<DivDataType>
		<Type>DIVStart</Type>
		<Style>FBConfirmationDiv</Style>
		<Value>DivDataType</Value>
	</DivDataType>
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	
				<Display>
					<Type>Display</Type>
					<Content><mba:out name="MESSAGE_DESCRIPTION" object="cache"/></Content>
					<Style>FBretDisp1_new</Style>
				</Display>
			

	<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	</DivDataType>

	<DivDataType>
		<Type>DIVStart</Type>
		<Style>akhil_fbSearchTransactiondiv</Style>
		<Value>DivDataType</Value>
	</DivDataType>

	
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>

	<mba:set var="txnType" value="${ValueObject10}"></mba:set>	
	<mba:set var="dummyVal" value="XFR_TRANSFER"></mba:set>
	
	<ButtonCombo>
	<Type>Combo</Type>
	<Style>FBretbuttonCombostyle</Style>
	<ComboList>
	
					
	<List>
	<mba:menuAccess menuid="RVSTXN,CVSTXN,RVRTXN,CVRTXN">
	<TransferRq>
		<Type>Button</Type>
		<DisplayType>Button</DisplayType>
		<Value>View Transfer Details</Value>
		<Style>FB_myFBSubmit</Style>
		<mba:choose>
		<mba:when test="${txnType eq dummyVal}">
		 <OnClick>Android_ViewSelfTransfer</OnClick>
		 </mba:when>
		 <mba:otherwise>
		 <OnClick>Android_ViewOtherTransfer</OnClick>
		 </mba:otherwise>
		 </mba:choose>
	</TransferRq>
	 </mba:menuAccess>
			
			</List>
			<List>
				<OkButton>
				<Type>Button</Type>
				<DisplayType>Button</DisplayType>
				<Value>OK</Value>
				<Style>FBretOKbutton_Left</Style>
				<OnClick>Android_TransactionMenu</OnClick>
			</OkButton>
			</List>
			</ComboList>
			</ButtonCombo>
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>

	<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	</DivDataType>

<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
<mba:mbparam/>
	<Back>
		<Type>Custom</Type>
		<DataTypeName>CustomBack</DataTypeName>
		<Data>
			<BackRqd>Y</BackRqd>
		</Data>
	</Back>
</Android_SuccessEditTransfer>