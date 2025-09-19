<%@ include file="CommonInclude.jsp"%>
{

"MasterList": [
			<mba:choose>
				<mba:otherwise>
					<mba:forEach items="${MASTERLIST}" var="fav"  varStatus="FavPosition">					
					<mba:choose>					
					<mba:when test='${FavPosition.last}'>
					{			
						"MenuId": "<mba:out value="${fav.code}" />",
						"MenuDesc":"<mba:out value="${fav.description}"/>"
					}
					</mba:when>
					<mba:otherwise>
					{			
						"MenuId": "<mba:out value="${fav.code}" />",
						"MenuDesc":"<mba:out value="${fav.description}"/>"
						
					},
					</mba:otherwise>
					</mba:choose>
					</mba:forEach>
				</mba:otherwise>
				</mba:choose>
			],
			
			
			"FavoriteList": [
			<mba:choose>
				<mba:otherwise>
					<mba:forEach items="${FAVLIST}" var="favList"  varStatus="favListPosition">					
					<mba:choose>					
					<mba:when test='${favListPosition.last}'>
					{			
						"MenuId": "<mba:out value="${favList.code}" />",
						"MenuDesc":"<mba:out value="${favList.description}"/>"
					}
					</mba:when>
					<mba:otherwise>
					{			
						"MenuId": "<mba:out value="${favList.code}" />",
						"MenuDesc":"<mba:out value="${favList.description}"/>"
						
					},
					</mba:otherwise>
					</mba:choose>
					</mba:forEach>
				</mba:otherwise>
				</mba:choose>
			],

"sessKey":"<mba:out name="SESSION_KEY" object="cache" />",
"mbParam":"<mba:mbparam />"
 
  }
