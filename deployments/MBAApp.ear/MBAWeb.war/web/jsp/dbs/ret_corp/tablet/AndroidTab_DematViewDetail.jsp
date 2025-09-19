<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fmt"  uri="http://java.sun.com/jsp/jstl/fmt"  %>
<%@ taglib uri="/mbafns.tld" prefix="fn" %>

<Viewcontainer id="AndroidTab_DematViewDetail" layout="vertical" bgimagesrc="fb_login_bg.png" sepspacing="0" pagetype="update">
	
	
	
	<!-- Right Bottom -->
	<!-- <Panel id="AcOpminStmt_PNL_rtBtm" width="70%" height="82.8%" left="31%" right="0" top="17.2%" bgcolor="#e8eef7" > -->
	<Panel id="AcOpdet_PNL_Workflow"   styleclass="AcOpMini_PNLsty_Workflow" layout="vertical" sepspacing="0" vscrollable="true" >
		
		<Panel id="AcOpdet_PNL_Help" styleclass="HelpImg_PNL_generic" >
			<mba:Help/>
		</Panel>
		
		<Table id="AcDem_ViewDetailTable" styleclass="AcopminiStmt_TBL_MainChq"  >

		 	<tHeader styleclass="AcopminiStmt_TBL_tHeader" headerheight="48" >
		 	
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLblFirst1" >
					<mba:message key="DematViewDet.HoldDescLabel"/>
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1" >
					<mba:message key="DematViewDet.ScripnameLabel"/>
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1" >
					<mba:message key="DematViewDet.QtyLabel"/>
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1" >
					<mba:message key="DematViewDet.PriceLabel"/>(<mba:out name="CURRENCY" object="cache"/>)
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1" >
					<mba:message key="DematViewDet.ValueLabel"/>(<mba:out name="CURRENCY" object="cache"/>)
				</Label>
			</tHeader>
 
		<mba:forEach items="${ValueObject6}" var="holdingDetails" varStatus="loop">

			<tRow  styleclass="AcopminiStmt_TBL_tRow1" rowheight="48" >
				
				<Label id="HeaderLabel112"  styleclass="AcopminiStmt_LBL_TableLblChq" >
					<mba:out value="${holdingDetails.description}"/>
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_TableLbl" >
					<mba:out value="${holdingDetails.scripName}"/>
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_TableLbl" >
					<fmt:formatNumber value="${holdingDetails.qty}"  maxFractionDigits="0"/>
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_TableLbl" >
					<mba:out value="${holdingDetails.mktPrice}"/>
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_TableLbl" >
					<mba:out value="${holdingDetails.mktValue}"/>
				</Label>
			</tRow>
</mba:forEach>
			


		</Table>
		
		<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
		<mba:mbparam/>
		
	</Panel>
	
	

				
</Viewcontainer>



