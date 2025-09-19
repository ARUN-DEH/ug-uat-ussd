<%@ include file="CommonInclude.jsp" %>
<EStatementDownload>
	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>EStatement download</Name>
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
	
	<LineBreak1>
		<Type>Line</Type>
		<Style>clsLine</Style>
	</LineBreak1>

	<LineBreak1>
		<Type>Line</Type>
		<Style>clsLine</Style>
	</LineBreak1>

	
	
	<Rec1>
		<Column1>
			<Combo>
				<Type>Combo</Type>
				<Style>Jan_TableHead</Style>
				<Comlolist>
					<ReferenceIdCol>
							<Type>Display</Type>
							<Content>Statement Name</Content>
							<Style>fbCR_DR_Left</Style>
						</ReferenceIdCol>
					<List>
						<ChkBoxCol>
							<Type>Display</Type>
							<Content>From Date</Content>
							<Style>HeadColumn11_new</Style>
						</ChkBoxCol>
					</List>
					<List>
						<SimpleDispCol>
							<Type>Display</Type>
							<Content>To Date</Content>
							<Style>JheadColumn12</Style>
						</SimpleDispCol>
					</List>

				</Comlolist>
			</Combo>
		</Column1>
	</Rec1>
	
	<mba:forEach items="${ValueObject4}" var="eStatements" varStatus="position">
	
	<Rec1>
		<Column1>
			<Combo>
				<Type>Combo</Type>
				<Style>FBRetailLocateWhite</Style>
				<Comlolist>
					<ReferenceId>
					<Type>HyperlinkDisplay</Type>
					<Content><mba:out value="${eStatements.fileName}"/></Content>
					<Style>Column11</Style>
				<URL>EStatementDownloadSuccess&amp;fileObjectID=<mba:out value="${eStatements.objectId}" />&amp;File_Name=<mba:out value="${position.index}" /></URL>
					</ReferenceId>
					<List>
						<NEXT_ON>
							<Type>Display</Type>
							<Content><mba:out value="${eStatements.stmtFromDate}"/></Content>
							<Style>Column11</Style>
						
						</NEXT_ON>
					</List>
					<List>
						<AMOUNT>
							<Type>Display</Type>
							<Content><mba:out value="${eStatements.stmtToDate}"/></Content>
							<Style>Column11</Style>
							
						</AMOUNT>
					</List>
					
					
				</Comlolist>
			</Combo>
		</Column1>
	</Rec1>

	</mba:forEach>

	


	<Line5>
		<Type>LineBreak</Type>
	</Line5>





	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	
<mba:mbparam/>

    
</EStatementDownload>
