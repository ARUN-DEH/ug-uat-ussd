<%@ include file="CommonInclude.jsp" %>
<Android_Demat_CompanyOutputRq>

	<HeaderCustom>

		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>ISIN Look Up</Name>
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
			
			<Himg2>search.png</Himg2>
			<Hlink2>Search_Transactions</Hlink2>-->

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
							<Style>test4</Style>
						</ChkBoxCol>
					</List>
					<List>
						<SimpleDispCol>
						<Type>Display</Type>
							<Content>Company name</Content>
							<Style>test4</Style>
						</SimpleDispCol>
					</List>
					<List>
						<MultiLingCol>
							<Type>Display</Type>
							<Content>Scrip Name</Content>
							<Style>test4</Style>

						</MultiLingCol>
					</List>
					<List>
						<SimpleDispCol1>
						<Type>Display</Type>
							<Content>Face Value</Content>
							<Style>test4</Style>
						</SimpleDispCol1>
					</List>
					<List>
						<SimpleDispCol1>
							<Type>Display</Type>
							<Content>Status</Content>
							<Style>test4</Style>
						</SimpleDispCol1>
					</List>
				</Comlolist>
			</Combo>
		</Column1>
	</Rec1>

<mba:forEach items="${ValueObject7}" var="ISINInquiryVO">
	<Rec1>
		<Column1>
			<Combo>
				<Type>Combo</Type>
				<Style>FBWhite</Style>
				<Comlolist>
					<List>
						<ChkBoxCol>
							<Type>HyperlinkDisplay</Type>
							<Content><mba:out value="${ISINInquiryVO.isinNo}"/></Content>
							<Style>testDemat</Style>
							<URL>Android_Demat_CompanyOutputRq&amp;ISININPUTLK=<mba:out value="${ISINInquiryVO.isinNo}"/></URL>
						</ChkBoxCol>
					</List>
					<List>
						<SimpleDispCol>
							<Type>HyperlinkDisplay</Type>
							<Content><mba:out value="${ISINInquiryVO.compName}"/></Content>
							<Style>testDemat</Style>
							<URL>Android_Demat_CompanyOutputRq&amp;ISININPUTLK=<mba:out value="${ISINInquiryVO.isinNo}"/></URL>
						</SimpleDispCol>
					</List>
					<List>
						<SimpleDispCol1>
							<Type>HyperlinkDisplay</Type>
							<Content><mba:out value="${ISINInquiryVO.scripName}"/></Content>
							<Style>testDemat</Style>
							<URL>Android_Demat_CompanyOutputRq&amp;ISININPUTLK=<mba:out value="${ISINInquiryVO.isinNo}"/></URL>
						</SimpleDispCol1>
					</List>

                    <List>
						<SimpleDispCol1>
							<Type>HyperlinkDisplay</Type>
							<Content><mba:out value="${ISINInquiryVO.faceVal}"/></Content>
							<Style>testDemat</Style>
							<URL>Android_Demat_CompanyOutputRq&amp;ISININPUTLK=<mba:out value="${ISINInquiryVO.isinNo}"/></URL>
						</SimpleDispCol1>
					</List>
					<List>
						<SimpleDispCol1>
							<Type>HyperlinkDisplay</Type>
							<Content><mba:out value="${ISINInquiryVO.isinStatus}"/></Content>
							<Style>testDemat</Style>
							<URL>Android_Demat_CompanyOutputRq&amp;ISININPUTLK=<mba:out value="${ISINInquiryVO.isinNo}"/></URL>
						</SimpleDispCol1>
					</List>
				<List>
						<abc>
							<Type>HyperlinkDisplay</Type>
							<Content>></Content>
							<Style>JColumn77</Style>
							<URL>Android_Demat_CompanyOutputRq&amp;ISININPUTLK=<mba:out value="${ISINInquiryVO.isinNo}"/></URL>
						</abc>
					</List>
				</Comlolist>
			</Combo>
		</Column1>
	</Rec1>
</mba:forEach>	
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
</Android_Demat_CompanyOutputRq>