<%@ include file="CommonInclude.jsp" %>
<FavoritesMenu>
	<Combo1>
		<Type>Combo</Type>
		<Style>headerBarText</Style>
		<ComboList>
			<List>
					<__BACK__>
				<Type>Button</Type>
				<Value>Back</Value>
				<Style></Style>
				<ScaleFactor>.2</ScaleFactor>
			    <DisplayType>Submit</DisplayType>
				<ValidationEnabled>False</ValidationEnabled>
				</__BACK__>
			</List>

			<List>
				<Step1>
					<Type>Display</Type>
					<Content>Favorites Menu</Content>
					<Style>headerText</Style>
				</Step1>
			</List>
				<List>
				<LogOut>
					<Type>Button</Type>
					<BtnValue></BtnValue>
					<Value>Logout</Value>
					<ScaleFactor>.2</ScaleFactor>
					<Style>btnLogOut</Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</LogOut>
					
			</List>
			<List>
				<__HOME__>
					<Type>Button</Type>
					<BtnValue></BtnValue>
					<Value>Home</Value>
					<ScaleFactor>.2</ScaleFactor>
					<Style>btnHome</Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</__HOME__>
			</List>
	
		</ComboList>
	</Combo1>
	
	<mba:choose>
				<mba:when test="${ValueObject10 eq null}">
				    <Step1>
				                                                            <Type>Display</Type>
				                                                            <Content>No Favourites are added. Please use Favourites icon on screens to add most frequently used functions and list them here. </Content>
				                                                            <Style>BodyText</Style>
                        		</Step1> 
                        		</mba:when>
        			<mba:otherwise>
	<mba:forEach items="${ValueObject10}" var="FavList" >
	<MBMenuList>
			<Type>HyperlinkDisplay</Type>
			<Content><mba:out value="${FavList.menuName}"/></Content>
			<Style>MainMenuStyle</Style>
			<mba:choose>
				<mba:when test="${FavList.params eq null}">
					<mba:url><mba:out value="${FavList.browserURL}"/>&amp;menuId=<mba:out value="${FavList.menuId}"/></mba:url>
			 	</mba:when>
        			<mba:otherwise>
        				<mba:url><mba:out value="${FavList.browserURL}"/>&amp;<mba:out value="${FavList.params}"/>&amp;menuId=<mba:out value="${FavList.menuId}"/></mba:url>
	 			</mba:otherwise>
        		</mba:choose>
	</MBMenuList>
		</mba:forEach>
		</mba:otherwise>
        		</mba:choose>
		<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
		<mba:mbparam/>
		
</FavoritesMenu>