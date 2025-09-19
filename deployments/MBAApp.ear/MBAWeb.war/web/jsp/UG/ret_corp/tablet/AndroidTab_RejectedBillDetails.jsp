<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_RejectedBillDetails" layout="vertical"
	bgimagesrc="fb_login_bg.png" pagetype="update">

	<Panel id="AcTransfer_PNL_Workflow" sepspacing="0" >


		<Panel id="help" styleclass="Transfers_Panel_Components_Help">
			<mba:Help/>
		</Panel>


		<Panel id="Name" styleclass="Transfers_Panel_Components">

			<Label styleclass="ACop_LBL_accDetleft">Biller Name</Label>

			<Label styleclass="ACop_LBL_accDetRightTransfer">
			<mba:out name="BILLER_NAME" object="cache" />
			</Label>

		</Panel>
		<Panel id="NickName" styleclass="Transfers_Panel_Components">

			<Label styleclass="ACop_LBL_accDetleft">Biller Nick Name</Label>

			<Label styleclass="ACop_LBL_accDetRightTransfer">
			 <mba:out name="BILLER_NICK_NAME" object="cache" />
			</Label>


		</Panel>

	<%--<mba:forEach items="${ValueObject4}" var="consumerCode">
		<Panel id="Consumer" styleclass="Transfers_Panel_Components">
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:out value="${consumerCode.fieldName}" />
			</Label>

			<Label styleclass="ACop_LBL_accDetRightTransfer">
			<mba:out value="${consumerCode.fieldValue}" />
			</Label>

		</Panel>
		</mba:forEach>--%>


		<Panel id="Bill" styleclass="Transfers_Panel_Components">
			<Label styleclass="ACop_LBL_accDetleft">
				Bill Date
			</Label>

			<Label styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="BILL_DATE" object="cache" />
			</Label>
		</Panel>
		
		<Panel id="Amount " styleclass="Transfers_Panel_Components">
			<Label styleclass="ACop_LBL_accDetleft">
				Amount Due
			</Label>

			<Label styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="BilAmtRq" object="cache" />
			</Label>
		</Panel>
		
		<Panel id="date" styleclass="Transfers_Panel_Components">
			<Label styleclass="ACop_LBL_accDetleft">
				Due Date
			</Label>

			<Label styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="DUE_DATE" object="cache" />
			</Label>

		</Panel>

		
			
		

		<Panel id="line" styleclass="Transfers_Panel_Components">
			<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false"
				styleclass="ButtonPaneLBTNSepMid_Style" />

		</Panel>

		<%--<Panel styleclass="AcDem_PNL_TransHistDetail"  >
		
			<Button id="okbtn" name="okbtn" type="button" value="okbtn" bgimagesrc="secondaryactiongrey.png"
				anchor="AndroidTab_OperativeAccountsUrlRq&amp;TYPE=OPR"  styleclass="AcopTrans_BTN_OKMiddle">
					<mba:message key="AcTransHistDet.Button.Ok"/>
			</Button>
		
		</Panel> --%>

	</Panel>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
		<mba:mbparam/>

</Viewcontainer>
