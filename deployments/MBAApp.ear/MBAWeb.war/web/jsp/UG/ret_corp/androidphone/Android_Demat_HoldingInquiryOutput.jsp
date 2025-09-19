<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fmt"  uri="http://java.sun.com/jsp/jstl/fmt"  %>
<%@ taglib uri="/mbafns.tld" prefix="fn" %>
<fmt:setLocale value="${fn:getLangId(requestScope['UI_CACHE_MANAGER'])}"/>
<Android_Demat_HoldingInquiryOutputRq>

	<HeaderCustom>

		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Holding Enquiry</Name>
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
			

			<Himg3>faq_btn.png</Himg3>
			<Hlink3>NoPageLink</Hlink3>
			
		<Himg2>search.png</Himg2>			
		<URL>Android_Demat_ISINLookupUrl</URL>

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
							<Content>ISIN</Content>
							<Style>HeadColumn11</Style>
						</ChkBoxCol>
					</List>
					<List>
						<SimpleDispCol>
							<Type>Display</Type>
							<Content>Company Name</Content>
							<Style>JheadColumn12</Style>
						</SimpleDispCol>
					</List>
					<List>
						<MultiLingCol>
							<Type>Display</Type>
							<Content>Quantity</Content>
							<Style>fbCR_DR</Style>

						</MultiLingCol>
					</List>
				

				</Comlolist>
			</Combo>
		</Column1>
	</Rec1>
 <mba:forEach items="${HOLDING_DETAILS}" var="holdingDetails">
	<Rec1>
		<Column1>
			<Combo>
				<Type>Combo</Type>
				<Style>FBRetailLocateWhite</Style>
				<Comlolist>
					<List>
						<ChkBoxCol>
							<Type>HyperlinkDisplay</Type>
							<Content><mba:out value="${holdingDetails.isin}"/></Content>
							<Style>Column11</Style>
							<URL>Android_Demat_CompanyOutputRq&amp;ISININPUTLK=<mba:out value="${holdingDetails.isin}"/></URL>
						</ChkBoxCol>
					</List>
					<List>
						<SimpleDispCol>
						<Type>HyperlinkDisplay</Type>
							<Content><mba:out value="${holdingDetails.description}"/></Content>
							<Style>Column11</Style>
							<URL>Android_Demat_CompanyOutputRq&amp;ISININPUTLK=<mba:out value="${holdingDetails.isin}"/></URL>
						</SimpleDispCol>
					</List>

					<List>
						<MultiLingCol>
						<Type>HyperlinkDisplay</Type>
							<Content><fmt:formatNumber value="${holdingDetails.qty}"  maxFractionDigits="0"/></Content>
							<Style>Column11</Style>
							<URL>Android_Demat_CompanyOutputRq&amp;ISININPUTLK=<mba:out value="${holdingDetails.isin}"/></URL>
						</MultiLingCol>
					</List>
				

				</Comlolist>
			</Combo>
		</Column1>
	</Rec1>
</mba:forEach>	
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	<Combo6>
		<Type>Combo</Type>
		<Style>FBretbuttonCombostyle</Style>
		<ComboList>
			<List>
				<Button>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>OK</Value>
					<Style>FBGobuttonAcc</Style>
					<OnClick>Android_AccountHome</OnClick>
				</Button>
			</List>
		</ComboList>
	</Combo6>
<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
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
<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam />
	<Back>
               <Type>Custom</Type>
				<DataTypeName>CustomBack</DataTypeName>
              <Data>
                        <BackRqd>Y</BackRqd>
                      
              </Data>        
    </Back>	
</Android_Demat_HoldingInquiryOutputRq>