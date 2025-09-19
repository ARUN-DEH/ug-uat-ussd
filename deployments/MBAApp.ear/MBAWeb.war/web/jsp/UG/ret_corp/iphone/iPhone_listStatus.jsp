<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
<iPhone_listStatus>
    
    <NavigationHeader>
        <Type>Navigation</Type>
        <Title></Title>
        <ImgSrc>Finacle_Logo.png</ImgSrc>
        <Style></Style>
    </NavigationHeader> 
    
    <LogoutButton>
         <Type>Button</Type>
         <DisplayType>NavigationButton</DisplayType>
         <Alignment>Right</Alignment> 
         <Title>Logout</Title>
         <ImgSrc>logout_plain.png</ImgSrc>
         <Target Action="Logout">FutureBank_LoginTabPage</Target>
         <Style>10.2.1_LogoutButtonStyle</Style>
     </LogoutButton>
     
     
    <BackButton>
        <Type>Button</Type>
        <DisplayType>NavigationButton</DisplayType>
        <Alignment>Left</Alignment> 
        <Title>Back</Title>
        <ImgSrc>back.png</ImgSrc>
        <Target Action="Cancel"></Target>
        <Style>10.2.1_LogoutButtonStyle_Back</Style>
    </BackButton>
     
      
       
    <DashBoard_MainHeader>
        <Type>Image</Type>
        <ImgSrc>tobbar_bg.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_LoginPage_Welcomeheader</Style>
    </DashBoard_MainHeader>
    
    <DashBoard_MainHeaderDisplay>
        <Type>Display</Type>
        <Content>Cheques Inquiry</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
    
     <mba:Help/>  
     <!--<DashBoard_HelpButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_two</Style>
        <ImgSrc>faq_btn.png</ImgSrc>
        <Target Action="Back">FMB_10.2.1_Accounts_SearchTransactions</Target>
    </DashBoard_HelpButton >-->
    
     <DashBoard_SearchButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
        <ImgSrc>More_icon.png</ImgSrc>
        <Target Action="Submit"></Target>
    </DashBoard_SearchButton>
             
               
    <TransactionList_Description>
        <Type>Image</Type>
        <ImgSrc>recent_trans.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_Accounts_SeachTransaction_HeaderTwo</Style>
    </TransactionList_Description>
    
   
    
    <TransactionList_Description>
                <Type>Display</Type>
                <Content>Cheque Number</Content>
                <Style>FMB_10.2.1_Accounts_TransactionList_RecentDisplay_Black</Style>
    </TransactionList_Description>
    
    <TransactionList_Amount>
                <Type>Display</Type>
                <Content>Status</Content>
                <Style>FMB_10.2.1_CheckBookInquiryPage</Style>
    </TransactionList_Amount>

    <TransactionList_MainTable border="0.1">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericViewInTable" X="4" Y="56" Width="312" Height="240"/>
        <mba:forEach items="${ValueObject3}" var="chequeLeaf" varStatus="loop">
        <Rec1>
            <Frame X="0" Y="0" Width="312" Height="24" Style="${loop.index % 2 == 0 ? 'FMB_10.2.1_Accounts_TransactionList_TableRowLightGray' : 'FMB_10.2.1_Accounts_TransactionList_TableRowDarkGray'}" TargetURL=""/>
            <Column1>
                
                <TransactionList_Description>
                    <Type>Display</Type>
                    <Content><mba:out value="${chequeLeaf.chequeNumber}"/></Content>
                    <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray</Style>
                      <Frame X="10" Y="-1" Width="100" Height="27"/>
                </TransactionList_Description>
                
                <TransactionList_Amount>
                    <Type>Display</Type>
                    <Content><mba:out value="${chequeLeaf.status}"/></Content>
                    <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray</Style>
                    <Frame X="157" Y="-1" Width="100" Height="27"/>
                </TransactionList_Amount>
                
               	<mba:menuAccess menuid="CMSDS">
					<mba:choose>
						<mba:when test="${fn:contains(chequeLeaf.statusCode,CHQ_STATUS_IMG)}">	
							<ImageLink1>
								<Type>ImageLink</Type>
								<ImgSrc>cheques_small.png</ImgSrc>
								<AltText></AltText>
								<DisplayStyle>IMG</DisplayStyle>
								<URL>ChequeImage&amp;CHQ=${loop.index}</URL>
								<Frame X="230" Y="1" Width="35" Height="20"/>
							</ImageLink1>
						</mba:when>
					</mba:choose>
				</mba:menuAccess>
             
            </Column1>
        </Rec1>
        
        	</mba:forEach>
                     
    </TransactionList_MainTable>
    
    <iPhone_OKButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value>OK</Value>
        <Style>FMB_OKButton</Style>
        <ImgSrc>go_normal.png</ImgSrc>
        <Target Action="Submit">iPhone_ChequesLandingPage</Target>
        <Frame X="110" Y="100" Width="45" Height="27" />
    </iPhone_OKButton>
    
    <mba:fpmtc property="IMG_URL" fileName="mBanking.properties"/>
     <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
<mba:mbparam/> 
                      
</iPhone_listStatus>