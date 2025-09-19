<%@ include file="CommonInclude.jsp" %>
<Stop_ScheduledTxn_Success>
<mba:set var="REFERENCE_PAGE" value="${requestScope['UI_CACHE_MANAGER'].cache['REFERENCE_PAGE']}"></mba:set>
<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<mba:choose>
			<mba:when test="${REFERENCE_PAGE eq 'BILLSINGREC'}">
			<Name>Stop Scheduled Payment</Name>
			</mba:when>
			<mba:otherwise>
			<Name>Stop Scheduled Transaction</Name>
			</mba:otherwise>
			</mba:choose>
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
			<Flg>N</Flg>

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
	<Combo1>
		<Type>Combo</Type>
		<Style>FBConfirmationCombo</Style>
		<ComboList>
		</ComboList>
	</Combo1>

	
	<List>
		<Display>
			<Type>CenterDisplay</Type>
			<Content><mba:out name="SUCCESS_MESSAGE" object="cache"/></Content>
			<Style>FBretDisp1_new</Style>
		</Display>
	</List>
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	</DivDataType>
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>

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
			<mba:choose>
			<mba:when test="${REFERENCE_PAGE eq 'SLFSINGREC'}">
			<mba:menuAccess menuid="RVSTXN,CVSTXN,RVRTXN,CVRTXN">
				<ViewTransferDetail>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>View Transfer Details</Value>
					<Style>FB_myFBSubmit</Style>
					<OnClick>Android_ViewSelfTransfer</OnClick>
		 		</ViewTransferDetail>
	 		</mba:menuAccess>
		 	</mba:when>
		 	<mba:when test="${REFERENCE_PAGE eq 'TPFSINGREC'}">
		 	<mba:menuAccess menuid="RVSTXN,CVSTXN,RVRTXN,CVRTXN">
				<ViewPaymentDetail>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>View Transfer Details</Value>
					<Style>FB_myFBSubmit</Style>
					<OnClick>Android_ViewOtherTransfer</OnClick>
			</ViewPaymentDetail>
		</mba:menuAccess>
		 	</mba:when>
		 <mba:when test="${REFERENCE_PAGE eq 'CCSINGREC'}">
		 	<mba:menuAccess menuid="RVSTXN,CVSTXN,RVRTXN,CVRTXN">
				<ViewPaymentDetail>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>View Transfer Details</Value>
					<Style>FB_myFBSubmit</Style>
					<OnClick>ViewCreditCardTransfer</OnClick>
			</ViewPaymentDetail>
		</mba:menuAccess>
		 	</mba:when>
			<mba:otherwise>
		 	<mba:menuAccess menuid="RVSTXN,CVSTXN,RVRTXN,CVRTXN">
				<ViewPaymentDetail>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>View Scheduled Payments</Value>
					<Style>FB_myFBSubmit</Style>
					<OnClick>AndroidSingleRecurringURLRq</OnClick>
			</ViewPaymentDetail>
		</mba:menuAccess>
		</mba:otherwise>
		 </mba:choose>
				<OkButton>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Ok</Value>
					<Style>FBOKbuttonAcc</Style>
					<mba:choose>
					<mba:when test="${REFERENCE_PAGE eq 'BILLSINGREC'}">
					<OnClick>Android_PaymentMenu</OnClick>
					</mba:when>
					<mba:otherwise>
					<OnClick>Android_TransactionMenu</OnClick>
					</mba:otherwise>
					</mba:choose>
				</OkButton>
			
		</ComboList>
	</ButtonCombo>
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	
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
</Stop_ScheduledTxn_Success>