<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_BillRejectionSummary" layout="vertical"
	bgimagesrc="fb_login_bg.png" pagetype="update">

	<Panel id="AcTransfer_PNL_Workflow"  sepspacing="0">


		<Panel id="help" styleclass="Transfers_Panel_Components_Help">
			<mba:Help/>
		</Panel>


		<Panel id="from" styleclass="Transfers_Panel_Components">

			<Label styleclass="ACop_LBL_accDetleft"><mba:message key="Bills.Label.BillerName" /></Label>

			<Label styleclass="ACop_LBL_accDetRightTransfer">
			<mba:out name="BILLER_NAME" object="cache"/>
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

		<Panel id="amount" styleclass="Transfers_Panel_Components">
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="Bills.Label.Amount" />
			</Label>

			<Label styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="BilAmtRq" object="cache" />
			</Label>

		</Panel>


		<Panel id="date" styleclass="Transfers_Panel_Components">
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="Bills.Label.Date" />
			</Label>

			<Label styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="DUE_DATE" object="cache" />
			</Label>

		</Panel>
		
		

	<Panel id="remarks" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="Bills.Label.Remarks" />
						</Label>
						<Input id="TextRemarks" type="text" styleclass="BP_Text_right_Transfer" />
					</Panel>

		<Panel id="line" styleclass="Transfers_Panel_Components">
			<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false"
				styleclass="ButtonPaneLBTNSepMid_Style" />

		</Panel>


		<mba:authorization/>


		<Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="24"
			layout="horizontal" >
			<Button id="modifySingle" name="modifySingle" type="button" value="Login"
				 bgimagesrc="secondary_action_grey.png"
				styleclass="Button_rightGrey_TransferMain">
				<mba:message key="Bills.Button.Modify" />
				<Events>
					<Event type="click" action="onbackkeypressed"/>
				</Events>
				
			</Button>
			<Button id="ButtonSubmitReject" name="ButtonSubmitReject" type="submit" value="ButtonSubmit"				 
				styleclass="Button_rightGrey_TransferMainRight" bgimagesrc="primary_action_blue.png">
				<mba:message key="General.Button.Submit" />
			</Button>
		</Panel>
		
	</Panel>
	
				
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
		<mba:mbparam/>

</Viewcontainer>
