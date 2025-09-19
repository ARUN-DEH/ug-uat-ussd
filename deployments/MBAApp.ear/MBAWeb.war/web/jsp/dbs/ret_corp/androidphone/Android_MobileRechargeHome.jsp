<%@ include file="CommonInclude.jsp"%>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<Android_MobileRecharge>

	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>             
			<Name>Recharge Mobile</Name>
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
			<Hlink1>NoPageLink</Hlink1><!--
			<Himg2>search.png</Himg2>
			<Hlink2>OpTxnHistory</Hlink2>
			--><Himg3>faq_btn.png</Himg3>
			<Hlink3>NoPageLink</Hlink3>
			<Endflg>EndHere</Endflg>
			<Flg>Y</Flg>
		</Data>
	</HeaderCustom>


	<DivDataType>
		<Type>DIVStart</Type>		
		<Style>FBActiDiv</Style>
		<Value>DivDataType</Value>
	</DivDataType>

	<Combo1>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<xxxx>
					<Display>
					<Type>Display</Type>
					<Content>Mobile Number</Content>
					<Style>Display_Act</Style>
					</Display>
				</xxxx>
			</List>
			<List>
				<Mobno>
						<Type>Number</Type>
					<Placeholder>${param.mobileNumber}</Placeholder>
					<Value>${param.mobileNumber}</Value>
					<Style>Actext3</Style>
					<Rqd>True</Rqd>
				</Mobno>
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
					<Content>Service Provider</Content>
					<Style>Display_Act</Style>
				</Display>
				</xxxx>
			</List>
			<List>
				<ServiceProvider>
					<Type>Options</Type>
					<Style>FBOptionDisplay3</Style>
					<Rqd>True</Rqd>
					<Options>
						<Option>
							<Content>Select</Content>
							<Value>-1</Value>
						</Option>
						<mba:out name="ServiceProviderDropDown" object="cache"/>
					</Options>
				</ServiceProvider>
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
						<Content>Recharge Mode</Content>
						<Style>Display_Act</Style>
					</Display>
				</xxxx>
			</List>
			<List>
				<RechargeMode>
					<Type>Options</Type>
					<Style>FBOptionDisplay3</Style>
					<Rqd>True</Rqd>
					<Style>FBOptionDisplay3</Style>
					<Options>
						<Option>
							<Content>Select</Content>
							<Value>-1</Value>
						</Option>
						<mba:out name="RechargeModesDropdown" object="cache"/>
					</Options>
				</RechargeMode>
			</List>
		</ComboList>
	</Combo1>	

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<%-- <Combo1>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<xxxx>
				<Display>
					<Type>Display</Type>
					<Content>Debit Account</Content>
					<Style>Display_Act</Style>
				</Display>
				</xxxx>
			</List>
			<List>
				<DebitAcc>
					<Type>Options</Type>
					<Style>FBOptionDisplay3</Style>
					<Rqd>True</Rqd>
					<Style>FBOptionDisplay3</Style>
					<Options>
						<Option>
							<Content>Select</Content>
							<Value>-1</Value>
						</Option>
						<mba:out name="FromAccountDisplayDropDown" object="cache"/>
					</Options>
				</DebitAcc>
			</List>
		</ComboList>
	</Combo1>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak> --%>
	
	<mba:set var="ACCIDX" value="${cm.cache['ACC_IDX']}"/>
	<DEBIT_ACCOUNT>
					<Type>Custom</Type>
					<DataTypeName>SimpleAccordian</DataTypeName>
					<Data>
						<Style1>FBHeadingLeft</Style1>
						<Style2>Dashboard</Style2>
						<Header>Account Details</Header>

						<Headerinfo>Headerinfo</Headerinfo>
						<Content1>fbDateText_Layout</Content1>
						<Content2>FBheadlogout</Content2>
						<Content3>FBmainheader</Content3>
						<Content4>fbfinacleogo</Content4>

						<Icon1>alertson_normal.png</Icon1>
						<Link1>NA_DepChq</Link1>
						<Icon2>statistics_normal.png</Icon2>
						<Link2>NA_DepChq </Link2>
						<Icon3>sale_normal.png</Icon3>
						<Link3>NA_DepChq </Link3>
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

						<mba:forEach items="${ValueObject1}" var="AccDetails" varStatus="rowCount">
						<mba:choose>
						<mba:when test="${ACCIDX eq rowCount.index}">
						<Content><mba:out value="${rowCount.index +1}"/></Content>	
						</mba:when>
						<%-- <mba:otherwise>
						<Content>---</Content>	
						</mba:otherwise> --%>
						</mba:choose>
						</mba:forEach>
						<Header>From</Header>
						<Style>Display_Act</Style>
						<Hint></Hint>
						<Style>Actext3</Style>

						<Header>Select Account</Header>
						<Style>titleLeftDisplay_Expand12</Style>
						<DataPerRow>1</DataPerRow>

						<mba:forEach items="${ValueObject1}" var="accounts" varStatus="position">
				       	    <AccountNo><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></AccountNo>
							<Style>titleLeftDisplay_Expands</Style>
							<Value><mba:out value="${position.index}"/></Value>
						</mba:forEach>
					</Data>
				</DEBIT_ACCOUNT>
				<LineBreak>
					<Type>LineBreak</Type>
				</LineBreak>


		<Combo1>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Account Balance :</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>					
					<mba:forEach items="${ValueObject1}" var="AccDetails" varStatus="RowCount">
					<mba:choose>
					<mba:when test="${ACCIDX eq RowCount.index }">
					<%--<Content><mba:out value="${RowCount.index}"/></Content>--%>
					 <Content><mba:out value="${AccDetails.accountBalance}"/></Content> 	
					</mba:when>	
					<mba:when test="${ACCIDX eq null}">
					<Content><mba:out value="${AccDetails.accountBalance}"/></Content>	
					</mba:when>	
					<%-- <mba:otherwise>
					<Content>---</Content>	
					</mba:otherwise> --%>	
					</mba:choose>
									
					</mba:forEach>					
					<Style>FBret_disp22</Style>
				</Text>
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
						<Content>Amount </Content>
						<Style>Display_Act</Style>
					</Display>
				</xxxx>
			</List>
			<List>
				<HomeCurr>
					<Type>Display</Type>
					<Content><mba:out name="HOME_CURRENCY" object="cache"/></Content>
					<Style>MobRechargeCurr</Style>
				</HomeCurr>
			</List>
			<List>
				<ENTRY_AMT>
					<Type>Number</Type>
					<Placeholder>0.00</Placeholder>
					<!-- <Placeholder>${param.amount}</Placeholder> -->
					<Value>${param.amount}</Value>
					<Style>Actext2</Style>
					<Rqd>True</Rqd>
				</ENTRY_AMT>
			</List>
		</ComboList>
	</Combo1>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBRetailComboStyle</Style>
		<ComboList>
			<List>
			<continueRecharge>
				<Type>Button</Type>
				<DisplayType>Submit</DisplayType>
				<Value>Continue</Value>
				<Style>FB_myFBSubmit</Style>
				<Target Action="Back"></Target>									
			</continueRecharge>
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
	<HiddenHead>
		<Type>HiddenDisplay</Type>
		<Content>Recharge Mobile5</Content>
	</HiddenHead>
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>	
	<mba:mbparam/>

	<Back>
		<Type>Custom</Type>
		<DataTypeName>CustomBack</DataTypeName>
		<Data>
			<BackRqd>Y</BackRqd>
		</Data>
	</Back>

</Android_MobileRecharge>
