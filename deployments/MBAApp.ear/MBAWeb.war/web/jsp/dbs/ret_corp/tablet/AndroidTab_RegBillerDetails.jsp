<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_RegBillerDetails" layout="vertical" bgimagesrc="fb_login_bg.png" sepspacing="0" pagetype="update">

	

				<!-- Right Panel bottom -->
		<%@ include file="AndroidTab_BillerDetailsView_.jsp" %>

	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam />

</Viewcontainer>