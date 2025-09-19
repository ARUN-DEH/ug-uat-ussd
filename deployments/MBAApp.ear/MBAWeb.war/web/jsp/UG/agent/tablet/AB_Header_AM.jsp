<%@ include file="AB_IncludeImports.jsp" %>
<Panel id="HeaderPanel"  styleclass="HeaderPanelStyle">
    <Image id="logo_left" imagesrc="finacle_logo.png" left="20" valign="middle" umeenabled="false"  />		
	<%-- <Label id="logo_name" left="70"  valign="middle" styleclass="FinacleHeader"><fmt:message key="Bank.Name"/></Label> --%>
	<Image id="logo_pipe" left="160"  valign="middle"  imagesrc="pipe.png" styleclass="FinacleLogoStyle_pipe" umeenabled="false" />
	<Label id="HeaderLabel112"  fontsize="20" fontcolor="#68A8CD" left="180"  valign="middle" ><fmt:message key="Product.Name"/></Label>						
	<Button anchor="AB_LogOut" id="ML_LOGIN_Button" styleclass="LogoutButtonStyle" imagesrc="logout.png" halign="right"  valign="middle"  type="button" value="Login" marginright="10"></Button>		
</Panel>

<Panel bgcolor="#FFFFFF" id="welcomePanel" sepspacing="0" top="8%" styleclass="SubHeaderPanelStyle"  >
    <Label left="1%"  id="HeaderLabel112" styleclass="SubHeaderLabel" valign="middle">
	   <mba:out value="${param.title}"/>
    </Label>
    <mba:if test="${param.isSubMenu eq 'Y'}">
	<Panel  left="89%" valign="middle" >
	    <Button anchor="AB_HomePage" type="button" id="ML_HOME_Button" imagesrc="home.png" valign="middle" value="AB_Homepage">
	    </Button>
    </Panel> 
	</mba:if>		
</Panel>


		

