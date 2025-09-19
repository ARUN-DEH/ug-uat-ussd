<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<Android_StopChequesPreviewConfirmation>

	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Style2>Stop Cheque</Style2>
			<Name>Stop Cheque</Name>
			<HeadIndicator>NotHead</HeadIndicator>
			<Dummy1>NA</Dummy1>
			<Dummy2>NA</Dummy2>
			<Dummy3>NA</Dummy3>
			<Dummy4>NA</Dummy4>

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
			<Flg>Y</Flg>
		</Data>
	</HeaderCustom>

	<DivDataType>
		<Type>DIVStart</Type>
		<Style>akhil_fbSearchTransactiondiv</Style>
		<Value>DivDataType</Value>
	</DivDataType>

<mba:set var="account" value="${cm.cache['SELECTED_ACCT']}"></mba:set>
	<Combo1>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
				<Text>
					<Type>Display</Type>
					<Content>Account No.</Content>
					<Style>FBret_disp1</Style>
				</Text>
				<AcctNo>
					<Type>Display</Type>
					<Content><mba:out value="${account.accountNumber}" entity="ACCOUNTID"/></Content>
					<Style>FBret_disp2</Style>
				</AcctNo>
		</ComboList>
	</Combo1>

	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>

	<mba:choose>
		<mba:when test="${cm.cache['ChequeNoFrom'] eq '' or cm.cache['ChequeNoFrom'] eq null}">
		<Combo6>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
				<Text>
					<Type>Display</Type>
					<Content>Stop Single Cheque</Content>
					<Style>FBret_disp1</Style>
				</Text>
		</ComboList>
		</Combo6>

	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	<Combo6>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
				<Text>
					<Type>Display</Type>
					<Content>Cheque No</Content>
					<Style>FBret_disp1</Style>
				</Text>
				<TextChq>
					<Type>Display</Type>
					<Content><mba:out name="CHEQUE_NUMBER" object="cache" /></Content>
					<Style>FBret_disp22</Style>
				</TextChq>
		</ComboList>
	</Combo6>

	</mba:when>
	
	<mba:otherwise>
	<Combo6>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
				<Text>
					<Type>Display</Type>
					<Content>Stop Cheque Series</Content>
					<Style>FBret_disp1</Style>
				</Text>
		</ComboList>
	</Combo6>

	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	<Combo6>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
				<Text>
					<Type>Display</Type>
					<Content>From</Content>
					<Style>FBret_disp1</Style>
				</Text>
				<TextFrom>
					<Type>Display</Type>
					<Content><mba:out name="ChequeNoFrom" object="cache" /></Content>
					<Style>FBret_disp22</Style>
				</TextFrom>
		</ComboList>
	</Combo6>

	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	<Combo6>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
				<Text>
					<Type>Display</Type>
					<Content>To</Content>
					<Style>FBret_disp1</Style>
				</Text>
				<TextTo>
					<Type>Display</Type>
					<Content><mba:out name="ChequeNoTo" object="cache" /></Content>
					<Style>FBret_disp22</Style>
				</TextTo>
		</ComboList>
	</Combo6>

	</mba:otherwise>
	</mba:choose>
	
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
					<Content>Reason</Content>
					<Style>FBret_disp1</Style>
				</Text>
			</List>
			<List>
				<ReasonDisp>
					<Type>Display</Type>
					<Content><mba:out name="REASON_CODE_DISPLAY" object="cache" /></Content>
					<Style>FBret_disp2</Style>
				</ReasonDisp>
			</List>
		</ComboList>
	</Combo3>
	

	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>

	

	<mba:authorization/>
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

	<Combo6>
		<Type>Combo</Type>
		<Style>FBRetailComboStyle</Style>
		<ComboList>
				<Button>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Cancel</Value>
					<Style>FBcancel_button</Style>
					<OnClick>Android_ChequesLandingPage</OnClick>
				</Button>
			<SubmitStopCheque>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Submit</Value>
					<Style>FB_myFBSubmit</Style>
				</SubmitStopCheque>
		</ComboList>
	</Combo6>
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
		<Back>
			<Type>Custom</Type>
			<DataTypeName>CustomBack</DataTypeName>
			<Data>
				<BackRqd>Y</BackRqd>
			</Data>
	</Back>
</Android_StopChequesPreviewConfirmation>