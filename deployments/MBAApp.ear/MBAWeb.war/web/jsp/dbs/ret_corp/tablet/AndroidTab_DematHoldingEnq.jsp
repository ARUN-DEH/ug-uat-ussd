<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fmt"  uri="http://java.sun.com/jsp/jstl/fmt"  %>
<%@ taglib uri="/mbafns.tld" prefix="fn" %>

<Viewcontainer id="AndroidTab_DematHoldingEnq" layout="vertical" bgimagesrc="fb_login_bg.png" sepspacing="0" pagetype="update">
	
	
	<Panel id="AcOpdet_PNL_Workflow"   styleclass="AcOpMini_PNLsty_Workflow" layout="vertical" sepspacing="0" vscrollable="true" >
		
		<Panel id="AcOpdet_PNL_Help" styleclass="HelpImg_PNL_generic" >
			<mba:Help/>
		
		</Panel>
		
		<Table id="AcDem_HoldingDetail" styleclass="AcopminiStmt_TBL_MainChq"  >

		 	<tHeader styleclass="AcopminiStmt_TBL_tHeader" headerheight="48" >
		 	
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLblFirst1" >
					<mba:message key="DematHoldEnq.IsinLabel"/>
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1" >
					<mba:message key="DematHoldEnq.CmpNameLabel"/>
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1" >
					<mba:message key="DematHoldEnq.QtyLabel"/>
				</Label>
				
			</tHeader>
 

			<mba:forEach items="${HOLDING_DETAILS}" var="holdingDetails">
			<tRow  styleclass="AcopminiStmt_TBL_tRow1" rowheight="48" >
				
				
				<Label id="HeaderLabel112"  styleclass="AcopminiStmt_LBL_TableLbl" >
					<mba:out value="${holdingDetails.isin}"/>
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_TableLbl" >
					<mba:out value="${holdingDetails.description}"/>
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_TableLbl" >
					<fmt:formatNumber value="${holdingDetails.qty}"  maxFractionDigits="0"/>
				</Label>
				
			</tRow>
			</mba:forEach>
			

		</Table>
		
				
		<Panel id="line" styleclass="Transfers_Panel_Components">
			       <Image id="AcOpdet_IMG_Page_Seperator" imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSepMid_Style" /> 
		</Panel> 
		
		
		<Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="0" layout="horizontal" >

			<Button id="reset" name="reset" type="button" bgimagesrc="secondary_action_grey.png" value="Login" anchor="AndroidTab_DematHoldISIN" styleclass="Button_rightGrey_TransferMain">
				<mba:message key="DematHoldEnq.Button.ChkIsin"/>
			</Button>
			
			<Button id="continue" name="continue" type="button" value="Login" bgimagesrc="primary_action_blue.png" anchor="AndroidTab_DematViewHoldUrlRq&amp;DRPDWN_AccountNumber=0&amp;TYPE=DEM" styleclass="Button_rightGrey_TransferMainRight">
				<mba:message key="DematHoldEnq.Button.ok"/>
			</Button>
		
		</Panel>
		
		<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>
		
	</Panel>
	
</Viewcontainer>



