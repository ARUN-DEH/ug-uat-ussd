<%@ include file="AB_IncludeImports.jsp"%>
<Viewcontainer id="AB_ContactUs" stylesheet="AB_android_tablet_styles" bgimagesrc="background_db.png"  >
 	
 	<mba:set var="title"><fmt:message key="HomePage.Contact.Us"/></mba:set>
    <jsp:include page="AB_Header.jsp" >
    	<jsp:param name="title" value="${title}"/>
    	<jsp:param name="isSubMenu" value="Y" />
	</jsp:include>
	
	<Panel id="LoginPanel" styleclass="PanelStyle_cashtovoucher" sepspacing="0" >
		
		<Panel id="LoginPanel" sepspacing="0" styleclass="TransactionPanelStyle123">
		
			<Panel id="LPanel" styleclass="TransactionPanelStyle_WM">
				<Label id="HeaderLabel112" styleclass="HelpPageLabel">
					<fmt:message key="Contact.Us"/>
                </Label>
        	</Panel>
        	
        	<%@ include file="AB_Error.jsp"%>
        	        	
        	 <Panel halign="center" id="LoginPanel" layout="vertical" top="100"  sepspacing="0" styleclass="form_details_contactus"  >       	
      			
      			<mba:forEach items="${ValueObject7}" var="cntct">
					<mba:if test="${cntct.name eq 'phone'}">
						<mba:set var="phone"><mba:out value="${cntct.description}"/></mba:set>
					</mba:if>
					<mba:if test="${cntct.name eq 'email'}">
						<mba:set var="email"><mba:out value="${cntct.description}"/></mba:set>
					</mba:if>
				</mba:forEach>
      			
				
				<Panel height="50" layout="horizontal" >
					<Label styleclass="Label_Components" id="Cnt_lbl2" >
						<fmt:message key="Contact.Cnt.No"/>
                	</Label>
               		<Label styleclass="Label_Components" id="Cnt_lbl3" >
						<mba:out value="${phone}"/>
                	</Label>
                </Panel>
				
				<Panel height="50" layout="horizontal">
					<Label styleclass="Label_Components" id="Cnt_lbl4" >
						<fmt:message key="Contact.Email"/>
                	</Label>
               		<Label styleclass="Label_Components" id="Cnt_lbl5" >
						<mba:out value="${email}"/>
                	</Label>
                </Panel>
			</Panel>
			
			<!--
			<Panel sepspacing="15"  left="45%" id="Button_Panel" top="85%">
		        <Button value="Ok"  id="OKButton" styleclass="Button_Ok"  type="submit">
			        <fmt:message key="Button.OK"/>
			    </Button>
		    </Panel>
		-->
		</Panel>
	</Panel>
 	<mbaParams:mbparam/>
	<mbaParams:sessionKey/>		
</Viewcontainer>
