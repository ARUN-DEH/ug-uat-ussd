<%@ include file="CommonInclude.jsp" %>
<DemandDraftConfirm>

	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Request Demand Draft</Name>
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


	<c:set var="acc"  value="${requestScope['UI_CACHE_MANAGER'].cache['ACCOUNT_NO']}" />
	<Combo3>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Account No.</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<ACCNO>
					<Type>Display</Type>
					<Content><mba:out value="${acc}" entity="ACCOUNTID"/></Content>
					<Style>FBret_disp22</Style>
				</ACCNO>
			</List>
		</ComboList>
	</Combo3>

	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>

	<Combo4>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Beneficiary Name</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<BNAME>
					<Type>Display</Type>
					<Content><mba:out name="BENIF_NAME" object="cache" /></Content>
					<Style>FBret_disp22</Style>
				</BNAME>
			</List>
		</ComboList>
	</Combo4>

	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>

	<Combo5>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Payable At</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<CITY>
					<Type>Display</Type>
					<Content><mba:out name="CITY" object="cache" /></Content>
					<Style>FBret_disp22</Style>
				</CITY>
			</List>
		</ComboList>
	</Combo5>

	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>

	<Combo6>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Amount</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<AMOUNT>
					<Type>Display</Type>
					<Content><mba:out name="AMOUNT" object="cache" /></Content>
					<Style>FBret_disp22</Style>
				</AMOUNT>
			</List>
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
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Branch</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<BRANCH>
					<Type>Display</Type>
					<Content><mba:out name="BRANCH" object="cache" /></Content>
					<Style>FBret_disp22</Style>
				</BRANCH>
			</List>
		</ComboList>
	</Combo6>
	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>



	<mba:authorization/>

	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>

	<c:set var="online"  value="${requestScope['UI_CACHE_MANAGER'].cache['ODR_ONLINE']}" />
	<c:set var="offline"  value="${requestScope['UI_CACHE_MANAGER'].cache['ODR_OFFLINE']}" />
	
	<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBRetailComboStyle</Style>
		<ComboList>
			<List>
				<Button>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Cancel</Value>
					<Style>DDcancelButton</Style>
					<OnClick>Android_ServiceRqs</OnClick>
				</Button>
			</List>
			<List>
			<c:if test="${offline=='Y'}">
				<SubmitOFFline>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Submit to RM</Value>
					<Style>DDSubmitButtons</Style>
				</SubmitOFFline>
			</c:if>
			</List>
			<List>
			<c:if test="${online=='Y'}">	
				<SubmitOnline>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Submit online</Value>
					<Style>DDSubmitButtons</Style>
				</SubmitOnline>
			</c:if>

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
	
<Back>
		               <Type>Custom</Type>
						<DataTypeName>CustomBack</DataTypeName>
		              <Data>
		                        <BackRqd>Y</BackRqd>
		              </Data>        
    </Back>

	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
</DemandDraftConfirm>

