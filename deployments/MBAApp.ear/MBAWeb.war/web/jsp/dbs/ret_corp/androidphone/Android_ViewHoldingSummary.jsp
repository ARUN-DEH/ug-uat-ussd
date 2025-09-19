<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fmt"  uri="http://java.sun.com/jsp/jstl/fmt"  %>
<%@ taglib uri="/mbafns.tld" prefix="fn" %>
<fmt:setLocale value="${fn:getLangId(requestScope['UI_CACHE_MANAGER'])}"/>
<Android_ViewHoldingSummary>

	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>View Holding</Name>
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
		<Style>Demat_ListView</Style>
		<ComboList>
			<List>
				<Combo3>
					<Type>Combo</Type>
					<Style>ListItem_style4_left_demat</Style>
					<ComboList>
						<List>
						<Text>
							<Type>Display</Type>
							<Content>Total Holding as on date </Content>
							

							
							<Style>Demat_left1</Style>
						</Text>
						</List>
						<List>
							<Text>
							<Type>Display</Type>
							<Content><mba:out name="HOLDING_AS_ON_DATE" object="cache"/></Content>
						    <Style>Demat_left1</Style>
						</Text>
						</List>
					</ComboList>
				</Combo3>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content><fmt:formatNumber value="${ValueObject10}"  maxFractionDigits="0"/>&#160;<mba:out name="CURRENCY" object="cache"/></Content>
					<Style>Demat_right</Style>
				</Text>
			</List>
		</ComboList>
	</Combo3>


	<!--  <Combo3>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Total Holding as on date <mba:out name="HOLDING_AS_ON_DATE" object="cache"/></Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content><mba:out name="TOTAL_VALUE" object="cache"/></Content>
					<Style>FBret_disp22_new</Style>
				</Text>
			</List>
		</ComboList>
	</Combo3>-->

	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	<lb>
		<Type>LineBreak</Type>
	</lb>
	<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBRetailComboStyle</Style>
		<ComboList>

			<List>
				<HoldingDetails>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>View Holding Details</Value>
					<Style>FB_myFBSubmit</Style>
					<OnClick>Android_ViewHoldingDetails</OnClick>
				</HoldingDetails>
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
</Android_ViewHoldingSummary>
