<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
<Android_listStatus>
		<HeaderCustom>
                                <Type>Custom</Type>
                                <DataTypeName>PageHead</DataTypeName>
                                <Data>
                                                <Style1>FBHeadingLeft</Style1>             
                                                <Name>Cheques Inquiry</Name>
                                                <HeadIndicator>Cheques Inquiry</HeadIndicator>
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
                                                <!--<Himg3>faq_btn.png</Himg3>
                                                <Hlink3>NoPageLink</Hlink3>-->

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
						<SimpleDispCol>
							<Type>Display</Type>
							<Content>Cheque Number</Content>
							<Style>ChequeNumberHeader</Style>
						</SimpleDispCol>
					</List>
					
					<List>
						<SimpleDispCol1>
							<Type>Display</Type>
							<Content>Status</Content>
							<Style>ChequeStatusHeader</Style>
						</SimpleDispCol1>
					</List>

				</Comlolist>
			</Combo>
		</Column1>
	</Rec1>
	
<mba:forEach items="${ValueObject3}" var="chequeLeaf" varStatus="loop">
	<Rec1>
		<Column1>
			<Combo>
				<Type>Combo</Type>
				<Style>${loop.index % 2 == 0 ? 'FBRetailLocateWhite' : 'FBRetailLocateGreydisp_last'}</Style>
				<Comlolist>
					<List>
						<SimpleDispCol>
							<Type>Display</Type>
							<Content><mba:out value="${chequeLeaf.chequeNumber}"/></Content>
							<Style>ChequeNumberColumn</Style>
						</SimpleDispCol>
					</List>

					<List>
						<SimpleDispCol1>
							<Type>Display</Type>
							<Content><mba:out value="${chequeLeaf.status}"/></Content>
							<Style>ChequeStatusColumn</Style>
						</SimpleDispCol1>
					</List>
					
					   <mba:fpmtc property="CHQ_STATUS_IMG" fileName="mBanking.properties"/> 
					    
					<mba:choose>
						<mba:when test="${chequeLeaf.statusCode eq  CHQ_STATUS_IMG }">
							<mba:menuAccess menuid="CMSDS">
								<List>
									<ImageLink1>
										<Type>ImageLink</Type>
										<ImgSrc>d_cheques.png</ImgSrc>
										<AltText></AltText>
										<DisplayStyle>IMG</DisplayStyle>
										<URL>ChequeImage&amp;CHQ=${loop.index}</URL>
									</ImageLink1>
								</List>
							</mba:menuAccess>
						</mba:when>
					</mba:choose>
				</Comlolist>
			</Combo>
		</Column1>
	</Rec1>
	</mba:forEach>
		
		<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType1</Value>
	</DivDataType>
	<mba:fpmtc property="IMG_URL" fileName="mBanking.properties"/>
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>		
	<mba:mbparam/>
		<Back>
			<Type>Custom</Type>
			<DataTypeName>CustomBack</DataTypeName>
			<Data>
				<BackRqd>Y</BackRqd>
			</Data>
	</Back>

</Android_listStatus>