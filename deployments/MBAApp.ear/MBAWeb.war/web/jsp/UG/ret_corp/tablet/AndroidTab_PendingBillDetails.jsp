<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_PendingBillDetails" layout="vertical"
	bgimagesrc="fb_login_bg.png" pagetype="update">

	<Panel id="AcTransfer_PNL_Workflow" sepspacing="0" >


		<Panel id="help" styleclass="Transfers_Panel_Components_Help">
			<mba:Help/>
		</Panel>


		<Panel id="Name" styleclass="Transfers_Panel_Components">

			<Label styleclass="ACop_LBL_accDetleft"><mba:message key="BillDet.NameLabel"/></Label>

			<Label styleclass="ACop_LBL_accDetRightTransfer">
			<mba:out name="BILLER_NAME" object="cache" />
			</Label>

		</Panel>
		<Panel id="NickName" styleclass="Transfers_Panel_Components">

			<Label styleclass="ACop_LBL_accDetleft"><mba:message key="BillDet.NicknameLabel"/></Label>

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
				<mba:message key="BillDet.DateLabel"/>
			</Label>

			<Label styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="BILL_DATE" object="cache" />
			</Label>
		</Panel>
		
		<Panel id="Amount " styleclass="Transfers_Panel_Components">
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="BillDet.AmtLabel"/>
			</Label>

			<Label styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="BilAmtRq" object="cache" />
			</Label>
		</Panel>
		
		<Panel id="date" styleclass="Transfers_Panel_Components">
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="BillDet.DueDateLabel"/>
			</Label>

			<Label styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="DUE_DATE" object="cache" />
			</Label>

		</Panel>

		
			
		

		<Panel id="line" styleclass="Transfers_Panel_Components">
			<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false"
				styleclass="ButtonPaneLBTNSepMid_Style" />

		</Panel>

		<Panel id="buttons" sepspacing="0"
			layout="horizontal" styleclass="Transfers_Panel_Components">
			<Button id="ButtonReject" type="submit" value="ButtonReject"				
				styleclass="Button_rightGrey_TransferMain" bgimagesrc="secondary_action_grey.png">
				<mba:message key="BillDet.RejBtn"/>
			</Button>
			<Button id="ButtonAccept" name="ButtonAccept" type="submit" value="ButtonAccept"				
				styleclass="Button_rightGrey_TransferMainRight" bgimagesrc="primary_action_blue.png">
			<mba:message key="BillDet.AccBtn"/>
			</Button>
		</Panel>

	</Panel>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
		<mba:mbparam/>

</Viewcontainer>
