<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
<%@ taglib prefix="mbafn"  uri="/mbafns.tld"  %>
<%@ taglib prefix="fmt"  uri="http://java.sun.com/jsp/jstl/fmt"  %>
<fmt:setLocale value="${mbafn:getLangId(requestScope['UI_CACHE_MANAGER'])}"/>
<fmt:setBundle basename="conf.addbillermessages"  var="addbillermessages" />
<fmt:message bundle="${addbillermessages}" key="search.notfound" var="notfoundmessage"></fmt:message>
<c:choose>
	<c:when test="${param.searchName!=null and fn:length(param.searchName)!=0}">
	
	<c:set var="roottag" value="Android_AddNewBillerSearch" scope="request"></c:set>
	</c:when>
	<c:otherwise>
	<c:set var="roottag" value="Android_AddNewBillerInit"  scope="request"></c:set>
	</c:otherwise>
</c:choose>
<${roottag }>

	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Biller List</Name>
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


			<Icon5>preferences_normal.png</Icon5>
			<Link5>NoPageLink</Link5>

			<Himg1>More_icon.png</Himg1>
			<Hlink1>NoPageLink</Hlink1>
<mba:favorite/>
			<mba:Help/>
			
			<!--<Himg3>faq_btn.png</Himg3>
			<Hlink3>NoPageLink</Hlink3>-->

			<Endflg>EndHere</Endflg>
			<Flg>Y</Flg>

		</Data>
	</HeaderCustom>
	<!-- New -->
	
	<DivDataType>
		<Type>DIVStart</Type>
		<Style>akhil_fbSearchTransactiondiv1</Style>
		<Value>DivDataType</Value>
	</DivDataType>

	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	<c:if test="${roottag=='Android_AddNewBillerInit'}">
	<Combo2>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<searchName>
					<Type>Text</Type>
					<Title></Title>
					<Rqd>True</Rqd>
					<PlaceHolder>Name</PlaceHolder>
					<Value>${param.searchName }</Value>
					<Style>Actext3</Style>
				</searchName>
			</List>

			<List>
				<Search>
					<Type>Button</Type>
					<DisplayType>Image</DisplayType>
					<Target Action="Submit"></Target>
					<Value>Login</Value>
					<ImgSrc>search.png</ImgSrc>
					<DisplayStyle>IMG</DisplayStyle>
					<Style>NextButtonStyle</Style>					 
				</Search>
			</List>
		</ComboList>
	</Combo2>
	</c:if>
	
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>

	<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	</DivDataType>

	<ListViews>
		<Type>ListView</Type>
		<Style>MainListStyle</Style>
		<List>
		<c:set var="count" value="0" />
		<c:set var="biller" value="null" />		
	<c:forEach items="${ValueObject5}"  var="billerOriginal" varStatus="i" >
	
			<c:choose>
				<c:when test="${param.searchName ne null && fn:length(param.searchName)>0}">
					<c:if test="${fn:contains(fn:toLowerCase(billerOriginal.name),fn:toLowerCase(param.searchName))}">
						<c:set var="biller" value="${billerOriginal}">
						</c:set>
					</c:if>
				</c:when>
				<c:otherwise>
					<c:set var="biller" value="${billerOriginal}">
					</c:set>
				</c:otherwise>
			</c:choose>
	<c:if test="${biller!='null'}">
	<c:set var="count" value="1" />
	
		<ListItem2>
					<ListContent>
					<Combo1>
						<Type>Combo</Type>
						<Style>ListItem_style1</Style>
						<ComboList>

							<List>
								<Combo1>
									<Type>Combo</Type>
									<Style>ListItem_style4_left_105_85</Style>
									<ComboList>

										<List>
											<Price>
												<Type>Display</Type>
												<Content>${biller.name }</Content>
												<Style>ListItemTextStyle1</Style>
										
											</Price>
										</List>
										<List>
											<Biller_Desc>
												<Type>Display</Type>
												<Content>${biller.billerDesc }</Content>
												<Style>ListItemTextStyle1</Style>
												
											</Biller_Desc>
										</List>

									</ComboList>
								</Combo1>
							</List>
							<List>
								<Combo1>
									<Type>Combo</Type>
									<Style>ListItem_style4_right_3B</Style>
									<ComboList>
										<List>
											<Image1>
												<Type>Image</Type>
												<ImgSrc>naarrowdown.png</ImgSrc>
												<AltText>Image</AltText>
												<DisplayStyle>IMG</DisplayStyle>
												<Style>ListItemTextStyleRight_3B</Style>
											</Image1>
										</List>
									</ComboList>
								</Combo1>
							</List>
						</ComboList>
					</Combo1>
				</ListContent>
				
				<TargetUrl>${roottag}&amp;DetailsEntry=DetailsEntry&amp;BILLER_INDEX=${i.index}</TargetUrl>
			</ListItem2>
			</c:if>
			<c:set var="biller" value="null"   />
	</c:forEach>			
			
		</List>
	</ListViews>
	<c:if test="${count=='0'}">
		<Android_Error>
		      <abc>
		            <Type>Custom</Type>
		            <DataTypeName>ErrorMessages</DataTypeName>
		            <Data>
		            <Message>${notfoundmessage }</Message>   
		            <Style></Style>
		            <Button>Ok</Button>                 
					<Style></Style>
		            </Data>
		      </abc>		      
		</Android_Error>

	
	</c:if>
	<Line>
		<Type>LineBreak</Type>
	</Line>
	<Line>
		<Type>LineBreak</Type>
	</Line>
	

	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
	
<Back>
               <Type>Custom</Type>
				<DataTypeName>CustomBack</DataTypeName>
              <Data>
                        <BackRqd>Y</BackRqd>
              </Data>        
    </Back>

</${roottag }>

