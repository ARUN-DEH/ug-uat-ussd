<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_BeneficaryHomeModify_new" layout="vertical"  bgimagesrc="fb_login_bg.png" pagetype="update" >

  			
				 <!-- Right Panel bottom -->
				<Panel id="AcOpdet_PNL_Workflow"  >
				
					<Panel id="PNL_Help" styleclass="HelpImg_PNL_generic" >
						<mba:Help/>				
					</Panel>
					
					<mba:set var="benfDetail" value="${ValueObject3}"/>	
					
					
						<!-- commented for new Testing -->
					<Panel id="BNF_PNL_fName" styleclass="TwoColumn_LBL_generic"  >
						<Label id="BEN_LBL_BeneficiaryModifylbl" styleclass="ACop_LBL_accDetleft" > <mba:message key="BeneficiaryHomeModify.BeneficiaryName"/> </Label>
						<Label id="BEN_LBL_homeModifylbl1" styleclass="ACop_LBL_accDetright"  > <mba:out value="${benfDetail.benfName}" /> </Label>
					</Panel>
					
					<Panel id="BNF_PNL_NickName" styleclass="TwoColumn_LBL_generic"  >
						<Label id="BNF_LBL_benfNickName" styleclass="ACop_LBL_accDetleft" > <mba:message key="BeneficiaryHomeModify.NickName"/> </Label>
						<Label id="BNF_NICK_NAME" styleclass="ACop_LBL_accDetright" > <mba:out value="${benfDetail.benfNickName}" /> </Label>
					</Panel>
					
					<Panel id="BNF_PNL_EntityType" styleclass="TwoColumn_LBL_generic" >
						<Label id="BNF_LBL_EntityType" styleclass="ACop_LBL_accDetleft" > <mba:message key="BeneficiaryHomeModify.EntityType"/> </Label>
						<Label id="BEN_LBL_homeModifylbl3" styleclass="ACop_LBL_accDetright" > <mba:out value="${benfDetail.benfEntityType}" /> </Label>
					</Panel>
					
					<Panel id="BNF_PNL_AccNumber" styleclass="TwoColumn_LBL_generic" >
						<Label id="BNF_LBL_AccNumber" styleclass="ACop_LBL_accDetleft" > <mba:message key="BeneficiaryHomeModify.AccountNumber"/> </Label>
						<Label id="BEN_LBL_homeModifylbl4" styleclass="ACop_LBL_accDetright"  > <mba:out value="${benfDetail.benfAccountNo}" entity="ACCOUNTID"/> </Label>
					</Panel>
					
					<Panel id="BNF_PNL_BankName" styleclass="TwoColumn_LBL_generic" >
						<Label id="BNF_LBL_BankName" styleclass="ACop_LBL_accDetleft"  > <mba:message key="BeneficiaryHomeModify.BankName"/> </Label>
						<Label id="BEN_LBL_homeModifylbl5" styleclass="ACop_LBL_accDetright" > <mba:out value="${benfDetail.bnfBankName}" /> </Label>
					</Panel>
				
					<Panel id="BNF_PNL_BankBranch" styleclass="TwoColumn_LBL_generic" >
						<Label id="BNF_LBL_BankBranch" styleclass="ACop_LBL_accDetleft" ><mba:message key="BeneficiaryHomeModify.BankBranch"/> </Label>
						<Label id="BEN_LBL_homeModifylbl6" styleclass="ACop_LBL_accDetright"  ><mba:out value="${benfDetail.bnfOtherBankBranch}" /> </Label>
					</Panel>
					
					<mba:if test="${USERTYPE eq '2'}">
					<Panel id="BNF_PNL_BankBranch" styleclass="TwoColumn_LBL_generic" >
						<Label id="BNF_LBL_BankBranch" styleclass="ACop_LBL_accDetleft" ><mba:message key="BeneficiaryHomeModify.AccessType"/> </Label>
						<Label id="BEN_LBL_homeModifylbl6" styleclass="ACop_LBL_accDetright"  ><mba:out name="ACCESS_TYPE" object="cache"/> </Label>
					</Panel>
					</mba:if>
					
					<Panel id="BNF_PNL_PaymentConfirmationVia" styleclass="TwoColumn_LBL_generic" >
						<Label id="BEN_LBL_homeModifylbl7" styleclass="ACop_LBL_accDetleft"  > <mba:message key="BeneficiaryHomeModify.PaymentConfirmationVia"/> </Label>
						
					</Panel>
					
					<c:if test="${benfDetail.ntfChannel1 != ''}">
						<Panel id="BNF_PNL_ntfAddress1" styleclass="TwoColumn_LBL_generic" >
							<Label id="BNF_LBL_ntfAddress1" styleclass="ACop_LBL_accDetleft"   >${benfDetail.ntfChannel1}</Label>
							<Label id="BEN_LBL_homeModifylbl8" styleclass="ACop_LBL_accDetright"   >${benfDetail.ntfAddress1}</Label>
						</Panel>
					</c:if>
					
					<c:if test="${benfDetail.ntfChannel2 != ''}">
						<Panel id="BNF_PNL_ntfAddress2" styleclass="TwoColumn_LBL_generic" >
							<Label id="BNF_LBL_ntfAddress2" styleclass="ACop_LBL_accDetleft"   >${benfDetail.ntfChannel2}</Label>
							<Label id="BEN_LBL_homeModifylbl8" styleclass="ACop_LBL_accDetright"   >${benfDetail.ntfAddress2}</Label>
						</Panel>
					</c:if>
					
					<c:if test="${benfDetail.ntfChannel3 != ''}">
						<Panel id="BNF_PNL_ntfAddress3" styleclass="TwoColumn_LBL_generic" >
							<Label id="BNF_LBL_ntfAddress3" styleclass="ACop_LBL_accDetleft"   >${benfDetail.ntfChannel3}</Label>
							<Label id="BEN_LBL_homeModifylbl8" styleclass="ACop_LBL_accDetright"   >${benfDetail.ntfAddress3}</Label>
						</Panel>
					</c:if>
					
					<c:if test="${benfDetail.ntfChannel4 != ''}">
						<Panel id="BNF_PNL_ntfAddress4" styleclass="TwoColumn_LBL_generic" >
							<Label id="BNF_LBL_ntfAddress4" styleclass="ACop_LBL_accDetleft"   >${benfDetail.ntfChannel4}</Label>
							<Label id="BEN_LBL_homeModifylbl8" styleclass="ACop_LBL_accDetright"   >${benfDetail.ntfAddress4}</Label>
						</Panel>
					</c:if>
					
					<c:if test="${benfDetail.ntfChannel5 != ''}">
						<Panel id="BNF_PNL_ntfAddress5" styleclass="TwoColumn_LBL_generic" >
							<Label id="BNF_LBL_ntfAddress5" styleclass="ACop_LBL_accDetleft"   >${benfDetail.ntfChannel5}</Label>
							<Label id="BEN_LBL_homeModifylbl8" styleclass="ACop_LBL_accDetright"   >${benfDetail.ntfAddress5}</Label>
						</Panel>
					</c:if>
					
					<c:if test="${benfDetail.ntfChannel6 != ''}">
						<Panel id="BNF_PNL_ntfAddress6" styleclass="TwoColumn_LBL_generic" >
							<Label id="BNF_LBL_ntfAddress6" styleclass="ACop_LBL_accDetleft"   >${benfDetail.ntfChannel6}</Label>
							<Label id="BEN_LBL_homeModifylbl8" styleclass="ACop_LBL_accDetright"   >${benfDetail.ntfAddress6}</Label>
						</Panel>
					</c:if>
					
					
					
					<Panel id="line" styleclass="Transfers_Panel_Components">
			       		<Image id="IMG_Pageseperator" imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSepMid_Style" /> 
					</Panel> 
 	
						
					<Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="0" layout="horizontal" >

						<Button id="EditBenfRq"  name="EditBenfRq" type="button" anchor="AndroidTab_HomeDetailsModify" bgimagesrc="secondary_action_grey.png" value="Login"  styleclass="Button_rightGrey_TransferMain">
							<mba:message key="BeneficiaryHomeModify.Button.Modify"/>
						</Button>
						
						<Button id="DelBenfRq"  name="DelBenfRq" type="submit" value="Login" bgimagesrc="primary_action_blue.png"  styleclass="Button_rightGrey_TransferMainRight">
							<mba:message key="BeneficiaryHomeModify.Button.Delete"/>
						</Button>
					
					</Panel>	
					
					
			<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
		<mba:mbparam/>		
			</Panel>
			
	

</Viewcontainer>


