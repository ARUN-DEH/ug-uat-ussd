<%@ include file="CommonInclude.jsp" %>
<Android_CompleteTxnResults>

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
			<Link2>NoPageLink</Link2>

			<Icon3>sale_normal.png</Icon3>
			<Link3>NoPageLink</Link3>

			<Icon4>favourite_normal.png</Icon4>
			<Link4>NoPageLink</Link4>

			<Icon5>preferences_normal.png</Icon5>
			<Link5>NoPageLink</Link5>

			<Himg1>More_icon.png</Himg1>
			<Hlink1>NoPageLink</Hlink1>

			<Himg2>search.png</Himg2>
			<Hlink2>Android_ViewCompleteTxnDateCriteria</Hlink2>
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

<mba:forEach items="${ValueObject3}" var="txnRecords" varStatus="position">
	<Rec1>
		<Column1>
			<Combo>
				<Type>Combo</Type>
				<Style>FBRetailLocateWhite</Style>
				<Comlolist>
					<List>
						<DateCol>
							<Type>HyperlinkDisplay</Type>
							<Content><mba:out value="${txnRecords.txnDate}"/></Content>
							<Style>Column11</Style>
							<URL>Android_IncompleteCompleteTxnDetails&amp;position=${position.index}</URL>
						</DateCol>
					</List>
					<List>
						<AmountCol>
							<Type>HyperlinkDisplay</Type>
							<Content><mba:out value="${txnRecords.amountWithCurr}"/></Content>
							<Style>Column11</Style>
							<URL>Android_IncompleteCompleteTxnDetails&amp;position=${position.index}</URL>
						</AmountCol>
					</List>
					<List>
						<StatusCol>
							<Type>HyperlinkDisplay</Type>
							<Content><mba:out value="${txnRecords.txnStatus}"/></Content>
							<Style>Column11</Style>
							<URL>Android_IncompleteCompleteTxnDetails&amp;position=${position.index}</URL>
						</StatusCol>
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

</Android_CompleteTxnResults>
