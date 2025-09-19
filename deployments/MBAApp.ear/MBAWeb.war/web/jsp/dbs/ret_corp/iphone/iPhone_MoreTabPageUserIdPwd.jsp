<%@ include file="CommonInclude.jsp" %>

<iPhone_MoreTabPageUserIdPwd>

<tTabTemplates>removetTab</tTabTemplates>
    
    <Templates WP7="tTab" iPhoneThick="tTab" iPhone="tTab" HighEndAjax="tTab" BB="tTab" HighEnd="tTab" Medium="tTab" CHTML6="tTab" Rest="tTab" J2ME="tTab" WML="tTab" />
    <Menu>
        <Type>Template</Type>
        <defaultHighlight>MorePage</defaultHighlight>
               
        <row>
            
            <HomePage>
                <Content>Home</Content>
                <URL>iPhone_DashboardPageUSERPWD</URL>
                <TemplateImages
                tImages_Icon="Home.png" tImage_ScaleFactor="" tImage_Width="" tImage_Height=""
                tRss_Icon="Home.png" tRss_ScaleFactor="" tRss_Width="" tRss_Height=""
                tTile_Icon="Home.png" tTile_ScaleFactor=".3" tTile_Width="" tTile_Height=""
                tTab_On_Icon="Home.png"
                tTab_Off_Icon="Home.png" tTab_Off_ScaleFactor=".1" tTab_Off_Width="" tTab_Off_Height=""
                iNav_Icon="Home.png" iNav_ScaleFactor="" iNav_Width="" iNav_Height=""
                tBground_Icon="Home.png" tBground_ScaleFactor="" tBground_Width="" tBground_Height=""
				/>
            </HomePage>
            
            <AccountsPage>
                <Content>Accounts</Content>
                <URL>iPhone_AccountHome</URL>
                <TemplateImages
                tImages_Icon="Accounts.png" tImage_ScaleFactor="" tImage_Width="" tImage_Height=""
                tRss_Icon="Accounts.png" tRss_ScaleFactor="" tRss_Width="" tRss_Height=""
                tTile_Icon="Accounts.png" tTile_ScaleFactor=".3" tTile_Width="" tTile_Height=""
                tTab_On_Icon="Accounts.png"
                tTab_Off_Icon="Accounts.png" tTab_Off_ScaleFactor=".1" tTab_Off_Width="" tTab_Off_Height=""
                iNav_Icon="Accounts.png" iNav_ScaleFactor="" iNav_Width="" iNav_Height=""
                tBground_Icon="Accounts.png" tBground_ScaleFactor="" tBground_Width="" tBground_Height=""
				/>
            </AccountsPage>
            
            <TransfersPage>
                <Content>Transfers</Content>
                <URL>iPhone_TransactionMenu</URL>
                <TemplateImages
                tImages_Icon="transfers_on.png" tImage_ScaleFactor="" tImage_Width="" tImage_Height=""
                tRss_Icon="transfers_on.png" tRss_ScaleFactor="" tRss_Width="" tRss_Height=""
                tTile_Icon="transfers_on.png" tTile_ScaleFactor=".3" tTile_Width="" tTile_Height=""
                tTab_On_Icon="transfers_on.png"
                tTab_Off_Icon="transfers_on.png" tTab_Off_ScaleFactor=".1" tTab_Off_Width="" tTab_Off_Height=""
                iNav_Icon="transfers_on.png" iNav_ScaleFactor="" iNav_Width="" iNav_Height=""
                tBground_Icon="transfers_on.png" tBground_ScaleFactor="" tBground_Width="" tBground_Height=""
                
				/>
            </TransfersPage>
            
          
            
            <BillPayPage>
                <Content>Payments</Content>
                <URL>iPhone_PaymentMenu</URL>
                <TemplateImages
                tImages_Icon="bills_off.png" tImage_ScaleFactor="" tImage_Width="" tImage_Height=""
                tRss_Icon="bills_off.png" tRss_ScaleFactor="" tRss_Width="" tRss_Height=""
                tTile_Icon="bills_off.png" tTile_ScaleFactor=".3" tTile_Width="" tTile_Height=""
                tTab_On_Icon="bills_off.png"
                tTab_Off_Icon="bills_off.png" tTab_Off_ScaleFactor=".1" tTab_Off_Width="" tTab_Off_Height=""
                iNav_Icon="bills_off.png" iNav_ScaleFactor="" iNav_Width="" iNav_Height=""
                tBground_Icon="bills_off.png" tBground_ScaleFactor="" tBground_Width="" tBground_Height=""
                
				/>
            </BillPayPage>
            
          <!--  <RequestPage>
	    	    	                    <Content>Requests</Content>
	    	    	                    <URL>iPhone_ServiceRqs</URL>
	    	    	                    <TemplateImages
	    	    	                    tImages_Icon="requests_off.png" tImage_ScaleFactor="" tImage_Width="" tImage_Height=""
	    	    	                    tRss_Icon="requests_off.png" tRss_ScaleFactor="" tRss_Width="" tRss_Height=""
	    	    	                    tTile_Icon="requests_off.png" tTile_ScaleFactor=".3" tTile_Width="" tTile_Height=""
	    	    	                    tTab_On_Icon="requests_off.png"
	    	    	                    tTab_Off_Icon="requests_off.png" tTab_Off_ScaleFactor=".1" tTab_Off_Width="" tTab_Off_Height=""
	    	    	                    iNav_Icon="requests_off.png" iNav_ScaleFactor="" iNav_Width="" iNav_Height=""
	    	    	                    tBground_Icon="requests_off.png" tBground_ScaleFactor="" tBground_Width="" tBground_Height=""
	    	    	                    
	    	    	    				/>
            </RequestPage>-->
                        
            <MorePage>
                <Content>More</Content>
                <URL>iPhone_MorePageUserPwd</URL>
                <TemplateImages
                tImages_Icon="more.png" tImage_ScaleFactor="" tImage_Width="" tImage_Height=""
                tRss_Icon="more.png" tRss_ScaleFactor="" tRss_Width="" tRss_Height=""
                tTile_Icon="more.png" tTile_ScaleFactor=".3" tTile_Width="" tTile_Height=""
                tTab_On_Icon="more.png"
                tTab_Off_Icon="more.png" tTab_Off_ScaleFactor=".1" tTab_Off_Width="" tTab_Off_Height=""
                iNav_Icon="more.png" iNav_ScaleFactor="" iNav_Width="" iNav_Height=""
                tBground_Icon="more.png" tBground_ScaleFactor="" tBground_Width="" tBground_Height=""
                
				/>
            </MorePage>

            
        </row>
        
    </Menu>
    <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
    <mba:mbparam/>
</iPhone_MoreTabPageUserIdPwd>