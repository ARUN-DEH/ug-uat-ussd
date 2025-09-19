<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<Android_Stop_Cheques>

	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Stop Cheque</Name>
			<HeadIndicator>Stop Cheque</HeadIndicator>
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

	<SegmentTag>
		<Type>SegmentControl</Type>
		<Style>FBretsegment</Style>
		<PageLevel>0</PageLevel>
		<Segments>
			<Segment>
				<Title>Single</Title>
				<Selected>1</Selected>

	<DivDataType>
		<Type>DIVStart</Type>
					<Style>fbSearchTransactiondiv2</Style>
		<Value>DivDataType</Value>
	</DivDataType>
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<SELECT_ID>
		<Type>Custom</Type>
		<DataTypeName>SimpleAccordian</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Style2>Dashboard</Style2>
			<Header>Select Account</Header>
			<Headerinfo>Headerinfo</Headerinfo>
			<Content1>fbDateText_Layout</Content1>
			<Content2>FBheadlogout</Content2>
			<Content3>FBmainheader</Content3>
			<Content4>fbfinacleogo</Content4>

			<Icon1>alertson_normal.png</Icon1>
			<Link1>NA_DepChq</Link1>
			<Icon2>statistics_normal.png</Icon2>
			<Link2>NA_DepChq</Link2>
			<Icon3>sale_normal.png</Icon3>
			<Link3>NA_DepChq</Link3>
			<Icon4>favourite_normal.png</Icon4>
			<Link4>NA_DepChq</Link4>
			<Icon5>preferences_normal.png</Icon5>
			<Link5>NA_DepChq</Link5>

			<Himg1>More_icon.png</Himg1>
			<Hlink1>NA_DepChq</Hlink1>
			<Himg2>search.png</Himg2>
			<Hlink2>Search_Transactions</Hlink2>
			<Himg3>faq_btn.png</Himg3>
			<Hlink3>NA_DepChq</Hlink3>
			<EndFlag>EndHere</EndFlag>

			<asd></asd>
			<Header>Account No.</Header>
			<Style>Display_Act</Style>
			<Hint></Hint>
			<Style>Actext3</Style>
			<Header>Operative Accounts</Header>

			<Style>titleLeftDisplay_Expand12</Style>
			<DataPerRow>1</DataPerRow>
			<mba:forEach items="${cm.cache['VO_FILTERED_ACCT_LIST']}" var="accounts" varStatus="position">
				<OPERATIVEACCOUNTID><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></OPERATIVEACCOUNTID>
				<Style>titleLeftDisplay_Expands</Style>
				<Value><mba:out value="${position.index}"/></Value>
			</mba:forEach>
		</Data>
	</SELECT_ID>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<Combo1>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content>Cheque No</Content>
						<Style>Display_Act</Style>
					</Display>
				</xxxx>
			</List>
			<List>
				<xxxx>
					<CHEQUE_NUMBER>
						<Type>Number</Type>
						<Rqd>True</Rqd>
						<Size>16</Size>
						<Value></Value>
						<Style>Actext14_stopcheque</Style>
					</CHEQUE_NUMBER>
				</xxxx>
			</List>
		</ComboList>
	</Combo1>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>



	<Combo1>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content>Reason</Content>
						<Style>Display_Act</Style>
					</Display>
				</xxxx>
			</List>
			<List>
				<REASON_CODE>
					<Type>Options</Type>
					<Style>FBOptionDisplay3</Style>
					<Options>
						
						<mba:forEach items="${ValueObject2}" var="stopCheque" varStatus="position">
							<Option>
								<Content><mba:out value="${stopCheque.description}" /></Content>
								<Value><mba:out value="${stopCheque.code}"/></Value>								
								<Selected><mba:if test="${position.index==0}">1</mba:if></Selected>							
							</Option>
						</mba:forEach>
					</Options>
				</REASON_CODE>
			</List>
		</ComboList>
	</Combo1>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBRetailComboStyle</Style>
		<ComboList>
				<StopCheque>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Continue</Value>
					<Style>FBOKbuttonAcc</Style>
				</StopCheque>
		</ComboList>
	</ButtonCombo>
	
	<ChequeTypeSelection>
		<Type>HiddenDisplay</Type>
		<Content>Single</Content>
	</ChequeTypeSelection>
	
	<DivDataType>
	<Type>DIVEnd</Type>
	<Value>DivDataType</Value>
	</DivDataType>
	</Segment>
	
	<Segment>
		<Title>Series</Title>
		<Selected>2</Selected>

	<DivDataType>
		<Type>DIVStart</Type>
		<Style>fbSearchTransactiondiv2</Style>
		<Value>DivDataType</Value>
	</DivDataType>
	
	<SELECT_ID>
		<Type>Custom</Type>
		<DataTypeName>SimpleAccordian</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Style2>Dashboard</Style2>
			<Header>Select Account</Header>
			<Headerinfo>Headerinfo</Headerinfo>
			<Content1>fbDateText_Layout</Content1>
			<Content2>FBheadlogout</Content2>
			<Content3>FBmainheader</Content3>
			<Content4>fbfinacleogo</Content4>

			<Icon1>alertson_normal.png</Icon1>
			<Link1>NA_DepChq</Link1>
			<Icon2>statistics_normal.png</Icon2>
			<Link2>NA_DepChq</Link2>
			<Icon3>sale_normal.png</Icon3>
			<Link3>NA_DepChq</Link3>
			<Icon4>favourite_normal.png</Icon4>
			<Link4>NA_DepChq</Link4>
			<Icon5>preferences_normal.png</Icon5>
			<Link5>NA_DepChq</Link5>

			<Himg1>More_icon.png</Himg1>
			<Hlink1>NA_DepChq</Hlink1>
			<Himg2>search.png</Himg2>
			<Hlink2>Search_Transactions</Hlink2>
			<Himg3>faq_btn.png</Himg3>
			<Hlink3>NA_DepChq</Hlink3>
			<EndFlag>EndHere</EndFlag>

			<asd></asd>
			<Header>Account No.</Header>
			<Style>Display_Act</Style>
			<Hint></Hint>
			<Style>Actext3</Style>
			<Header>Operative Accounts</Header>

			<Style>titleLeftDisplay_Expand12</Style>
			<DataPerRow>1</DataPerRow>
			<mba:forEach items="${cm.cache['VO_FILTERED_ACCT_LIST']}" var="accounts" varStatus="position">
				<OPERATIVEACCOUNTID><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></OPERATIVEACCOUNTID>
				<Style>titleLeftDisplay_Expands</Style>
				<Value><mba:out value="${position.index}"/></Value>
			</mba:forEach>
		</Data>
	</SELECT_ID>
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<Combo1>
			<Type>Combo</Type>
			<Style>combo1Style_Act</Style>
			<ComboList>
				<Display>
					<Type>Display</Type>
					<Content>From</Content>
					<Style>Display_Act</Style>
				</Display>
				<ChequeNoFrom>
					<Type>Number</Type>
					<Value></Value>
					<Rqd>True</Rqd>
					<Size>16</Size>
					<Style>Actext14</Style>
				</ChequeNoFrom>
			</ComboList>
	</Combo1>
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
		<Combo1>
			<Type>Combo</Type>
			<Style>combo1Style_Act</Style>
			<ComboList>
				<Display>
					<Type>Display</Type>
					<Content>To</Content>
					<Style>Display_Act</Style>
				</Display>
				<ChequeNoTo>
					<Type>Number</Type>
					<Value></Value>
					<Size>16</Size>
					<Rqd>True</Rqd>
					<Style>Actext14_stopcheque</Style>
				</ChequeNoTo>
			</ComboList>
	</Combo1>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<Combo1>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<Display>
				<Type>Display</Type>
				<Content>Reason</Content>
				<Style>Display_Act</Style>
			</Display>
				
			<REASON_CODE>
				<Type>Options</Type>
					<Style>FBOptionDisplay3</Style>
					<Options>
						
						<mba:forEach items="${ValueObject2}" var="stopCheque" varStatus="position">
							<Option>
								<Content><mba:out value="${stopCheque.description}" /></Content>
								<Value><mba:out value="${stopCheque.code}"/></Value>
								<Selected><mba:if test="${position.index==0}">1</mba:if></Selected>								
							</Option>
						</mba:forEach>
					</Options>
			</REASON_CODE>
			
		</ComboList>
	</Combo1>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBRetailComboStyle</Style>
		<ComboList>
				<StopCheque>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Continue</Value>
					<Style>FBOKbuttonAcc</Style>
				</StopCheque>
		</ComboList>
	</ButtonCombo>
	
	<ChequeTypeSelection>
		<Type>HiddenDisplay</Type>
		<Content>Series</Content>
	</ChequeTypeSelection>
	
	<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	</DivDataType>
	</Segment>
	</Segments>
	
	</SegmentTag>
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>
		<Back>
			<Type>Custom</Type>
			<DataTypeName>CustomBack</DataTypeName>
			<Data>
				<BackRqd>Y</BackRqd>
			</Data>
	</Back>
</Android_Stop_Cheques>