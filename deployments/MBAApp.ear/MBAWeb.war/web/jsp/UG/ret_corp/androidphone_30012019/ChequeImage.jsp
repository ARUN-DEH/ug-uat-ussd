<%@ include file="CommonInclude.jsp" %>
<ChequeImage>

  
		<HeaderCustom>
                                <Type>Custom</Type>
                                <DataTypeName>PageHead</DataTypeName>
                                <Data>
                                                <Style1>FBHeadingLeft</Style1>             
                                                <Name>Cheque Image</Name>
                                                <HeadIndicator>Cheque Image</HeadIndicator>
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

	<Combo1>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Account No.</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<TextTo>
					<Type>Display</Type>
					<Content><mba:out name="ACCOUNT_ID" object="cache" entity="ACCOUNTID" /></Content>
					<Style>FBret_disp22</Style>
				</TextTo>
			</List>
		</ComboList>
	</Combo1>
	
	<Combo2>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Cheque No.</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<TextTo>
					<Type>Display</Type>
					<mba:choose>
						<mba:when test="${CHQ ne 'NA'}">
							<Content>${ValueObject3[CHQ].chequeNumber}</Content>
						</mba:when>
						<mba:otherwise>
							<Content>${CHEQUE_NUMBER}</Content>
						</mba:otherwise>
					</mba:choose>
					<Style>FBret_disp22</Style>
				</TextTo>
			</List>
		</ComboList>
	</Combo2>
	
	
	<DivDataType1>
		<Type>DIVStart</Type>
		<Style>fbCheques</Style>
		<Value>DivDataType1</Value>
	</DivDataType1>

	<Line>
		<Type>LineBreak</Type>
	</Line>
	
	<Image>
		<Type>Image</Type>
		 <ImgSrc>${IMG_URL};jsessionid=${dispatchsessionkey}?CMS_DOC_NAME=${CMSDOC_NAME}</ImgSrc>
		 <%--<ImgSrc>http://10.122.10.100:8080/MBAWeb/CMSDOC?CMS_DOC_NAME=CHQ_IMG</ImgSrc> --%>
		<AltText></AltText>
	</Image>
	
	<DivDataType>
		<Type>DIVEnd</Type>
	</DivDataType>
	
	<helpPage>
      <Type>HiddenDisplay</Type>
      <Content>ChequeImage</Content>
     </helpPage>
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>

</ChequeImage>