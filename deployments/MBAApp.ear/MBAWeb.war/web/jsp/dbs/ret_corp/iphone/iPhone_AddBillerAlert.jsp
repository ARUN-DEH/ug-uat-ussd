<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="mbafn"  uri="/mbafns.tld"  %>
<%@ taglib prefix="fmt"  uri="http://java.sun.com/jsp/jstl/fmt"  %>
<fmt:setLocale value="${mbafn:getLangId(requestScope['UI_CACHE_MANAGER'])}"/>
<fmt:setBundle basename="conf.addbillermessages"  var="addbillermessages" />
<fmt:message bundle="${addbillermessages}" key="search.notfound" var="notfoundmessage"></fmt:message>
<iPhone_ErrorAlert>

    <NavigationHeader>
        <Type>Navigation</Type>
        <Title></Title>
        <ImgSrc>Finacle_Logo.png</ImgSrc>
        <Style>PageTypeAlert</Style>
    </NavigationHeader> 
    
     <Alert>
                <Type>Dialog</Type> 
                <Title></Title>
                <Style></Style>  
                <Message>
                    <Type>Display</Type>
                    <Content>${notfoundmessage}</Content>
                    <Style>dialogText</Style>
                </Message>
                
                <ButtonTag>
                    <Type>Button</Type> 
                    <DisplayType>DialogButton</DisplayType> 
                    <Value>Ok</Value>
                    <Target Action="Back">iPhone_AddNewBillerInit</Target>
                </ButtonTag>
            </Alert>
      
      <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
   <mba:mbparam/> 

</iPhone_ErrorAlert>