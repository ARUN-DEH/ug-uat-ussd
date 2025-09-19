<%@ include file="CommonInclude.jsp" %>
<ChangeCreditCardlimit_Confirm>
	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Change Credit Card Limit</Name>
			<HeadIndicator>Change Credit Card Limit</HeadIndicator>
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
					<Content>Card No.</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<CARDNODISPLAY>
					<Type>Display</Type>
					<Content><mba:out name="CARD_NO" object="cache" entity="CREDITCARDNO"/></Content>
					<Style>FBret_disp22</Style>
				</CARDNODISPLAY>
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
					<Content>New Limit</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<NEWLIMITDISPLAY>
					<Type>Display</Type>
					<Content><mba:out name="NEWLIMIT" object="cache" /></Content>
					<Style>FBret_disp22</Style>
				</NEWLIMITDISPLAY>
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
					<Content>Remarks</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<REMARK>
					<Type>Display</Type>
					<Content><mba:out name="REMARKS" object="cache" /></Content>
					<Style>FBret_disp22</Style>
				</REMARK>
			</List>
		</ComboList>
	</Combo5>

	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	<mba:authorization/>
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>


	 <c:set var="online"  value="${requestScope['UI_CACHE_MANAGER'].cache['CCL_ONLINE']}" />
	<c:set var="offline"  value="${requestScope['UI_CACHE_MANAGER'].cache['CCL_OFFLINE']}" />
	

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
	
</ChangeCreditCardlimit_Confirm>