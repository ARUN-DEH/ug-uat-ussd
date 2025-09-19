<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fmt"  uri="http://java.sun.com/jsp/jstl/fmt"  %>
<%@ taglib uri="/mbafns.tld" prefix="fn" %>

<Viewcontainer id="AndroidTab_DematViewHoldDisplay" layout="vertical" bgimagesrc="fb_login_bg.png" sepspacing="0" pagetype="update">
		
		
				 <!-- Right Panel bottom -->
				<Panel id="AcOpdet_PNL_Workflow" styleclass="AcOpMini_PNLsty_Workflow"  layout="vertical" sepspacing="0" vscrollable="true" >
				
				
					<Panel id="AcOpdet_PNL_Help" styleclass="HelpImg_PNL_generic" >
						<mba:Help/>
					</Panel>
					
				    <Label styleclass="BP_Label_right_demattxnstatus" >
					<mba:message key="DematViewHold.TotalholdLabel"/>
						</Label>
		
					<Panel styleclass="TwoColumn_LBL_generic"  >
						<Label styleclass="ACop_LBL_accDetleft"><mba:out name="HOLDING_AS_ON_DATE" object="cache"/></Label>
						<Label styleclass="ACop_LBL_accDetright"><mba:out name="TOTAL_VALUE" object="cache"/>&#160;<mba:out name="CURRENCY" object="cache"/></Label>
					</Panel>
			  
			  		<Panel styleclass="AcDem_PNL_OKBtn"  >
						<Button id="AcDemdet_BTN_ViewHold" name="AcDemdet_BTN_ViewHold" type="button" value="Login" styleclass="AcopTrans_BTN_OKMiddle"
							anchor="AndroidTab_DematViewDetail" bgimagesrc="secondary_action_grey.png"   >
							<mba:message key="DematViewHold.Button.ViewHoldDet"/>
						</Button>
					</Panel>		
					
				</Panel>
			
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>
	
</Viewcontainer>