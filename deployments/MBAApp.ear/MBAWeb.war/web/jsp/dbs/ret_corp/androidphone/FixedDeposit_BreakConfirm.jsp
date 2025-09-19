<%@ include file="CommonInclude.jsp" %>
<FixedDeposit_BreakConfirm>




	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Break Fixed Deposit</Name>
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



	<Combo3>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Deposit account</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out name="Deposit_Account" object="cache" entity="ACCOUNTID"/></Content>
					<Style>FBret_disp22</Style>
				</Text>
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
					<Content>Amount to be broken</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out name="AMOUNT" object="cache" /></Content>
					<Style>FBret_disp22</Style>
				</Text>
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
					<Content>Date</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out name="DATE" object="cache" /></Content>
					<Style>FBret_disp22</Style>
				</Text>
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
					<Content>Transfer proceeds to</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out name="TRANSFER_TYPE" object="cache" /></Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</Combo6>

	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	<c:set var="Transfermode"  value="${requestScope['UI_CACHE_MANAGER'].cache['TRANSFERTYPE']}" />
	<c:if test="${Transfermode=='account'}">
	<Combo6>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Account no.</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out name="DEPSITACCOUNT" object="cache" entity="ACCOUNTID"/></Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</Combo6>
	</c:if>
	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>

	<mba:authorization/>
	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	<c:set var="online"  value="${requestScope['UI_CACHE_MANAGER'].cache['FDB_ONLINE']}" />
	<c:set var="offline"  value="${requestScope['UI_CACHE_MANAGER'].cache['FDB_OFFLINE']}" />
	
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
					<OnClick>Android_ServiceRqs</OnClick>				
				</Button>
			</List>
			
			 <c:if test="${offline=='Y'}">	
			<List>
				<SubmitOFFline>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Submit to RM</Value>
					<Style>FB_myFBSubmit</Style>
					<!-- <OnClick>FB_BreakFixedDeposit3</OnClick> -->
				</SubmitOFFline>
	
				
			</List>
			</c:if>
			<c:if test="${online=='Y'}">	
			<List>
				<SubmitOnline>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Submit online</Value>
					<Style>FB_myFBSubmit</Style>
					<!-- <OnClick>FB_BreakFixedDeposit3</OnClick> -->
				</SubmitOnline>
	
				
			</List>
			</c:if>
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


</FixedDeposit_BreakConfirm>