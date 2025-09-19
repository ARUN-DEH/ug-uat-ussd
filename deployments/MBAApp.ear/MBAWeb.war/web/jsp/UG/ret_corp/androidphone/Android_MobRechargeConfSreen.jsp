<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
<c:set var="Service"  value="${requestScope['UI_CACHE_MANAGER'].cache['ServiceProvider']}" />
<c:set var="Mode"  value="${requestScope['UI_CACHE_MANAGER'].cache['RechargeMode']}" />
<c:set var="CCircle"  value="${requestScope['UI_CACHE_MANAGER'].cache['Circle']}" />
<c:set var="Account"  value="${requestScope['UI_CACHE_MANAGER'].cache['DEBIT_ACC']}" />
<c:set var="delim" value="|" scope="request"></c:set>
<Android_MobRechargeConfSreen>
	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Recharge mobile</Name>
			<HeadIndicator>Recharge mobile</HeadIndicator>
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
			<Himg3>faq_btn_105.png</Himg3>
			<Hlink3>NoPageLink</Hlink3>
			<Endflg>EndHere</Endflg>
			<Flg>Y</Flg>
		</Data>
	</HeaderCustom>
	<DivDataType>
		<Type>DIVStart</Type>
		<Style>akhil_fbSearchTransactiondiv</Style>
		<Value>DivDataType</Value>
	</DivDataType>
	<Combo1>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Mobile Number</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Mobno>
					<Type>Display</Type>
					<Content><mba:out name="Mobno" object="cache" /></Content>
					<Style>FBret_disp22</Style>
				</Mobno>
			</List>
		</ComboList>
	</Combo1>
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
					<Content>Service Provider</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>${fn:split(Service,delim)[0] } </Content>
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
					<Content>Recharge Mode</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>${fn:split(Mode,delim)[0] } </Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</Combo6>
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
					<Content>Debit Account</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>${fn:split(Account,delim)[0] } </Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</Combo3>
	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	<Combo9>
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
				<Account>
					<Type>Display</Type>
					<Content><mba:out name="HOME_CURRENCY" object="cache" />  <mba:out name="ENTRY_AMT" object="cache" /></Content>
					<Style>FBret_disp22</Style>
				</Account>
			</List>
		</ComboList>
	</Combo9>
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
	<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBRetailComboStyle</Style>
		<ComboList>
			<List>
				<CancelRq>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Cancel</Value>
					<Style>FBcancel_button</Style>
					<OnClick>Android_DashboardPage</OnClick>
				</CancelRq>
			</List>
			<List>
				<SubmitRecharge>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Submit</Value>
					<Style>FB_myFBSubmit</Style>
				</SubmitRecharge>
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
		<Content>Recharge Mobile2</Content>
	</HiddenHead>
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	<MB_TXN_TYPE>
		<Type>HiddenDisplay</Type>
		<Content>
			<mba:out name="MB_TXN_TYPE" object="cache" />
		</Content>
	</MB_TXN_TYPE>
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam />
	<Back>
		<Type>Custom</Type>
		<DataTypeName>CustomBack</DataTypeName>
		<Data>
			<BackRqd>Y</BackRqd>
		</Data>
	</Back>
</Android_MobRechargeConfSreen>