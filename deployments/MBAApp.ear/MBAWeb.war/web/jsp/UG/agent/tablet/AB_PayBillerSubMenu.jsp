<%@ include file="AB_IncludeImports.jsp"%>
<Viewcontainer id="AB_PayBillerSubMenu" supportedorientation= "all" stylesheet="AB_android_tablet_styles" bgimagesrc="background_db.png" >
  <!--  <Panel id="MainPanel" layout="vertical" sepspacing="0" styleclass="MainPanelStyle" > -->
		<mba:set var="title"><fmt:message key="HomePage.Pay.Biller"/></mba:set>
    	<jsp:include page="AB_Header.jsp" >
    		<jsp:param name="title" value="${title}"/>
    		<jsp:param name="isSubMenu" value="Y" />
		</jsp:include>   
	

 
            <Panel halign="center" id="LoginPanel" styleclass="Migration_P2">
            
                 <mba:set var="check1"><mbaParams:menuIdValue menuid="FT-BPA"/></mba:set>
                  <mba:set var="check2"><mbaParams:menuIdValue menuid="FT-BPC"/></mba:set>
                  <mba:set var="left" value="0"></mba:set>
           
            <mba:if test='${check1 eq "1"}'> 
	   	<mba:menuAccess menuid="FT-BPA">
			<Panel left="${left}" styleclass="Migration_P3" >
				<Button anchor="AB_PayBillerAcc2Acc" bgcolor="#E6E6E6" id="ML_LOGIN_Button" styleclass="BlockButtonStyle6_4_PB" type="button" value="account">
		        </Button>
			   <Label id="HeaderLabel112" styleclass="PanelLabelPB" >
						<fmt:message key="PayBiller.Acc2Acc"/>
				    </Label>
				    <Label id="HeaderLabel112" styleclass="PanelLabel_PB"  >
						<fmt:message key="PayBiller.Acc2Acc.Sub"/>
				     </Label>
			      <Image id="Headerimage1" styleclass="Panel_logo_PB" imagesrc="paybiller_icon1.png"  umeenabled="false" />
		</Panel>
		  <mba:set var="left" value="${left+307}"></mba:set>
		</mba:menuAccess>
		</mba:if>
		<mba:if test='${check2 eq "1"}'>
		<mba:menuAccess menuid="FT-BPC">
		<Panel sepspacing="0" left="${left}" styleclass="Migration_P3" >
						<Button anchor="AB_PayBillerCash2Acc" bgcolor="#E6E6E6" id="ML_LOGIN_Button" styleclass="BlockButtonStyle6_4_PB" type="button" value="account">
		           		 </Button>
			            <Label id="HeaderLabel112" styleclass="PanelLabelPB">
						<fmt:message key="PayBiller.Cash2Acc"/>
				    </Label>
				    <Label id="HeaderLabel112" styleclass="PanelLabel_PB">
						<fmt:message key="PayBiller.Cash2Acc.Sub"/>
				    </Label>
			             <Image id="Headerimage1" imagesrc="paybiller_icon2.png" styleclass="Panel_logo_PB" umeenabled="false" />
			             
		</Panel>     
		</mba:menuAccess>
		</mba:if>
		
	
		
	</Panel>
		

	
	
 			<!-- </Panel> -->
 		
 	
<mbaParams:mbparam/>
<mbaParams:sessionKey/>	
</Viewcontainer>

