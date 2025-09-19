<%@ include file="CommonInclude.jsp" %>


<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>

<Viewcontainer id="AndroidTab_SelfAuditDateEnquiry" layout="vertical" bgimagesrc="fb_login_bg.png">

	<Panel id="AcOpDet_PNL_mastercanvas"  layout="vertical" styleclass="Page_PNL_mastercanvas" sepspacing="0" >
       
		<%@ include file="AndroidTab_Header.jsp" %>    

		<Panel id="AcOpDet_PNL_Body" styleclass="MainLower_PNL" layout="horizontal" sepspacing="0" >
                  
        	<!-- Quick Links -->
            <%@ include file="AndroidTab_QuickLinks.jsp" %>           

			<!-- Submenus -->
			<%@ include file="AndroidTab_MoreSubMenu.jsp" %>
			 	
			<Panel id="Payment_PNL_DetailContainer" styleclass="DetailCont_Style" layout="vertical" sepspacing="0">

<!-- main Heading -->
				<Panel styleclass="VAS_PNL_bgclor" layout="horizontal" >
			  <Label id="title" name="title" styleclass="ACop_LBL_VasTitle"  ><mba:message key="More.SelfAuditing.SubTitle"/></Label>
			</Panel>	
		
		<!-- Main body -->
				
	<Panel id="Payment_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style" sepspacing="0">

					<Panel id="help" styleclass="Transfers_Panel_Components_Help">
						<mba:Help/>
					</Panel>



<!-- main Heading -->
					
		
		<!-- Main body -->


		<Panel id="AcOpdet_PNL_DATE" styleclass="TwoColumn_LBL_generic" layout="horizontal" sepspacing="0" >
			<Label id="AcOpdet_LBL_DATERANGE" styleclass="AcDem_LBL_HoldISINleft"  >
				<mba:message key="More.SelfAuditing.DateRangeLbl"/>
			</Label>
										
			<Date id="ActInqFromDate" name="ActInqFromDate" format="<mba:message key="MBTab_DateFormat"/>"  styleclass="AcDem_DATE_DematTxn" >
			${fn:parseCurrentDateWithFormat(cm, MBTAB_DATE_FORMAT) }
			</Date>
						 
			<Label id="AcOpdet_LBL_TO_DATE" styleclass="AcDem_LBL_HoldISINTO">
				<mba:message key="More.SelfAuditing.DateRangeToLbl"/>
			</Label>
			<Date id="ActInqToDate" name="ActInqToDate" format="<mba:message key="MBTab_DateFormat"/>" styleclass="AcDem_DATE_DematTxnright">
			${fn:parseCurrentDateWithFormat(cm, MBTAB_DATE_FORMAT) }
			</Date>
		</Panel>
					

			<Panel id="line" styleclass="Transfers_Panel_Components">
						<Image id="Payment_IMG_Page_seperator" imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSepMid_Style" />
					</Panel>
				 


					<Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="0" layout="horizontal" >
						<Button id="Reset" name="Reset" type="button"  value="Login" anchor="AndroidTab_SelfAuditDateEnquiry" styleclass="Button_rightGrey_TransferMain" bgimagesrc="secondary_action_grey.png">
							<mba:message key="More.SelfAuditing.Button.Reset"/>
						</Button>
						
						<Button id="SelfAuditInquiry" name="SelfAuditInquiry" type="submit" value="Login" styleclass="Button_rightGrey_TransferMainRight" bgimagesrc="primary_action_blue.png">
							<mba:message key="More.SelfAuditing.Button.Submit"/>
						</Button>
					</Panel>

			</Panel>
		</Panel>
	</Panel>
	</Panel>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>
	
</Viewcontainer>