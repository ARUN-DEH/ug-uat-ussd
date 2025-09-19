<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="mba"  uri="/mba.tld"  %>
<%@ page buffer="128kb" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<Viewcontainer id="AndroidTab_PaymentMMIDSuccess" layout="vertical" bgimagesrc="popup_bg.png" presentmodally="true" styleclass="Transfers_Panel_PopupMain" top="35%">

	<Panel id="message"  styleclass="Transfers_SubPanel_Popup" layout="vertical"   sepspacing="0">
					
		<Panel id="PanelMain"  styleclass="Transfers_Label_PanelMain" layout="horizontal"
			sepspacing="24" >
			
				<!--<Panel id="PanelSmall"   styleclass="Transfers_Label_PanelSmall" sepspacing="0" >-->
				
				<mba:choose>			
				<mba:when test="${cm.cache['EB_MESSAGE'] eq 'null' or cm.cache['EB_MESSAGE'] eq null }">	
				
				<Image id="successimage" imagesrc="success_icon.png" umeenabled="false" styleclass="TransfersSuccess_Image" />
						
				<Label id="successMsg"  styleclass="TransfersSuccess_Label"   >
					<mba:message key="IMPSTransfer.Your_Transaction_completed_successfully"/><mba:message key="IMPSTransfer.Reference"/>${cm.cache['TransactionDetails'].impsTxnRefNo }
				     <mba:if test="${not empty (MESSAGE_DESCRIPTION)}">
					<mba:out name="MESSAGE_DESCRIPTION" object="cache"/>
				      </mba:if>
				</Label>
				
				
				
					<!-- <Panel styleclass="TwoColumn_LBL_generic" >
					<Label styleclass="ACop_LBL_accDetleft"><mba:message key="IMPSTransfer.Reference"/></Label>
					<Label id="BENid_LBL_IMPSAddSubmit4" styleclass="ACop_LBL_accDetright">${cm.cache['TransactionDetails'].impsTxnRefNo }</Label>
						</Panel> -->
					
					
				</mba:when>
			
			<mba:otherwise>
				
				<Label id="successMsg"  styleclass="TransfersSuccess_Label"   >
					<mba:out value="${cm.cache['EB_MESSAGE']}"/>
				</Label>
				</mba:otherwise>
				</mba:choose>
			<!--</Panel> -->
				 
 		</Panel> 
				
		<Panel id="LinePanel"  sepspacing="0" styleclass="TransfersLine_Panel">
			<Image id="line" imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="Transfers_BuleSeparator"   />
		</Panel>

		<Panel id="ButtonPanel"  styleclass="TransfersButton_Panel" sepspacing="0" >
			<Button id="OK" name="OK" type="button" value="Login" styleclass="Imps_BlueButton_Ok" anchor="AndroidTab_PaymentMMID&amp;menuId=IMPSFT&amp;TabValue=MMID&amp;CLICKED=MMID&amp;Index=0"  bgimagesrc="primary_action_blue.png">
				<mba:message key="IMPSManageBenf.Ok"/>
			</Button>
		</Panel>
		
	</Panel>

	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>

</Viewcontainer>