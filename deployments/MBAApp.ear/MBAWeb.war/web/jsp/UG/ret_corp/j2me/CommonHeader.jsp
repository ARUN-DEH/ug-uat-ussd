
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<mba:cget var="uname" name="USERALIASNAME" />
<mba:cget var="pname" name="CURRENTPROFILELABEL" />

<c:choose>
	<c:when test="${fn:contains(uname, 'null')}">
		<Header></Header>
	</c:when>
	<c:otherwise>
		<Header>
			<Type>Combo</Type>
			<ComboList>
				<List>
					<WelcomeNote>
						<Type>Display</Type>
							<Content><mba:out value="${pname}"/></Content>
						<Style>userNameStyle</Style>
					</WelcomeNote>
				</List>
	
				<List>
					<Space1>
						<Type>Space</Type>
						<Value>&amp;#32;</Value>
					</Space1>
				</List>
	
				<List>
					<CurrentProfileDisp><mba:out value="${uname}"/></CurrentProfileDisp>
				</List>
			</ComboList>
		</Header>
	</c:otherwise>
</c:choose>



