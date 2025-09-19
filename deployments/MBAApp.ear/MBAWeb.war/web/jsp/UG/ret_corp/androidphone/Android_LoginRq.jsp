<%@ include file="CommonInclude.jsp" %>
<Android_LoginRq>
<tTabTemplates>removetTab</tTabTemplates>
<Header>
            <Combo>
                  <Type>Combo</Type>
                  <Style>FBLoginLogo_Act</Style>
                  <Combolist>
                        <List>
                              <Image1>
                                    <Type>Image</Type>
                                    <ImgSrc>fbfinacleogo.png</ImgSrc>
                                    <AltText>Image</AltText>
                                    <DisplayStyle>IMG</DisplayStyle>
                                    <Style>FBmainheader_Act</Style> <!-- change the style -->
                              </Image1>
                        </List>
                  </Combolist>
            </Combo>
      </Header>

		<mba:Help />
		
    <!--  <Combo>
            <Type>Combo</Type>
            <Style>FBHorizontalAlign</Style>
            <Comlolist>
                  <List>
                        <Display>
                              <Type>Display</Type>
                              <Content>Welcome To Finacle Mobile Banking</Content>
                              <Style>HNBHeadingLoginLeft</Style>
                        </Display>
                  </List>
                   <List>
                        <Image1>
                              <Type>Image</Type>
                              <ImgSrc>switchprofilel.png</ImgSrc>
                              <AltText>No description of the image</AltText>
                              <DisplayStyle>IMG</DisplayStyle>
                              <Style>FBretimgstyright</Style>
                              
                        </Image1>
                  </List>
            </Comlolist>
      </Combo>-->
	<Templates iPhoneThick="tTab" iPhone="tTab" HighEndAjax="tTab"
			BB="tTab" HighEnd="tTab" Medium="tRss" CHTML6="tRss" Rest="tRss" J2ME="tTab"
			WML="tLink" />
		<Menu>
			<Type>Template</Type>
			<Style>FBretailTabstyle</Style>
			<defaultHighlight>Item1</defaultHighlight>
			<MenuList>
				<Item1>
				<mba:choose>
				<mba:when test="${USER_TYPE eq '1'}">
					<URL>Android_LoginRq.xml</URL>
					</mba:when>
					<mba:otherwise>
					<URL>Android_CorpLoginRq.xml</URL>
					</mba:otherwise>
					</mba:choose>
					<Content>Login</Content>
					<TemplateImages tTab_On_Icon='login_selected.png'
							tTab_Off_Icon='login_normal.png' />
				</Item1> 
				<Item2>
					<URL>AndroidLocateUsURL&amp;__AUTHENTICATE__=True&amp;USER_TYPE=1&amp;AUTHENTICATION_REQUEST=True</URL>
					<Content>Locate Us</Content>
					<TemplateImages tTab_On_Icon='locate_selected.png'
							tTab_Off_Icon='locate_normal.png' />
				</Item2>
				<Item3>
					<URL>Android_ContactUS&amp;__AUTHENTICATE__=__AUTHENTICATE__&amp;USER_TYPE=1&amp;AUTHENTICATION_REQUEST=True</URL>
					<Content>Contact Us</Content>
					<TemplateImages tTab_On_Icon='contact_selected.png'
							tTab_Off_Icon='contact_normal.png' />
				</Item3>
				<Item4>
									<URL>LanguageSelectPage1</URL>
									<Content>Language</Content>
									<TemplateImages tTab_On_Icon='language_selected.png'
											tTab_Off_Icon='language_normal.png' />
				</Item4> 
			<!--
				<Item3>
					<URL>FB_FAQ</URL>
					<Content>FAQs</Content>
					<TemplateImages tTab_On_Icon='faq_selected..png'
							tTab_Off_Icon='faq_normal.png' />
				</Item3>
			-->
			</MenuList>
		</Menu>
</Android_LoginRq>