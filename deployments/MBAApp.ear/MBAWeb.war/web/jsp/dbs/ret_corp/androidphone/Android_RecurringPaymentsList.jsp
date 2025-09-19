<%@ include file="CommonInclude.jsp" %>
<Android_RecurringPaymentsList>

	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>View Payment Details</Name>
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
							<Style>HeadColumn11</Style>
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
							<Style>HColumn15</Style>
						</SimpleDispCol1>
					</List>
				</Comlolist>
			</Combo>
		</Column1>
	</Rec1>
	
	<mba:forEach items="${ValueObject3}" var="payment" varStatus="position">

	<Rec1>
		<Column1>
			<Combo>
				<Type>Combo</Type>
				<Style>FBRetailLocateWhite</Style>
				<Comlolist>
					<ReferenceId>
					<Type>HyperlinkDisplay</Type>
					<!--1024 recon start-->
					<mba:choose>
					<mba:when test="${payment.hostReferenceNumber ne ''}">
					<Content><mba:out value="${payment.hostReferenceNumber}" /></Content>
					</mba:when>
					<mba:otherwise>
					<Content><mba:out value="${payment.referenceId}"/></Content>
					</mba:otherwise>
					
					</mba:choose>
					<!--1024 recon end-->
					<Style>Column11</Style>
					<URL>AndroidRecurringPaymentDetailURLRq&amp;position=${position.index}</URL>
					</ReferenceId>
					<List>
						<Text>
							<Type>HyperlinkDisplay</Type>
							<Content><mba:out value="${payment.transactionDate}"/></Content>
							<Style>Column11</Style>
							<URL>AndroidRecurringPaymentDetailURLRq&amp;position=${position.index}</URL>
						</Text>
					</List>
					<List>
						<Text>
							<Type>HyperlinkDisplay</Type>
							<Content><mba:out value="${payment.totalAmount}"/> <mba:out value="${payment.transactionCurrency}"/></Content>
							<Style>Column11</Style>
							<URL>AndroidRecurringPaymentDetailURLRq&amp;position=${position.index}</URL>
						</Text>
					</List>
					<List>
						<Text>
							<Type>HyperlinkDisplay</Type>
							<Content><mba:out value="${payment.transactionStatusDescription}"/></Content>
							<Style>Column11</Style>
							<URL>AndroidRecurringPaymentDetailURLRq&amp;position=${position.index}</URL>
						</Text>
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
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam />
	<Back>
		<Type>Custom</Type>
		<DataTypeName>CustomBack</DataTypeName>
		<Data>
			<BackRqd>Y</BackRqd>
		</Data>
	</Back>
</Android_RecurringPaymentsList>