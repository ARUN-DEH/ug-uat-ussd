<%@ include file="CommonInclude.jsp" %>
<Android_ViewSingleTransferList>

	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>View Transfer Details</Name>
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

			<!--<Himg3>faq_btn.png</Himg3>
			<Hlink3>NoPageLink</Hlink3>-->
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
					<ReferenceIdCol>
							<Type>Display</Type>
							<Content>Reference Id</Content>
							<Style>fbCR_DR_Left</Style>
						</ReferenceIdCol>
					<List>
						<ChkBoxCol>
							<Type>Display</Type>
							<Content>Date</Content>
							<Style>HeadColumn11_new</Style>
						</ChkBoxCol>
					</List>
					<List>
						<SimpleDispCol>
							<Type>Display</Type>
							<Content>Amount</Content>
							<Style>JheadColumn12</Style>
						</SimpleDispCol>
					</List>
					<List>
						<SimpleDispCol1>
							<Type>Display</Type>
							<Content>Status</Content>
							<Style>fbCR_DR_Left</Style>
						</SimpleDispCol1>
					</List>

				</Comlolist>
			</Combo>
		</Column1>
	</Rec1>

	<mba:forEach items="${ValueObject3}" var="transferList" varStatus="position">
	
	<Rec1>
		<Column1>
			<Combo>
				<Type>Combo</Type>
				<Style>FBRetailLocateWhite</Style>
				<Comlolist>
					<ReferenceId>
					<Type>HyperlinkDisplay</Type>
					<Content><mba:out value="${transferList.referenceId}"/></Content>
					<Style>Column11</Style>
					<URL>Android_ViewSingleTransferDetails&amp;position=${position.index}</URL>
					</ReferenceId>
					<List>
						<NEXT_ON>
							<Type>HyperlinkDisplay</Type>
							<Content><mba:out value="${transferList.transactionDate}"/></Content>
							<Style>Column11</Style>
							<URL>Android_ViewSingleTransferDetails&amp;position=${position.index}</URL>
						</NEXT_ON>
					</List>
					<List>
						<AMOUNT>
							<Type>HyperlinkDisplay</Type>
							<Content><mba:out value="${transferList.totalAmount}"/> <mba:out value="${transferList.transactionCurrency}"/></Content>
							<Style>Column11</Style>
							<URL>Android_ViewSingleTransferDetails&amp;position=${position.index}</URL>
						</AMOUNT>
					</List>
					<List>
						<STATUS>
							<Type>HyperlinkDisplay</Type>
							<Content><mba:out value="${transferList.transactionStatusDescription}"/></Content>
							<Style>Column11</Style>
							<URL>Android_ViewSingleTransferDetails&amp;position=${position.index}</URL>
						</STATUS>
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

	<lb>
		<Type>LineBreak</Type>
	</lb>

	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
	<Back>
		<Type>Custom</Type>
		<DataTypeName>CustomBack</DataTypeName>
		<Data>
			<BackRqd>Y</BackRqd>
		</Data>
	</Back>	
</Android_ViewSingleTransferList>