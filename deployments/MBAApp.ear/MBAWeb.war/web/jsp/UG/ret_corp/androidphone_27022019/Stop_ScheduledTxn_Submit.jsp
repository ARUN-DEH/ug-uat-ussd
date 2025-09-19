<%@ include file="CommonInclude.jsp" %>
<Stop_ScheduledTxn_Submit>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<mba:set var="REFERENCE_PAGE" value="${requestScope['UI_CACHE_MANAGER'].cache['REFERENCE_PAGE']}"></mba:set>
<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<mba:choose>
			<mba:when test="${REFERENCE_PAGE eq 'BILLSINGREC'}">
			<Name>Stop Scheduled Payment</Name> <!-- 1024 recon -->
			</mba:when>
			<mba:otherwise>
			<Name>Stop Scheduled Transaction</Name> <!-- 1024 recon -->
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
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<mba:choose>
		<mba:when test="${cm.cache['StopSelect'] eq 'I'}">
		
	<Combo3>
		<Type>Combo</Type>
		<Style>stopTransactionCombo</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Your immediate Payment is due on </Content>
					<Style>stopTransactionText</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out object="cache" name="STOP_INSTANCE"/></Content>
					<Style>stopTransactionText</Style>
				</Text>
			</List>
		</ComboList>
	</Combo3>
	
	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	
	</mba:when>
	</mba:choose>
	
	
	<Combo1>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			
					<Display>
						<Type>Display</Type>
						<Content>Remarks </Content>
						<Style>stopTransactionText2</Style>
					</Display>
			
					<Remarks>
						<Type>Text</Type>
						<Value></Value>
						<Size>25</Size>
						<Style>Actext3</Style>
					</Remarks>
				
		</ComboList>
	</Combo1>
	
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>

	
	<mba:authorization />
	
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

			<List>
				<Button>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Cancel</Value>
					<Style>FBcancel_button</Style>
					<mba:choose>
					<mba:when test="${REFERENCE_PAGE eq 'BILLSINGREC'}">
					<OnClick>Android_PaymentMenu</OnClick>
					</mba:when>
					<mba:otherwise>
					<OnClick>Android_TransactionMenu</OnClick>
					</mba:otherwise>
					</mba:choose>
				</Button>
			</List>
			
				<ConfirmRq>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Submit</Value>
					<Style>FB_myFBSubmit</Style>	
				</ConfirmRq>
		</ComboList>
	</ButtonCombo>
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	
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
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
	<Back>
		<Type>Custom</Type>
		<DataTypeName>CustomBack</DataTypeName>
		<Data>
			<BackRqd>Y</BackRqd>
		</Data>
	</Back>
</Stop_ScheduledTxn_Submit>