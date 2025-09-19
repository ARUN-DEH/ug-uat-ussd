<%@ include file="CommonInclude.jsp" %>
<Android_MorePage>
<HeaderCustom>
	<Type>Custom</Type>

		<DataTypeName>PageHead</DataTypeName>

		<Data>

			<Style1>FBHeadingLeft</Style1>

			<Name>Favorites</Name>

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

			


			<Endflg>EndHere</Endflg>

			<Flg>N</Flg>


		</Data>

	</HeaderCustom>
	<mba:choose>
					<mba:when test="${ValueObject10 eq null}">
	 <Step1>
	                                                            <Type>Display</Type>
	                                                            <Content>No Favourites are added. Please use Favourites icon on screens to add most frequently used functions and list them here.</Content>
	                                                            <Style>BodyText</Style>
                        </Step1> 
                        
                        </mba:when>
        			<mba:otherwise>

   <mba:forEach items="${ValueObject10}" var="FavList" >
	<Arrow>
		<Type>Button</Type>
		<DisplayType>Button</DisplayType>
		<Value><mba:out value="${FavList.menuName}"/></Value>
		<Style>footertext2</Style>
		<OnClick><mba:out value="${FavList.androidURL}"/>&amp;<mba:out value="${FavList.params}"/>&amp;menuId=<mba:out value="${FavList.menuId}"/></OnClick>
		
		 <mba:choose>
		        <mba:when test="${FavList.params eq null}">
		        	<OnClick><mba:out value="${FavList.androidURL}"/>&amp;menuId=<mba:out value="${FavList.menuId}"/></OnClick>
		        </mba:when>
		        <mba:otherwise>
		        	<OnClick><mba:out value="${FavList.androidURL}"/>&amp;<mba:out value="${FavList.params}"/>&amp;menuId=<mba:out value="${FavList.menuId}"/></OnClick>
		        </mba:otherwise>
        	</mba:choose>
	</Arrow>
  </mba:forEach>
  
  </mba:otherwise>
        		</mba:choose>
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>	
	<mba:mbparam/>
</Android_MorePage>