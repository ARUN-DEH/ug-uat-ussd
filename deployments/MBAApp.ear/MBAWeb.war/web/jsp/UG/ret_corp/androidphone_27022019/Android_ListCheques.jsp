<%@ include file="CommonInclude.jsp" %>
<Android_ListCheques>
  
	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Style2>Cheques Inquiry</Style2>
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
			<mba:favorite/>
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
					<List>
						<ChkBoxCol>
							<Type>Display</Type>
							<Content>Cheque Starting No</Content>
							<Style>FBColumn11</Style>
							<URL>FBChequesInqStatus</URL>
						</ChkBoxCol>
					</List>
					<List>
						<SimpleDispCol>
							<Type>Display</Type>
							<Content>Number Of Leaves</Content>
								<URL>FBChequesInqStatus</URL>
							<Style>FBJColumn12</Style>
						</SimpleDispCol>
					</List>
					
					<List>
						<SimpleDispCol1>
							<Type>Display</Type>
							<Content></Content>
								
							<Style>arrowDisplay</Style>
						</SimpleDispCol1>
					</List>

				</Comlolist>
			</Combo>
		</Column1>
	</Rec1>
<mba:forEach items="${ValueObject2}" var="cheque" varStatus="loop">

	<Rec1>
		<Column1>
			<Combo>
				<Type>Combo</Type>
				<Style>${loop.index % 2 == 0 ? 'FBRetailLocateWhite' : 'FBRetailLocateGreydisp_last'}</Style>
				<Comlolist>
				
					<List>
						<ChkBoxCol>
							<Type>HyperlinkDisplay</Type>
							 
						   <Content><mba:out value="${cheque.chequeStartingNumber}"/></Content>
						
							<URL>Android_ChequeLeavesStatus&amp;chequeStartingNumber=<mba:out value="${cheque.chequeStartingNumber}"/>&amp;numberOfLeaves=<mba:out value="${cheque.numberOfLeaves}"/></URL>
							<Style>FBCheqno</Style>
						</ChkBoxCol>
					</List>
					
					<List>
						<SimpleDispCol>
							<Type>HyperlinkDisplay</Type>
							
						<Content><mba:out value="${cheque.numberOfLeaves}"/></Content>
						
							<URL>Android_ChequeLeavesStatus&amp;chequeStartingNumber=<mba:out value="${cheque.chequeStartingNumber}"/>&amp;numberOfLeaves=<mba:out value="${cheque.numberOfLeaves}"/></URL>
							<Style>FBleaves</Style>
						</SimpleDispCol>
					</List>

					<List>
						<SimpleDispCol1>
							<Type>HyperlinkDisplay</Type>
							<Content>></Content>
							<URL>Android_ChequeLeavesStatus&amp;chequeStartingNumber=<mba:out value="${cheque.chequeStartingNumber}"/>&amp;numberOfLeaves=<mba:out value="${cheque.numberOfLeaves}"/></URL>								
							<Style>arrowDisplay</Style>
						</SimpleDispCol1>
					</List>

				</Comlolist>
			</Combo>
		</Column1>
	</Rec1>


</mba:forEach>
	<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType1</Value>
	</DivDataType>
	
<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
<mba:mbparam/>
	<Back>
		<Type>Custom</Type>
		<DataTypeName>CustomBack</DataTypeName>
		<Data>
			<BackRqd>Y</BackRqd>
		</Data>
	</Back>
</Android_ListCheques>