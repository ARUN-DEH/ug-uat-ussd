<%@ include file="CommonInclude.jsp" %>
<FDRenewal_Confirm>

	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Renew Fixed Deposit</Name>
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

	<Text1>
		<Type>Display</Type>
		<Content>Renewal instructions</Content>
		<Style>FDRenewalBigText</Style>
	</Text1>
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
					<Content>Type</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out name="RENEWAL_DISPLAY" object="cache" /></Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</Combo5>

	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	<mba:set var="redeem" value="${Redeem_Account}"></mba:set>   
    <mba:set var="dummyVal" value="NULL"></mba:set>
	<Combo6>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Redeem Account No.</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<RedeemAccountDisplay>
					<Type>Display</Type>
					<c:if test="${redeem != dummyVal}">
	    			<Content><mba:out name="Redeem_Account" object="cache" entity="ACCOUNTID"/></Content>
	    			</c:if>
	    			<c:if test="${redeem == dummyVal}">
					<Content></Content>
	    			</c:if>
					<Style>FBret_disp22</Style>
				</RedeemAccountDisplay>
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
					<Content>Period</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out name="DURATION_MONTHS" object="cache" /> months   <mba:out name="DURATION_DAYS" object="cache" /> days</Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</Combo6>

	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	<Text1>
		<Type>Display</Type>
		<Content>Interest instructions</Content>
		<Style>FDRenewalBigText</Style>
	</Text1>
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
					<Content><mba:out name="INSTRUCTION_TYPE" object="cache" /></Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out name="INOUTFLOW_DISPLAY" object="cache" /></Content>
					<Style>FBret_disp22</Style>
				</Text>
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
        <c:set var="online"  value="${requestScope['UI_CACHE_MANAGER'].cache['FDR_ONLINE']}" />
	<c:set var="offline"  value="${requestScope['UI_CACHE_MANAGER'].cache['FDR_OFFLINE']}" />
	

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
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
	<Back>
		<Type>Custom</Type>
		<DataTypeName>CustomBack</DataTypeName>
		<Data>
			<BackRqd>Y</BackRqd>
		</Data>
	</Back>
	

</FDRenewal_Confirm>
