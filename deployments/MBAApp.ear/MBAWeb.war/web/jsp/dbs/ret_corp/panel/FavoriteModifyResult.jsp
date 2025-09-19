<%@ include file="CommonInclude.jsp"%><Viewcontainer
	id="${favpagename}" pagetype="update"
	styleclass="clsFMBViewcontainer">
<Panel id="module_favorites_panel" styleclass="clsFMBFavPanel">
<mba:hook
	key="BUTTON|#document.FavoriteModifyResult.module_fav_panel.AddToFavorite"
	pageName="FavoriteModifyResult" />
</Panel>
<SessKey>
<mba:out name="SESSION_KEY" object="cache" />
</SessKey>
<mba:mbparam />
</Viewcontainer>