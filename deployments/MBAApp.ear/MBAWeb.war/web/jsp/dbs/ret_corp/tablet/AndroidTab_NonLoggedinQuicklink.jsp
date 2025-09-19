<%@ include file="CommonInclude.jsp" %>
			  <Panel id="QuickLinks" styleclass="QuickLink_PNL_Main" sepspacing="0">

      <Image styleclass="QL_IMG_mainBG" imagesrc="leftpane_bg.png"
            umeenabled="false" />

      <Panel id="AcOpDetail__PNL_operative" styleclass="QL_PNL_AcEnq">
            <mba:choose>
                  <mba:when test="${BUILD_TYPE eq 'OTP' }">


                        <mba:choose>

                              <mba:when
                                    test="${USER_TYPE eq '1' and CLICKED eq 'LOGIN'}">
                                    <Button id="QL_BTNid_LoginAction"
                                          name="QL_BTNid_LoginAction" styleclass="QL_BTN_all1"
                                          type="button" value="login" anchor="AndroidTab_LoginRq">
                                    </Button>
                              </mba:when>
                              <mba:otherwise>
                                    <Button id="QL_BTNid_LoginAction"
                                          name="QL_BTNid_LoginAction" styleclass="QL_BTN_all" type="button"
                                          value="login" anchor="AndroidTab_LoginRq">
                                    </Button>
                              </mba:otherwise>

                        </mba:choose>

                  </mba:when>

                  <mba:otherwise>
                        <mba:choose>
                              <mba:when
                                    test="${USER_TYPE eq '2' and CLICKED eq 'LOGIN'}">

                                    <Button id="QL_BTNid_LoginAction"
                                          name="QL_BTNid_LoginAction" styleclass="QL_BTN_all1"
                                          type="button" value="login" anchor="AndroidTab_LoginRq">
                                    </Button>
                              </mba:when>

                              <mba:otherwise>
                                    <Button id="QL_BTNid_LoginAction"
                                          name="QL_BTNid_LoginAction" styleclass="QL_BTN_all" type="button"
                                          value="login" anchor="AndroidTab_LoginRq">
                                    </Button>
                              </mba:otherwise>

                        </mba:choose>
                  </mba:otherwise>




                  <mba:otherwise>
                        <mba:choose>
                              <mba:when
                                    test="${BUILD_TYPE eq 'Pwd' and CLICKED eq 'LOGIN'}">
                                    <Button id="QL_BTNid_LoginAction"
                                          name="QL_BTNid_LoginAction" styleclass="QL_BTN_all1"
                                          type="button" value="login"
                                          anchor="AndroidTab_LoginRqPassword">
                                    </Button>
                              </mba:when>

                              <mba:otherwise>
                                    <Button id="QL_BTNid_LoginAction"
                                          name="QL_BTNid_LoginAction" styleclass="QL_BTN_all" type="button"
                                          value="login" anchor="AndroidTab_LoginRqPassword">
                                    </Button>
                              </mba:otherwise>
                        </mba:choose>
                  </mba:otherwise>

            </mba:choose>





            <Image id="QL_imgid_Img1" styleclass="QL_IMG_Img"
                  imagesrc="login.png" umeenabled="false" />
            <Label styleclass="QL_LBL_lbl1">
                  <mba:message key="NonQuickLinkLI.LoginActivation" />
            </Label>
      </Panel>

    
      <Panel id="AcOpDetail__PNL_operative1"
            styleclass="QL_PNL_FundTrnsfr">
            
            <mba:choose>
             <mba:when test="${CLICKED eq 'LOCATEUS'}">
              <Button id="Locate"
                              name="Locate" styleclass="QL_BTN_all1" type="submit"
                              value="login"
                              >
                        </Button>
                        </mba:when>
                        
                           <mba:otherwise>
                        <Button id="Locate"
                              name="Locate" styleclass="QL_BTN_all" type="submit"
                              value="login"
                               >
                        </Button>
                  </mba:otherwise>
            </mba:choose>
            <Image id="QL_imgid_Img2" styleclass="QL_IMG_Img"
                  imagesrc="location.png" umeenabled="false" />
            <Label styleclass="QL_LBL_lbl1">
                  <mba:message key="NonQuickLinkLI.LocateUs" />
            </Label>
      </Panel>

      <Panel id="AcOpDetail__PNL_operative2"
            styleclass="QL_PNL_BillPayment">
            <mba:choose>
                  <mba:when test="${CLICKED eq 'CONTACTUS'}">
                        <Button id="QL_BTNid_contactus"
                              name="QL_BTNid_contactus" styleclass="QL_BTN_all1" type="button"
                              value="login"
                              anchor="AndroidTab_ContactUs&amp;__AUTHENTICATE__=__AUTHENTICATE__&amp;AUTHENTICATION_REQUEST=True&amp;CLICKED=CONTACTUS">
                        </Button>
                  </mba:when>
                  <mba:otherwise>
                        <Button id="QL_BTNid_contactus"
                              name="QL_BTNid_contactus" styleclass="QL_BTN_all" type="button"
                              value="login"
                              anchor="AndroidTab_ContactUs&amp;__AUTHENTICATE__=__AUTHENTICATE__&amp;AUTHENTICATION_REQUEST=True&amp;CLICKED=CONTACTUS">
                        </Button>
                  </mba:otherwise>
            </mba:choose>
            <Image id="QL_imgid_Img3" styleclass="QL_IMG_Img"
                  imagesrc="contact.png" umeenabled="false" />
            <Label styleclass="QL_LBL_lbl2">
                  <mba:message key="NonQuickLinkLI.ContactUS" />
            </Label>
      </Panel>

      <Panel id="AcOpDetail__PNL_operative3"
            styleclass="QL_PNL_ImmediatePay">
            <Button id="QL_BTNid_FAQ" name="QL_BTNid_FAQ"
                  styleclass="QL_BTN_all" type="button" value="login"
                  anchor="FB_Accounts_Savings">
            </Button>

            <Image id="QL_imgid_Img4" styleclass="QL_IMG_Img"
                  imagesrc="faqs.png" umeenabled="false" />
            <Label styleclass="QL_LBL_lbl1">
                  <mba:message key="NonQuickLinkLI.FAQ" />
            </Label>
      </Panel>

      <Panel id="AcOpDetail__PNL_operative4" styleclass="QL_PNL_serReq">
           <mba:choose>
                  <mba:when test="${CLICKED_LANG eq 'LANGUAGE'}">
                        <Button id="QL_BTNid_Language"
                              name="QL_BTNid_Language" styleclass="QL_BTN_all1" type="button"
                              value="login"
                              anchor="AndroidTab_LanguageSelectPage_PreLogin&amp;__AUTHENTICATE__=__AUTHENTICATE__&amp;AUTHENTICATION_REQUEST=True&amp;CLICKED_LANG=LANGUAGE">
                        </Button>
                  </mba:when>
                  <mba:otherwise>
                        <Button id="QL_BTNid_Language"
                              name="QL_BTNid_Language" styleclass="QL_BTN_all" type="button"
                              value="login"
                              anchor="AndroidTab_LanguageSelectPage_PreLogin&amp;__AUTHENTICATE__=__AUTHENTICATE__&amp;AUTHENTICATION_REQUEST=True&amp;CLICKED_LANG=LANGUAGE">
                        </Button>
                  </mba:otherwise>
            </mba:choose>

            <Image id="QL_imgid_Img5" styleclass="QL_IMG_Img"
                  imagesrc="language.png" umeenabled="false" />
            <Label styleclass="QL_LBL_lbl1">
                  <mba:message key="NonQuickLinkLI.Language" />
            </Label>
      </Panel>
</Panel>
