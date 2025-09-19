<%@ include file="CommonInclude.jsp" %>

<mba:cget var="BILLER_INDEX" name="BILLER_INDEX"/>

<Viewcontainer id="AndroidTab_RegBillersList" layout="vertical"
	bgimagesrc="fb_login_bg.png">

	<Panel id="AcOpDet_PNL_mastercanvas" layout="vertical"
		styleclass="Page_PNL_mastercanvas" sepspacing="0">
		<%@ include file="AndroidTab_Header.jsp" %>

		<Panel id="AcOpDet_PNL_Body" styleclass="MainLower_PNL" layout="horizontal"
			sepspacing="0">

			<!-- Quick Links -->
			<%@ include file="AndroidTab_QuickLinks.jsp" %>

			<!-- Submenus -->
			<%@ include file="AndroidTab_ManageBillerSubMenu.jsp" %>

			<!-- Right Panel Top -->
			<Panel id="AcService_PNL_DetailContainer" styleclass="DetailCont_Style"
				layout="vertical" sepspacing="0">

				<!-- Button Panel -->
				<Panel id="AcService_PNL_btnPanel" styleclass="ButtonPaneL_Style">
					<!-- Panel for tabs -->
					<!-- Tab - 1 (Details Entry) -->
					
					<Button id="Details" name="Details"
						anchor="AndroidTab_RegBillersList&amp;menuId=MODBIL&amp;BILLER_INDEX=${BILLER_INDEX}&amp;CLICKED=VIEWBILL"
						styleclass="ButtonPaneLBTN_Style11" type="button">
						<mba:message key="ManageBiller.Button.Details" />
					</Button>

					<!-- Tab - 2 (Add Biller) -->
					
					<Button id="AddBillers" name="AddBillers" styleclass="ButtonPaneLBTN_Style2"
						type="button" 
						anchor="AndroidTab_AddNewBiller&amp;menuId=MODBIL&amp;BILLER_INDEX=${BILLER_INDEX}&amp;CLICKED=ADDBILL">
						<mba:message key="ManageBiller.Button.AddBiller" />
					</Button>

					<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false"
						styleclass="ButtonPaneLBTNSep_Style" />
				</Panel>

				<!-- Right Panel bottom -->
				<%@ include file="AndroidTab_BillerDetailsView_.jsp" %>

			</Panel>
		</Panel>

	</Panel>

	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam />

</Viewcontainer>