<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fmt"  uri="http://java.sun.com/jsp/jstl/fmt"  %>
<%@ taglib uri="/mbafns.tld" prefix="fn" %>
<fmt:setLocale value="${fn:getLangId(requestScope['UI_CACHE_MANAGER'])}"/>
<Android_ViewHoldingDetails>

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
			<!--


				<Himg3>faq_btn.png</Himg3> <Hlink3>NoPageLink</Hlink3>
			-->
			
			<mba:Help/>
			<Endflg>EndHere</Endflg>
			<Flg>Y</Flg>

		</Data>
	</HeaderCustom>




	<DivDataType1>
		<Type>DIVStart</Type>
		<Style>fbCheques</Style>
		<Value>DivDataType1</Value>
	</DivDataType1>


	<Rec1>
		<Column1>
			<Combo>
				<Type>Combo</Type>
				<Style>Jan_TableHead</Style>
				<Comlolist>
					<List>
						<ChkBoxCol>
							<Type>Display</Type>
							<Content>Holding Description</Content>
							<Style>test4</Style>
						</ChkBoxCol>
					</List>
					<List>
						<SimpleDispCol>
						<Type>Display</Type>
							<Content>Scrip Name</Content>
							<Style>test4</Style>
						</SimpleDispCol>
					</List>
					<List>
						<MultiLingCol>
							<Type>Display</Type>
							<Content>Quantity</Content>
							<Style>test4</Style>

						</MultiLingCol>
					</List>
					<List>
						<SimpleDispCol1>
						<Type>Display</Type>
							<Content>Market Price</Content>
							<Style>test4</Style>
						</SimpleDispCol1>
					</List>
					<List>
						<SimpleDispCol1>
							<Type>Display</Type>
							<Content>Market Value</Content>
							<Style>test4</Style>
						</SimpleDispCol1>
					</List>
				</Comlolist>
			</Combo>
		</Column1>
	</Rec1>

	<mba:forEach items="${ValueObject6}" var="holdingDetails">
	<Rec1>
		<Column1>
			<Combo>
				<Type>Combo</Type>
				<Style>FBWhite</Style>
				<Comlolist>
					<List>
						<ChkBoxCol>
							<Type>Display</Type>
							<Content><mba:out value="${holdingDetails.description}"/></Content>
							<Style>testDemat</Style>
							
						</ChkBoxCol>
					</List>
					<List>
						<SimpleDispCol>
							<Type>Display</Type>
							<Content><mba:out value="${holdingDetails.scripName}"/></Content>
							<Style>testDemat</Style>
						
						</SimpleDispCol>
					</List>
					<List>
						<SimpleDispCol1>
							<Type>Display</Type>
							<Content><fmt:formatNumber value="${holdingDetails.qty}"  maxFractionDigits="0"/></Content>
							<Style>testDemat</Style>
						
						</SimpleDispCol1>
					</List>

					<List>
						<SimpleDispCol1>
							<Type>Display</Type>
							<Content><mba:out value="${holdingDetails.mktPrice}"/></Content>
							<Style>testDemat</Style>
							
						</SimpleDispCol1>
					</List>
				<List>
						<abc>
							<Type>Display</Type>
							<Content><mba:out value="${holdingDetails.mktValue}"/></Content>
							<Style>ar17_Status_Column11</Style>
							
						</abc>
					</List>
				</Comlolist>
			</Combo>
		</Column1>
	</Rec1>
	</mba:forEach>
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBRetailComboStyle</Style>
		<ComboList>
			<List>
				<ButtonConfirm>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>OK</Value>
					<Style>FBGobuttonAcc</Style>
					<!--<OnClick>FBPayments_ViewIncoming_segments</OnClick>-->
					<OnClick>Android_AccountHome</OnClick>

				</ButtonConfirm>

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

</Android_ViewHoldingDetails>